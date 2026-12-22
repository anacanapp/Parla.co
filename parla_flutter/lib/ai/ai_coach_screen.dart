import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:parla_shared/parla_shared.dart';

import '../l10n/app_localizations.dart';
import '../parla_scope.dart';
import '../routes.dart';
import '../sport/body_numbers.dart';
import '../sport/exercise_text.dart';
import '../sport/sport_labels.dart';
import '../ui/brand.dart';
import '../ui/common.dart';
import 'ai_consent.dart';

/// The AI coach: more questions on top of the fitness answers, then a
/// four-week plan made by the AI from the exercise catalogue only. The
/// person sees it before it replaces the rule-based plan, and can go back
/// to that plan at any time. Nothing but answer ids, an age band and the
/// language leave the app (see `CoachRequest`). Height, weight and target
/// weight are optional and stay on the phone (`BodyStore`): only the aim
/// she picks is sent.
class AiCoachScreen extends StatefulWidget {
  const AiCoachScreen({super.key});

  @override
  State<AiCoachScreen> createState() => _AiCoachScreenState();
}

enum _Step {
  body,
  aim,
  experience,
  activity,
  place,
  equipment,
  avoid,
  feel,
  event,
  energy,
  preview,
}

class _AiCoachScreenState extends State<AiCoachScreen> {
  _Step _step = _Step.body;
  String _experience = 'none';
  String _activity = 'low';
  final _equipment = <String>{'mat'};
  String _aim = 'tone';
  bool _aimSuggested = false;
  String _place = 'home';
  final _avoid = <String>{'none'};
  String _feel = 'energetic';
  String _event = 'none';
  String _energy = 'medium';
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _target = TextEditingController();
  BodyNumbers? _stored;
  BodyProblem? _problem;
  int? _age;
  CoachPlan? _plan;
  bool _busy = false;
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final scope = ParlaScope.of(context);
    final book = scope.sport;
    if (book.coachPlan case final coach?) {
      _plan = coach;
      _step = _Step.preview;
    }
    if (book.answersOf('fitness')?.dumbbells ?? false) {
      _equipment.add('light_dumbbells');
    }
    _loadBody(scope);
  }

  Future<void> _loadBody(ParlaScope scope) async {
    final numbers = await BodyStore.read(scope.api.accountId);
    int? age;
    try {
      final year = (await scope.api.myProfile())?.birthYear;
      if (year != null) age = scope.clock().year - year;
    } on Object {
      age = null; // No estimate without the age.
    }
    if (!mounted) return;
    setState(() {
      _age = age;
      _stored = numbers;
      if (numbers != null) {
        _height.text = '${numbers.heightCm}';
        _weight.text = _kg(numbers.weightKg);
        if (numbers.targetKg case final t?) _target.text = _kg(t);
      }
    });
  }

  @override
  void dispose() {
    _height.dispose();
    _weight.dispose();
    _target.dispose();
    super.dispose();
  }

  static String _kg(double kg) =>
      kg == kg.roundToDouble() ? '${kg.round()}' : kg.toStringAsFixed(1);

  static double? _number(String text) =>
      double.tryParse(text.trim().replaceAll(',', '.'));

  bool get _bodyEmpty =>
      _height.text.trim().isEmpty &&
      _weight.text.trim().isEmpty &&
      _target.text.trim().isEmpty;

  /// The numbers typed so far, when height and weight are valid.
  BodyNumbers? get _typed {
    final h = int.tryParse(_height.text.trim());
    final w = _number(_weight.text);
    if (BodyNumbers.check(h, w, null) != null) return null;
    final t = _number(_target.text);
    final targetOk = t != null && BodyNumbers.check(h, w, t) == null;
    return BodyNumbers(
      heightCm: h!,
      weightKg: w!,
      targetKg: targetOk ? t : null,
    );
  }

  bool get _underweight => _typed?.underweight ?? false;

  Future<void> _saveBody() async {
    if (_bodyEmpty) {
      setState(() => _step = _Step.aim);
      return;
    }
    final h = int.tryParse(_height.text.trim());
    final w = _number(_weight.text);
    final t = _target.text.trim().isEmpty ? null : _number(_target.text);
    final problem = _target.text.trim().isNotEmpty && t == null
        ? BodyProblem.targetLow
        : BodyNumbers.check(h, w, t);
    if (problem != null) {
      setState(() => _problem = problem);
      return;
    }
    final numbers = BodyNumbers(heightCm: h!, weightKg: w!, targetKg: t);
    await BodyStore.write(ParlaScope.of(context).api.accountId, numbers);
    if (!mounted) return;
    setState(() {
      _stored = numbers;
      _problem = null;
      if (numbers.suggestedAim case final aim?) {
        _aim = aim;
        _aimSuggested = true;
      }
      if (numbers.underweight && _aim == 'fat_loss') {
        _aim = 'tone';
        _aimSuggested = false;
      }
      _step = _Step.aim;
    });
  }

  Future<void> _deleteBody() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final account = ParlaScope.of(context).api.accountId;
    if (account != null) await BodyStore.erase(account);
    if (!mounted) return;
    setState(() {
      _stored = null;
      _problem = null;
      _aimSuggested = false;
      _height.clear();
      _weight.clear();
      _target.clear();
    });
    messenger.showSnackBar(SnackBar(content: Text(l10n.coachBodyDeleted)));
  }

  String get _language =>
      contentLanguageFor(Localizations.localeOf(context).languageCode);

  void _back() {
    if (_step == _Step.body ||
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
      // Only answer ids: no height, weight or target weight.
      final request = CoachRequest(
        answers: answers,
        experience: _experience,
        activity: _activity,
        equipment: Set.of(_equipment),
        aim: _aim,
        place: _place,
        avoid: Set.of(_avoid),
        feel: _feel,
        event: _event,
        energy: _energy,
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

    final text = Theme.of(context).textTheme;
    Widget note(String s) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Text(s, style: text.bodyMedium),
    );
    List<Widget> singles(
      String prefix,
      List<String> ids,
      String Function(String) label,
      String current,
      void Function(String) pick,
    ) => [
      for (final id in ids)
        _single('$prefix-$id', label(id), current == id, () => pick(id)),
    ];
    List<Widget> checks(
      String prefix,
      List<String> ids,
      String Function(String) label,
      Set<String> chosen,
      void Function(String, bool) toggle,
    ) => [
      for (final id in ids)
        ParlaOptionCard(
          selected: chosen.contains(id),
          child: CheckboxListTile(
            key: ValueKey('$prefix-$id'),
            value: chosen.contains(id),
            onChanged: (on) => setState(() => toggle(id, on == true)),
            title: Text(label(id)),
          ),
        ),
    ];

    final last = _step == _Step.energy;
    final (title, body) = switch (_step) {
      _Step.body => (l10n.coachBodyTitle, _bodyFields(l10n)),
      _Step.aim => (
        l10n.coachAim,
        [
          ...singles(
            'coach-aim',
            [
              for (final id in CoachOptions.aims)
                if (id != 'fat_loss' || !_underweight) id,
            ],
            (id) => _aimLabel(l10n, id),
            _aim,
            (id) {
              _aim = id;
              _aimSuggested = false;
            },
          ),
          if (_underweight) note(l10n.coachUnderweight),
          note(l10n.coachAimNote),
        ],
      ),
      _Step.experience => (
        l10n.coachExperience,
        singles(
          'coach-exp',
          CoachOptions.experience,
          (id) => _experienceLabel(l10n, id),
          _experience,
          (id) => _experience = id,
        ),
      ),
      _Step.activity => (
        l10n.coachActivity,
        singles(
          'coach-act',
          CoachOptions.activity,
          (id) => _activityLabel(l10n, id),
          _activity,
          (id) => _activity = id,
        ),
      ),
      _Step.place => (
        l10n.coachPlace,
        [
          ...singles(
            'coach-place',
            CoachOptions.places,
            (id) => _placeLabel(l10n, id),
            _place,
            (id) => _place = id,
          ),
          if (_place != 'home') note(l10n.coachPlaceNote),
        ],
      ),
      _Step.equipment => (
        l10n.coachEquipment,
        checks(
          'coach-eq',
          CoachOptions.equipment,
          (id) => _equipmentLabel(l10n, id),
          _equipment,
          (id, on) => on ? _equipment.add(id) : _equipment.remove(id),
        ),
      ),
      _Step.avoid => (
        l10n.coachAvoid,
        checks(
          'coach-avoid',
          CoachOptions.avoid,
          (id) => _avoidLabel(l10n, id),
          _avoid,
          (id, on) {
            if (!on) {
              _avoid.remove(id);
            } else if (id == 'none') {
              _avoid
                ..clear()
                ..add(id);
            } else {
              _avoid
                ..remove('none')
                ..add(id);
            }
            if (_avoid.isEmpty) _avoid.add('none');
          },
        ),
      ),
      _Step.feel => (
        l10n.coachFeel,
        singles(
          'coach-feel',
          CoachOptions.feel,
          (id) => _feelLabel(l10n, id),
          _feel,
          (id) => _feel = id,
        ),
      ),
      _Step.event => (
        l10n.coachEvent,
        singles(
          'coach-event',
          CoachOptions.events,
          (id) => _eventLabel(l10n, id),
          _event,
          (id) => _event = id,
        ),
      ),
      _ => (
        l10n.coachEnergy,
        singles(
          'coach-energy',
          CoachOptions.energy,
          (id) => _energyLabel(l10n, id),
          _energy,
          (id) => _energy = id,
        ),
      ),
    };
    return ParlaPage(
      eyebrow: l10n.aiBadge,
      title: title,
      subtitle: switch (_step) {
        _Step.body => l10n.coachIntro,
        _Step.aim when _aimSuggested => l10n.coachAimSuggested,
        _ => null,
      },
      step: _step.index + 1,
      steps: _Step.values.length - 1,
      onBack: _back,
      busy: _busy,
      primaryLabel: last ? l10n.coachBuild : l10n.sportNext,
      onPrimary: switch (_step) {
        _ when last => () => _build(answers),
        _Step.body => _saveBody,
        _ => () => setState(() => _step = _Step.values[_step.index + 1]),
      },
      secondary: [
        if (_step == _Step.body)
          TextButton(
            key: const ValueKey('coach-body-skip'),
            onPressed: () => setState(() {
              _problem = null;
              _step = _Step.aim;
            }),
            child: Text(l10n.coachBodySkip),
          ),
      ],
      children: [
        ...body,
        if (_busy) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.aiWorking,
              key: const ValueKey('coach-working'),
              style: text.bodyMedium,
            ),
          ),
        ],
        if (last) ...[const SizedBox(height: 16), const AiNote()],
      ],
    );
  }

  /// Height, weight and target weight (phone only) and the estimate.
  List<Widget> _bodyFields(AppLocalizations l10n) {
    final text = Theme.of(context).textTheme;
    final typed = _typed;
    final fat = typed?.bodyFat(_age);
    Widget field(String key, TextEditingController c, String label) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        key: ValueKey(key),
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
          LengthLimitingTextInputFormatter(5),
        ],
        decoration: InputDecoration(labelText: label),
        onChanged: (_) => setState(() => _problem = null),
      ),
    );
    final h = int.tryParse(_height.text.trim());
    return [
      Text(l10n.coachBodyIntro, style: text.bodyMedium),
      const SizedBox(height: 16),
      field('coach-height', _height, l10n.coachHeight),
      field('coach-weight', _weight, l10n.coachWeight),
      field('coach-target', _target, l10n.coachTarget),
      if (_problem case final problem?)
        Text(
          switch (problem) {
            BodyProblem.height => l10n.coachHeightInvalid,
            BodyProblem.weight => l10n.coachWeightInvalid,
            BodyProblem.targetLow => l10n.coachTargetLow(
              h == null ? '' : _kg(BodyRules.minTarget(h)),
            ),
          },
          key: const ValueKey('coach-body-problem'),
          style: text.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      if (fat != null) ...[
        const SizedBox(height: 8),
        Text(
          l10n.coachBodyFat('$fat'),
          key: const ValueKey('coach-body-fat'),
          style: text.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(l10n.coachBodyFatNote, style: text.bodySmall),
      ],
      if (typed != null && typed.underweight) ...[
        const SizedBox(height: 8),
        Text(l10n.coachUnderweight, style: text.bodyMedium),
      ],
      if (_stored != null)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            key: const ValueKey('coach-body-delete'),
            onPressed: _deleteBody,
            child: Text(l10n.coachBodyDelete),
          ),
        ),
    ];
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
  'band' => l10n.coachEqBand,
  'kettlebell' => l10n.coachEqKettlebell,
  'gym_machines' => l10n.coachEqGym,
  _ => l10n.coachEqMat,
};

String _aimLabel(AppLocalizations l10n, String id) => switch (id) {
  'fat_loss' => l10n.coachAimFatLoss,
  'maintain' => l10n.coachAimMaintain,
  'muscle' => l10n.coachAimMuscle,
  _ => l10n.coachAimTone,
};

String _placeLabel(AppLocalizations l10n, String id) => switch (id) {
  'gym' => l10n.coachPlaceGym,
  'outdoor' => l10n.coachPlaceOutdoor,
  _ => l10n.coachPlaceHome,
};

String _avoidLabel(AppLocalizations l10n, String id) => switch (id) {
  'jumping' => l10n.coachAvoidJumping,
  'floor' => l10n.coachAvoidFloor,
  _ => l10n.coachAvoidNone,
};

String _feelLabel(AppLocalizations l10n, String id) => switch (id) {
  'strong' => l10n.coachFeelStrong,
  'light' => l10n.coachFeelLight,
  'calm' => l10n.coachFeelCalm,
  _ => l10n.coachFeelEnergetic,
};

String _eventLabel(AppLocalizations l10n, String id) => switch (id) {
  'wedding' => l10n.coachEventWedding,
  'holiday' => l10n.coachEventHoliday,
  'other' => l10n.coachEventOther,
  _ => l10n.coachEventNone,
};

String _energyLabel(AppLocalizations l10n, String id) => switch (id) {
  'low' => l10n.coachEnergyLow,
  'high' => l10n.coachEnergyHigh,
  _ => l10n.coachEnergyMedium,
};
