import 'dart:async';

import 'package:parla_shared/parla_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../audit/audit.dart';
import '../generated/protocol.dart';
import '../staff/staff_guard.dart';
import 'partner_feed.dart';

/// Error codes of the partner feed page. The panel translates them.
abstract final class PartnerErrors {
  static const unknown = 'partner.unknown';
  static const invalid = 'partner.invalid';
  static const notConfigured = 'partner.not_configured';
  static const running = 'partner.running';
}

/// Partner feeds in the admin panel. Experts and admins approve brands and
/// categories (a product is shown only when both are approved); admins
/// start an import. Every change is audited (ids only).
class PartnerAdminEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _approvers = {StaffRole.admin, StaffRole.expert};

  Future<PartnerOverview> overview(Session session, String partner) async {
    await requireStaff(session, roles: _approvers);
    _check(partner);
    final approvals = await PartnerApprovals.load(session, partner);
    final runs = await PartnerFeedRun.db.find(
      session,
      where: (t) => t.partner.equals(partner),
      orderByList: (t) => [t.startedAt.desc()],
      limit: 1,
    );
    final products = await PartnerProduct.db.count(
      session,
      where: (t) => t.partner.equals(partner) & t.inStock.equals(true),
    );
    final shown = approvals.brands.isEmpty || approvals.categories.isEmpty
        ? 0
        : await PartnerProduct.db.count(
            session,
            where: (t) =>
                t.partner.equals(partner) &
                t.inStock.equals(true) &
                t.imageId.notEquals(null) &
                t.imageId.notEquals('') &
                t.brandKey.inSet(approvals.brands) &
                t.categoryKey.inSet(approvals.categories.keys.toSet()),
          );
    Future<List<PartnerGroup>> groups(
      String kind,
      String key,
      String label,
    ) async {
      final rows = await session.db.unsafeQuery(
        'SELECT "$key", min("$label"), count(*) FROM "partner_product" '
        'WHERE "partner" = @partner AND "inStock" '
        'GROUP BY "$key" ORDER BY count(*) DESC LIMIT 500',
        parameters: QueryParameters.named({'partner': partner}),
      );
      return [
        for (final r in rows)
          PartnerGroup(
            kind: kind,
            value: r[0] as String,
            label: r[1] as String,
            count: (r[2] as num).toInt(),
            approved: kind == 'brand'
                ? approvals.brands.contains(r[0])
                : approvals.categories.containsKey(r[0]),
            section: kind == 'category' ? approvals.categories[r[0]] : null,
          ),
      ];
    }

    final password = PartnerFeed.partners[partner]!;
    final address = session.passwords[password];
    return PartnerOverview(
      partner: partner,
      configured: address != null && address != 'unset',
      lastRun: runs.firstOrNull,
      products: products,
      shown: shown,
      categories: await groups('category', 'categoryKey', 'category'),
      brands: await groups('brand', 'brandKey', 'brand'),
    );
  }

  /// Approves a brand, or a category for one "Sənə özəl" [section]
  /// (approving it again changes the section).
  Future<void> approve(
    Session session,
    String partner,
    String kind,
    String value,
    String? section,
  ) async {
    final staff = await requireStaff(session, roles: _approvers);
    _check(partner);
    final key = PartnerFeed.key(value);
    final ok = switch (kind) {
      'brand' => section == null,
      'category' => section != null && ForYouSections.all.contains(section),
      _ => false,
    };
    if (!ok || key.isEmpty) throw ParlaException(code: PartnerErrors.invalid);
    final old = await _find(session, partner, kind, key);
    final row = PartnerApproval(
      id: old?.id,
      partner: partner,
      kind: kind,
      value: key,
      section: section,
      approvedBy: staff.authUserId,
      approvedAt: DateTime.now().toUtc(),
    );
    final saved = old == null
        ? await PartnerApproval.db.insertRow(session, row)
        : await PartnerApproval.db.updateRow(session, row);
    await writeAudit(
      session,
      actorId: staff.authUserId,
      actorRole: AuditActor.staff,
      action: 'partner.approved',
      objectType: 'partner_approval',
      objectId: saved.id.toString(),
    );
  }

  /// Withdraws an approval: the brand's or category's products stop being
  /// shown at once.
  Future<void> revoke(
    Session session,
    String partner,
    String kind,
    String value,
  ) async {
    final staff = await requireStaff(session, roles: _approvers);
    _check(partner);
    final old = await _find(session, partner, kind, PartnerFeed.key(value));
    if (old == null) return;
    await PartnerApproval.db.deleteRow(session, old);
    await writeAudit(
      session,
      actorId: staff.authUserId,
      actorRole: AuditActor.staff,
      action: 'partner.revoked',
      objectType: 'partner_approval',
      objectId: old.id.toString(),
    );
  }

  /// Starts an import now (admins), for example after new approvals, so
  /// their pictures are cleaned without waiting a day.
  Future<void> runNow(Session session, String partner) async {
    final staff = await requireStaff(session, roles: const {StaffRole.admin});
    _check(partner);
    final address = session.passwords[PartnerFeed.partners[partner]!];
    if (address == null || address == 'unset') {
      throw ParlaException(code: PartnerErrors.notConfigured);
    }
    if (PartnerImporter.running) {
      throw ParlaException(code: PartnerErrors.running);
    }
    await writeAudit(
      session,
      actorId: staff.authUserId,
      actorRole: AuditActor.staff,
      action: 'partner.import',
      objectType: 'partner_feed',
      objectId: partner,
    );
    final pod = Serverpod.instance;
    unawaited(() async {
      final background = await pod.createSession(enableLogging: true);
      try {
        await PartnerImporter().run(background, partner);
      } finally {
        await background.close();
      }
    }());
  }

  static void _check(String partner) {
    if (!PartnerFeed.partners.containsKey(partner)) {
      throw ParlaException(code: PartnerErrors.unknown);
    }
  }

  static Future<PartnerApproval?> _find(
    Session session,
    String partner,
    String kind,
    String key,
  ) => PartnerApproval.db.findFirstRow(
    session,
    where: (t) =>
        t.partner.equals(partner) & t.kind.equals(kind) & t.value.equals(key),
  );
}
