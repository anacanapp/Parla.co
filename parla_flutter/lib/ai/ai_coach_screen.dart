import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../sport/exercise_text.dart';
import '../sport/sport_labels.dart';
import '../ui/brand.dart';
import '../ui/common.dart';
import 'ai_consent.dart';

/// The AI coach: three more questions on top of the fitness answers, then a
/// four-week plan made by the AI from the exercise catalogue only. The
/// person sees it before it replaces the rule-based plan, and can go back
/// to that plan at any time. Nothing but answer ids, an age band and the
/// language leave the app (see `CoachRequest`).
class AiCoachScreen extends StatefulWidget {
  const AiCoachScreen({super.key});

  @override
  State<AiCoachScreen> createState() => _AiCoachScreenState();
}

enum _Step { experience, activity, equipment, preview }

class _AiCoachScreenState extends State<AiCoachScreen> {
  _Step _step = _Step.experience;
  String _experience = 'none';
  String _activity = 'low';
  final _equipment = <String>{'mat'};
  CoachPlan? _plan;
  bool _busy = false;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final book = ParlaScope.of(context).sport;
    if (book.coachPlan case final coach?) {
      _plan = coach;
      _step = _Step.preview;
    }
    if (book.answersOf('fitness')?.dumbbells ?? false) {
      _equipment.add('light_dumbbells');
    }
  }

  String get _language =>
      contentLanguageFor(Localizations.localeOf(context).languageCode);

  void _back() {
    if (_step == _Step.experience ||
        (_step == _Step.preview &&
            _plan == ParlaScope.of(context).sport.coachPlan)) {
      context.go(Routes.sport, extra: 'fitness');
    } else {
      setState(() => _step = _Step.values[_step.index - 1]);
    }
  }

  Future<void> _build(SportAnswers answers) async {
    final scope = ParlaScope.of(context);
    final l10n = AppLocalizations.of(context);
    final language = _language;
    if (!await ensureAiConsent(context)) return;
    if (!mounted) return;
    setState(() => _busy = true);
    try {
      final request = CoachRequest(
        answers: answers,
        experience: _experience,
        activity: _activity,
        equipment: Set.of(_equipment),
      );
      final raw = await scope.api.aiCoachPlan(
        jsonEncode(request.toJson()),
        language,
      );
      final plan = CoachPlan.fromJson(jsonDecode(raw));
      if (!mounted) return;
      if (plan == null) {
        showError(context, l10n.error_ai_unavailable);
      } else {
        setState(() {
          _plan = plan;
          _step = _Step.preview;
        });
      }
    } on Object catch (e) {
      if (mounted) showError(context, errorMessage(l10n, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _start() async {
    final book = ParlaScope.of(context).sport;
    await book.setCoach(_plan!);
    if (mounted) context.go(Routes.sport, extra: 'fitness');
  }

  /// Switches to the ready plan or back to the kept AI plan.
  Future<void> _use(bool coach) async {
    final book = ParlaScope.of(context).sport;
    await book.useCoach(coach);
    if (mounted) context.go(Routes.sport, extra: 'fitness');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final answers = ParlaScope.of(context).sport.answersOf('fitness');
    if (answers == null) {
      return ParlaPage(
        eyebrow: l10n.aiBadge,
        title: l10n.coachTitle,
        subtitle: l10n.coachNeedsQuiz,
        onBack: () => context.go(Routes.sport, extra: 'fitness'),
        primaryLabel: l10n.sportNext,
        onPrimary: () => context.go(Routes.sportQuiz, extra: 'fitness'),
        children: const [],
      );
    }
    if (answers.doctorLimit || answers.pregnancy != 'no') {
      return ParlaPage(
        eyebrow: l10n.aiBadge,
        title: l10n.coachTitle,
        subtitle: l10n.error_ai_not_allowed,
        onBack: () => context.go(Routes.sport, extra: 'fitness'),
        children: const [],
      );
    }
    if (_step == _Step.preview && _plan != null) return _preview(l10n);

    final last = _step == _Step.equipment;
    final (title, body) = switch (_step) {
      _Step.experience => (
        l10n.coachExperience,
        [
          for (final id in CoachOptions.experience)
            _single(
              'coach-exp-$id',
              _experienceLabel(l10n, id),
              _experience == id,
              () => _experience = id,
            ),
        ],
      ),
      _Step.activity => (
        l10n.coachActivity,
        [
          for (final id in CoachOptions.activity)
            _single(
              'coach-act-$id',
              _activityLabel(l10n, id),
              _activity == id,
              () => _activity = id,
            ),
        ],
      ),
      _ => (
        l10n.coachEquipment,
        [
          for (final id in CoachOptions.equipment)
            ParlaOptionCard(
              selected: _equipment.contains(id),
              child: CheckboxListTile(
                key: ValueKey('coach-eq-$id'),
                value: _equipment.contains(id),
                onChanged: (on) => setState(
                  () => on == true ? _equipment.add(id) : _equipment.remove(id),
                ),
                title: Text(_equipmentLabel(l10n, id)),
              ),
            ),
        ],
      ),
    };
    return ParlaPage(
      eyebrow: l10n.aiBadge,
      title: title,
      subtitle: _step == _Step.experience ? l10n.coachIntro : null,
      step: _step.index + 1,
      steps: 3,
      onBack: _back,
      busy: _busy,
      primaryLabel: last ? l10n.coachBuild : l10n.sportNext,
      onPrimary: last
          ? () => _build(answers)
          : () => setState(() => _step = _Step.values[_step.index + 1]),
      children: [
        ...body,
        if (_busy) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.aiWorking,
              key: const ValueKey('coach-working'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
        if (last) ...[const SizedBox(height: 16), const AiNote()],
      ],
    );
  }

  Widget _preview(AppLocalizations l10n) {
    final plan = _plan!;
    final text = Theme.of(context).textTheme;
    final book = ParlaScope.of(context).sport;
    final kept = plan == book.coachPlan;
    final active = kept && book.coach != null;
    final week = plan.weekPlan(0);
    // Plans saved before the AI was told to use names may hold ids.
    final notes = [
      for (final n in plan.notes)
        ?AiText.withNames(n, (id) {
          final (name, _) = exerciseText(id, plan.language);
          return name == id ? null : name;
        }),
    ];
    return ParlaPage(
      eyebrow: l10n.aiBadge,
      title: l10n.coachPreviewTitle,
      onBack: _back,
      primaryLabel: active
          ? null
          : (kept ? l10n.coachUseMine : l10n.coachStart),
      onPrimary: active ? null : (kept ? () => _use(true) : _start),
      secondary: [
        if (kept)
          TextButton(
            key: const ValueKey('coach-new'),
            onPressed: () => setState(() => _step = _Step.experience),
            child: Text(l10n.coachBuild),
          ),
        if (active)
          TextButton(
            key: const ValueKey('coach-rules'),
            onPressed: () => _use(false),
            child: Text(l10n.coachUseRules),
          ),
      ],
      children: [
        if (notes.isNotEmpty) ...[
          Text(l10n.coachNotes, style: text.titleMedium),
          const SizedBox(height: 8),
          for (final n in notes)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('• $n', style: text.bodyMedium),
            ),
          const SizedBox(height: 12),
        ],
        Text(l10n.coachWeek(1), style: text.titleMedium),
        const SizedBox(height: 8),
        for (final (i, w) in week.workouts.indexed)
          ParlaOptionCard(
            key: ValueKey('coach-day-${i + 1}'),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}. ${sportTypeLabel(l10n, w.type)}'
                    '${w.focus.isEmpty ? '' : ' · ${w.focus.map((f) => sportAreaLabel(l10n, f)).join(', ')}'}',
                    style: text.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  for (final item in w.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(
                        '${exerciseText(item.exercise.id, plan.language).$1} — '
                        '${item.exercise.mode == ExerciseMode.reps ? l10n.sportSetsReps(item.sets, item.amount) : l10n.sportSetsSeconds(item.sets, item.amount)}',
                        style: text.bodyMedium,
                      ),
                    ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        const AiNote(),
      ],
    );
  }

  Widget _single(String key, String label, bool selected, VoidCallback pick) =>
      ParlaOptionCard(
        selected: selected,
        child: ListTile(
          key: ValueKey(key),
          selected: selected,
          selectedColor: ParlaColors.espresso,
          title: Text(label),
          trailing: selected ? const Icon(Icons.check) : null,
          onTap: () => setState(pick),
        ),
      );
}

String _experienceLabel(AppLocalizations l10n, String id) => switch (id) {
  'under_6m' => l10n.coachExpUnder6m,
  '6_24m' => l10n.coachExp6to24m,
  'over_2y' => l10n.coachExpOver2y,
  _ => l10n.coachExpNone,
};

String _activityLabel(AppLocalizations l10n, String id) => switch (id) {
  'some' => l10n.coachActSome,
  'active' => l10n.coachActActive,
  _ => l10n.coachActLow,
};

String _equipmentLabel(AppLocalizations l10n, String id) => switch (id) {
  'chair' => l10n.coachEqChair,
  'wall' => l10n.coachEqWall,
  'light_dumbbells' => l10n.coachEqDumbbells,
  _ => l10n.coachEqMat,
};
