import 'package:flutter/material.dart';

import '../api/admin_api.dart';
import '../staff_session.dart';
import '../ui/texts.dart';
import '../ui/widgets.dart';

/// "Sənə özəl" sections a partner category can be shown in.
const partnerSections = {
  'face': 'Üz',
  'makeup': 'Makiyaj',
  'body': 'Bədən',
  'hands_feet': 'Əl və ayaq',
  'hair': 'Saç',
};

/// Partner shop feeds (Trendyol through AWIN). Experts and admins approve
/// categories (each for one "Sənə özəl" section) and brands; a product is
/// shown in the app only when both are approved and its picture is
/// cleaned. Admins can start an import now.
class PartnersScreen extends StatefulWidget {
  const PartnersScreen({super.key, required this.state});

  final StaffState state;

  @override
  State<PartnersScreen> createState() => _PartnersScreenState();
}

class _PartnersScreenState extends State<PartnersScreen> {
  static const _partner = 'trendyol';

  PartnerOverview? _overview;
  Object? _error;
  int _tab = 0;
  String _filter = '';

  AdminApi get _api => widget.state.api;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final o = await _api.partnerOverview(_partner);
      if (!mounted) return;
      setState(() {
        _overview = o;
        _error = null;
      });
    } on Object catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _act(Future<void> Function() call, String done) async {
    try {
      await call();
      if (mounted) showToast(context, done);
      await _load();
    } on Object catch (e) {
      if (mounted) showToast(context, errorText(e));
    }
  }

  String _run(PartnerFeedRun? run) {
    if (run == null) return 'Hələ yenilənməyib';
    String two(int v) => v.toString().padLeft(2, '0');
    final t = run.startedAt.toLocal();
    final when =
        '${t.year}-${two(t.month)}-${two(t.day)} ${two(t.hour)}:${two(t.minute)}';
    if (run.finishedAt == null) return '$when · gedir';
    final error = switch (run.error) {
      null => null,
      'format' => 'feed-in formatı tanınmadı',
      'download' => 'feed yüklənmədi',
      _ => 'xəta',
    };
    return error == null
        ? '$when · ${run.kept} məhsul, ${run.images} yeni şəkil'
        : '$when · $error';
  }

  Widget _group(PartnerGroup g) {
    final kind = g.kind;
    final key = '$kind-${g.value}';
    return ListTile(
      key: ValueKey('partner-$key'),
      title: Text(g.label),
      subtitle: Text('${g.count} məhsul'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (kind == 'category')
            DropdownButton<String>(
              key: ValueKey('partner-section-$key'),
              hint: const Text('Bölmə'),
              value: g.section,
              onChanged: (section) => _act(
                () => _api.partnerApprove(_partner, kind, g.label, section),
                'Təsdiqləndi.',
              ),
              items: [
                for (final MapEntry(:key, :value) in partnerSections.entries)
                  DropdownMenuItem(value: key, child: Text(value)),
              ],
            ),
          const SizedBox(width: 8),
          if (g.approved)
            OutlinedButton(
              key: ValueKey('partner-revoke-$key'),
              onPressed: () => _act(
                () => _api.partnerRevoke(_partner, kind, g.label),
                'Təsdiq geri alındı.',
              ),
              child: const Text('Geri al'),
            )
          else if (kind == 'brand')
            FilledButton(
              key: ValueKey('partner-approve-$key'),
              onPressed: () => _act(
                () => _api.partnerApprove(_partner, kind, g.label, null),
                'Təsdiqləndi.',
              ),
              child: const Text('Təsdiqlə'),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final o = _overview;
    final groups = o == null
        ? const <PartnerGroup>[]
        : (_tab == 0 ? o.categories : o.brands)
              .where((g) => g.label.toLowerCase().contains(_filter))
              .toList();
    return AdminPage(
      title: 'Partnyor məhsulları',
      subtitle:
          'Trendyol (AWIN) feed-indən gələn məhsullar. Tətbiqdə yalnız '
          'kateqoriyası və brendi təsdiqlənmiş, şəkli təmizlənmiş məhsullar '
          '"Sənə özəl" tövsiyəsində "Reklam" işarəsi ilə görünür. AI qiyməti '
          'və komissiyanı görmür.',
      maxWidth: 1000,
      actions: [
        if (widget.state.isAdmin)
          FilledButton.icon(
            key: const ValueKey('partner-run'),
            onPressed: o == null || !o.configured
                ? null
                : () => _act(
                    () => _api.partnerRunNow(_partner),
                    'Yeniləmə başladı. Bir neçə dəqiqəyə yenidən baxın.',
                  ),
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('İndi yenilə'),
          ),
      ],
      children: [
        if (_error != null)
          Notice(
            tone: NoticeTone.danger,
            icon: Icons.error_outline,
            title: errorText(_error!),
          ),
        if (o == null && _error == null) const LoadingBlock(),
        if (o != null) ...[
          if (!o.configured)
            const Notice(
              key: ValueKey('partner-not-configured'),
              title: 'Feed ünvanı hələ qeyd olunmayıb',
              body:
                  'AWIN-də Trendyol proqramı təsdiqlənəndən sonra feed '
                  'ünvanını admin Secrets Manager-ə yazır '
                  '(deploy/aws/put-prod-partner-feed-secret.sh).',
            ),
          ResponsiveGrid(
            children: [
              StatCard(label: 'Son yeniləmə', value: _run(o.lastRun)),
              StatCard(
                label: 'Məhsullar',
                value: '${o.products}',
                valueKey: const ValueKey('partner-products'),
              ),
              StatCard(
                label: 'Tətbiqdə görünür',
                value: '${o.shown}',
                valueKey: const ValueKey('partner-shown'),
                highlight: true,
              ),
            ],
          ),
          const SizedBox(height: 16),
          PillTabs(
            labels: const ['Kateqoriyalar', 'Brendlər'],
            keys: const [
              ValueKey('partner-tab-categories'),
              ValueKey('partner-tab-brands'),
            ],
            selected: _tab,
            onSelected: (i) => setState(() => _tab = i),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('partner-filter'),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Axtar',
            ),
            onChanged: (v) => setState(() => _filter = v.toLowerCase()),
          ),
          const SizedBox(height: 12),
          Card(
            child: groups.isEmpty
                ? const EmptyState(
                    icon: Icons.storefront_outlined,
                    title: 'Hələ heç nə yoxdur',
                    body: 'Feed yenilənəndən sonra burada görünəcək.',
                  )
                : Column(children: [for (final g in groups) _group(g)]),
          ),
        ],
      ],
    );
  }
}
