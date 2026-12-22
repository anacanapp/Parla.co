/// The onboarding quiz (screens M-09 to M-13).
///
/// DRAFT CONTENT from the content sheet "Parla — Məzmun" (test_suallari),
/// NOT EXPERT-APPROVED: every question has `approved: false` until a
/// dermatologist (and, for the health questions, a lawyer) reviews it.
/// The sheet's age question is left out: the age comes from the birth year
/// and the app is 18+ only. The warning-signs question is our own. Questions only ask about diagnoses a doctor has already made,
/// never infer a condition (MDR rule, see the regulation analysis).
library;

import 'texts/translations.dart';

/// Groups of questions, in the order the quiz asks them.
enum QuizSection { skin, health, lifestyle, body, hair, safety }

/// One answer option with its text per language.
class QuizOption {
  const QuizOption(this.id, this.text, {this.exclusive = false});

  final String id;
  final Map<String, String> text;

  /// Cannot be combined with other options ("none of these").
  final bool exclusive;
}

/// One quiz question.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.section,
    required this.text,
    required this.options,
    this.why = const {},
    this.multiple = false,
    this.sensitive = false,
    this.stored = true,
    this.redFlagOptionIds = const {},
    this.approved = false,
    this.maxChoices,
    this.asked = true,
  });

  final String id;
  final QuizSection section;
  final Map<String, String> text;
  final List<QuizOption> options;

  /// Why we ask, per language (shown under the question).
  final Map<String, String> why;

  /// Several options may be chosen.
  final bool multiple;

  /// Health data (GDPR Art. 9): only asked with the health consent, stored
  /// encrypted, and every such question can be declined.
  final bool sensitive;

  /// `false`: the answer never leaves the device (warning signs).
  final bool stored;

  /// Options that must send the user to the "see a doctor" screen (M-12).
  final Set<String> redFlagOptionIds;

  /// Reviewed and approved by an expert.
  final bool approved;

  /// The most options the app lets the user pick (`null`: no limit). Only
  /// the app enforces it: older app builds may send more, and the server
  /// still accepts them.
  final int? maxChoices;

  /// `false`: no longer asked, but answers from older app builds are still
  /// accepted and still shape the routine.
  final bool asked;

  /// Whether the user may skip this question ("I'd rather not answer").
  bool get declinable => sensitive || !stored;

  QuizOption? option(String id) {
    for (final o in options) {
      if (o.id == id) return o;
    }
    return null;
  }

  /// Whether [optionIds] is a well-formed answer to this question.
  bool accepts(List<String> optionIds) {
    if (optionIds.isEmpty) return false;
    if (optionIds.toSet().length != optionIds.length) return false;
    if (!multiple && optionIds.length != 1) return false;
    final chosen = <QuizOption>[];
    for (final id in optionIds) {
      final o = option(id);
      if (o == null) return false;
      chosen.add(o);
    }
    if (chosen.length > 1 && chosen.any((o) => o.exclusive)) return false;
    return true;
  }
}

/// Version of the question set; stored with answers.
const quizContentVersion = 'quiz-2026-12-tone1';

/// Questions added since the first question set: people who took the quiz
/// before are offered just the ones they have not answered (Home card).
/// `undertone` came with `quiz-2026-12-tone1`, the others with
/// `quiz-2026-12-derm1`.
const quizQuestionsAddedLater = {
  'flushing',
  'marks_tendency',
  'sun_reaction',
  'diagnosed_conditions',
  'undertone',
};

/// The text in az, ru and en, plus its translations into the other
/// interface languages (`texts/translations.dart`).
Map<String, String> _t(String az, String ru, String en) =>
    withTranslations({'az': az, 'ru': ru, 'en': en});

final _often = QuizOption('often', _t("Tez-tez", "Часто", "Often"));
final _sometimes = QuizOption('sometimes', _t("Bəzən", "Иногда", "Sometimes"));
final _never = QuizOption(
  'never',
  _t("Demək olar ki, heç vaxt", "Почти никогда", "Almost never"),
);
final _preferNot = QuizOption(
  'prefer_not',
  _t("Demək istəmirəm", "Предпочитаю не отвечать", "Prefer not to say"),
  exclusive: true,
);

/// The questions, in the order the quiz asks them (owner-approved draft
/// "Test sualları v2", 2026-12-02; still waiting for a dermatologist).
final List<QuizQuestion> quizQuestions = [
  QuizQuestion(
    id: 'skin_type',
    section: QuizSection.skin,
    text: _t(
      "Üzünü yumşaq təmizləyici ilə yuyandan 1–2 saat sonra, heç nə sürtmədən dərin necə olur?",
      "Какая кожа лица через 1–2 часа после умывания мягким средством, если ничего не наносить?",
      "One to two hours after washing with a gentle cleanser, with nothing applied, how does your face feel?",
    ),
    why: _t(
      "Təmizləyicini və kremin teksturasını buna görə seçirik.",
      "По этому подбираем тебе очищение и текстуру крема.",
      "This helps us pick your cleanser and moisturiser texture.",
    ),
    options: [
      QuizOption(
        'dry',
        _t(
          "Dartılır, bəzən qabıq verir",
          "Стянутая, иногда шелушится",
          "Tight, sometimes flaky",
        ),
      ),
      QuizOption(
        'oily',
        _t("Bütün üz parlayır", "Блестит всё лицо", "Shiny all over"),
      ),
      QuizOption(
        'combination',
        _t(
          "Alın, burun, çənə parlayır, yanaqlar normal və ya quru",
          "Блестят лоб, нос и подбородок, щёки нормальные или сухие",
          "Forehead, nose and chin get shiny; cheeks normal or dry",
        ),
      ),
      QuizOption(
        'normal',
        _t(
          "Rahatdır, nə dartılır, nə parlayır",
          "Комфортно: не стягивает и не блестит",
          "Comfortable: neither tight nor shiny",
        ),
      ),
      QuizOption('unsure', _t("Bilmirəm", "Не знаю", "Not sure")),
    ],
  ),
  QuizQuestion(
    id: 'sensitivity',
    section: QuizSection.skin,
    text: _t(
      "Kosmetika sürtəndə dərin ilk dəqiqələrdə göynəyir, yanır, qaşınır və ya qızarır?",
      "Бывает ли, что в первые минуты после нанесения косметики кожу щиплет, жжёт, она чешется или краснеет?",
      "When you apply skincare, does your skin sting, burn, itch or turn red in the first few minutes?",
    ),
    why: _t(
      "Həssas dəri üçün ətirsiz, yumşaq məhsullar seçir və güclü turşuları çıxarırıq.",
      "Для чувствительной кожи выбираем мягкие средства без отдушек и убираем сильные кислоты.",
      "For sensitive skin we choose gentle, fragrance-free products and skip strong acids.",
    ),
    options: [
      QuizOption(
        'often',
        _t("Əksər məhsullarda", "От большинства средств", "With most products"),
      ),
      QuizOption(
        'sometimes',
        _t("Bəzi məhsullarda", "От некоторых средств", "With some products"),
      ),
      _never,
    ],
  ),
  QuizQuestion(
    id: 'flushing',
    section: QuizSection.skin,
    text: _t(
      "İstidə, isti içkidən, ədviyyatlı yeməkdən və ya həyəcandan sonra üzün tez qızarır və qızartı uzun qalır?",
      "Краснеет ли лицо быстро и надолго от жары, горячих напитков, острой еды или волнения?",
      "Does your face flush quickly and stay red for a while after heat, hot drinks, spicy food or stress?",
    ),
    why: _t(
      "Tez qızaran dəriyə sakitləşdirici, yumşaq rutin qururuq.",
      "Для легко краснеющей кожи строим мягкий, успокаивающий уход.",
      "For skin that flushes easily we build a gentle, calming routine.",
    ),
    options: [_often, _sometimes, _never],
  ),
  QuizQuestion(
    id: 'concerns',
    section: QuizSection.skin,
    multiple: true,
    maxChoices: 3,
    text: _t(
      "İndi sənin üçün ən vacib olan məsələləri seç.",
      "Выбери самые важные для тебя сейчас задачи.",
      "Pick what matters most to you right now.",
    ),
    why: _t(
      "Aktiv addımları bu məqsədlərə görə əlavə edirik.",
      "Активные шаги добавляем под эти цели.",
      "We add active steps based on these goals.",
    ),
    options: [
      QuizOption(
        'blackheads',
        _t(
          "Qara nöqtələr, tıxanmış məsamələr",
          "Чёрные точки, забитые поры",
          "Blackheads, clogged pores",
        ),
      ),
      QuizOption(
        'breakouts',
        _t(
          "İltihablı sızanaqlar",
          "Воспалённые высыпания",
          "Inflamed breakouts",
        ),
      ),
      QuizOption(
        'dark_spots',
        _t(
          "Ləkələr, qeyri-bərabər ton",
          "Пятна, неровный тон",
          "Dark spots, uneven tone",
        ),
      ),
      QuizOption('redness', _t("Qızartı", "Покраснение", "Redness")),
      QuizOption(
        'dryness',
        _t("Quruluq, dartılma", "Сухость, стянутость", "Dryness, tightness"),
      ),
      QuizOption(
        'fine_lines',
        _t("İncə xətlər", "Мелкие морщины", "Fine lines"),
      ),
      QuizOption(
        'pores',
        _t("Geniş məsamələr", "Расширенные поры", "Enlarged pores"),
      ),
      QuizOption(
        'none',
        _t(
          "Xüsusi narahatlıq yoxdur",
          "Ничего особенного",
          "Nothing in particular",
        ),
        exclusive: true,
      ),
    ],
  ),
  QuizQuestion(
    id: 'marks_tendency',
    section: QuizSection.skin,
    text: _t(
      "Sızanaq, cızıq və ya yanıqdan sonra yerində qəhvəyi ləkə qalır?",
      "Остаются ли коричневые пятна после прыщей, царапин или ожогов?",
      "Do brown marks stay behind after spots, scratches or burns?",
    ),
    why: _t(
      "Ləkə qalmağa meyilli dəriyə gündəlik SPF və yumşaq aktivlər seçirik.",
      "Для кожи, склонной к пятнам, выбираем ежедневный SPF и мягкие активы.",
      "Skin prone to marks gets daily SPF and gentle actives.",
    ),
    options: [
      QuizOption('yes', _t("Bəli, adətən", "Да, обычно", "Yes, usually")),
      _sometimes,
      QuizOption('no', _t("Xeyr", "Нет", "No")),
    ],
  ),
  QuizQuestion(
    id: 'sun_reaction',
    section: QuizSection.skin,
    text: _t(
      "Yayda qorunmadan 30 dəqiqə günəşdə qalanda dərin nə edir?",
      "Что происходит с кожей, если летом 30 минут побыть на солнце без защиты?",
      "What does your skin do after 30 minutes of summer sun without protection?",
    ),
    why: _t(
      "SPF tövsiyəsini və xatırlatmaları buna görə tənzimləyirik.",
      "По этому настраиваем рекомендации по SPF и напоминания.",
      "We tune your SPF advice and reminders from this.",
    ),
    options: [
      QuizOption(
        'burns',
        _t("Yanır, qaralmır", "Сгорает, не загорает", "Burns, doesn't tan"),
      ),
      QuizOption(
        'burns_tans',
        _t(
          "Əvvəl yanır, sonra qaralır",
          "Сначала сгорает, потом загорает",
          "Burns first, then tans",
        ),
      ),
      QuizOption(
        'tans',
        _t(
          "Az yanır, asan qaralır",
          "Редко сгорает, легко загорает",
          "Rarely burns, tans easily",
        ),
      ),
      QuizOption(
        'never_burns',
        _t(
          "Demək olar ki, yanmır",
          "Почти никогда не сгорает",
          "Almost never burns",
        ),
      ),
    ],
  ),
  QuizQuestion(
    id: 'undertone',
    section: QuizSection.skin,
    text: _t(
      "Gün işığında biləyinin içindəki damarlar hansı rəngdə görünür?",
      "Какого цвета вены на внутренней стороне запястья при дневном свете?",
      "In daylight, what colour do the veins on the inside of your wrist look?",
    ),
    why: _t(
      "Dəri profilində alt tonunu və sənə yaraşan çalarları buna görə yazırıq.",
      "По этому описываем в профиле кожи подтон и подходящие тебе оттенки.",
      "This tells your skin profile your undertone and the shades that suit you.",
    ),
    options: [
      QuizOption(
        'cool',
        _t(
          "Göy, bənövşəyi (soyuq)",
          "Синие, фиолетовые (холодный)",
          "Blue, purple (cool)",
        ),
      ),
      QuizOption(
        'warm',
        _t("Yaşıl (isti)", "Зелёные (тёплый)", "Green (warm)"),
      ),
      QuizOption(
        'neutral',
        _t("Qarışıq (neytral)", "Смешанные (нейтральный)", "Mixed (neutral)"),
      ),
      QuizOption('unsure', _t("Bilmirəm", "Не знаю", "Not sure")),
    ],
  ),
  QuizQuestion(
    id: 'pregnancy',
    section: QuizSection.health,
    sensitive: true,
    text: _t(
      "Hazırda hamiləsən, uşağı əmizdirirsən və ya hamiləlik planlaşdırırsan?",
      "Ты сейчас беременна, кормишь грудью или планируешь беременность?",
      "Are you pregnant, breastfeeding or planning a pregnancy?",
    ),
    why: _t(
      "Bu dövrdə bəzi tərkiblər (məs. retinoidlər) tövsiyə olunmur. Cavabın yalnız rutini qurmaq üçün istifadə olunur və istənilən vaxt onu silə bilərsən.",
      "В этот период некоторые компоненты (напр., ретиноиды) не рекомендуются. Твой ответ используется только для подбора ухода, и ты можешь удалить его в любое время.",
      "Some ingredients, such as retinoids, aren't recommended during this time. Your answer is only used to build your routine and can be deleted any time.",
    ),
    options: [
      QuizOption('pregnant', _t("Hamiləyəm", "Беременна", "Pregnant")),
      QuizOption(
        'breastfeeding',
        _t("Əmizdirirəm", "Кормлю грудью", "Breastfeeding"),
      ),
      QuizOption(
        'trying',
        _t(
          "Hamiləlik planlaşdırıram",
          "Планирую беременность",
          "Planning a pregnancy",
        ),
      ),
      QuizOption('no', _t("Xeyr", "Нет", "No")),
      QuizOption(
        'prefer_not',
        _t("Demək istəmirəm", "Предпочитаю не отвечать", "Prefer not to say"),
      ),
    ],
  ),
  QuizQuestion(
    id: 'diagnosed_conditions',
    section: QuizSection.health,
    sensitive: true,
    multiple: true,
    text: _t(
      "Həkim sənə bunlardan hər hansı birinin diaqnozunu qoyub?",
      "Ставил ли тебе врач какой-либо из этих диагнозов?",
      "Has a doctor diagnosed you with any of these?",
    ),
    why: _t(
      "Bu hallarda bəzi tərkiblər dərini qıcıqlandıra bilər, ona görə rutinini daha yumşaq qururuq. Müalicəni yalnız həkimin təyin edir.",
      "При этих состояниях некоторые компоненты могут раздражать кожу, поэтому строим более мягкий уход. Лечение назначает только твой врач.",
      "Some ingredients can irritate skin with these conditions, so we build a gentler routine. Only your doctor sets treatment.",
    ),
    options: [
      QuizOption(
        'atopic_dermatitis',
        _t(
          "Atopik dermatit (ekzema)",
          "Атопический дерматит (экзема)",
          "Atopic dermatitis (eczema)",
        ),
      ),
      QuizOption('rosacea', _t("Rozasea", "Розацеа", "Rosacea")),
      QuizOption(
        'seborrheic_dermatitis',
        _t(
          "Seboreik dermatit",
          "Себорейный дерматит",
          "Seborrhoeic dermatitis",
        ),
      ),
      QuizOption('psoriasis', _t("Psoriaz", "Псориаз", "Psoriasis")),
      QuizOption(
        'none',
        _t("Heç biri", "Ничего из этого", "None of these"),
        exclusive: true,
      ),
      _preferNot,
    ],
  ),
  QuizQuestion(
    id: 'medications',
    section: QuizSection.health,
    sensitive: true,
    multiple: true,
    text: _t(
      "Hazırda həkimin təyin etdiyi bu dərmanlardan istifadə edirsən?",
      "Используешь ли ты сейчас какое-либо из этих средств, назначенных врачом?",
      "Are you currently using any of these, prescribed by a doctor?",
    ),
    why: _t(
      "Reseptli dərmanla eyni vaxtda güclü aktivlər qıcıqlanma yarada bilər. Belə halda rutinini sadə saxlayırıq.",
      "Сильные активы вместе с рецептурными средствами могут раздражать кожу. В таком случае твой уход будет простым.",
      "Strong actives alongside prescription treatments can irritate skin, so we keep your routine simple.",
    ),
    options: [
      QuizOption(
        'oral_isotretinoin',
        _t("Ağızdan izotretinoin", "Изотретиноин внутрь", "Oral isotretinoin"),
      ),
      QuizOption(
        'topical_rx',
        _t(
          "Dəriyə sürtülən reseptli krem və ya gel (retinoid, antibiotik, hormonlu krem)",
          "Рецептурный крем или гель (ретиноид, антибиотик, гормональный крем)",
          "A prescription cream or gel (retinoid, antibiotic, steroid cream)",
        ),
      ),
      QuizOption(
        'oral_other',
        _t(
          "Dəri üçün başqa həb: antibiotik və ya hormonal",
          "Другие таблетки для кожи: антибиотик или гормональные",
          "Other tablets for your skin: antibiotic or hormonal",
        ),
      ),
      QuizOption('none', _t("Xeyr", "Нет", "No"), exclusive: true),
      _preferNot,
    ],
  ),
  QuizQuestion(
    id: 'allergies',
    section: QuizSection.health,
    multiple: true,
    sensitive: true,
    text: _t(
      "Həkim və ya allergiya testi kosmetikada hansı maddəyə allergiyanı təsdiqləyib?",
      "На какие вещества в косметике врач или аллерготест подтвердил аллергию?",
      "Which cosmetic ingredients has a doctor or an allergy test confirmed you're allergic to?",
    ),
    why: _t(
      "“Yoxla” bölməsində bu maddələri sənin üçün işarələyirik.",
      "В разделе «Проверить» мы отметим эти вещества для тебя.",
      "We'll flag these ingredients for you in the Check section.",
    ),
    options: [
      QuizOption(
        'fragrance',
        _t("Ətir qarışıqları", "Отдушки", "Fragrance mixes"),
      ),
      QuizOption(
        'preservatives',
        _t(
          "Konservantlar (metilizotiazolinon və s.)",
          "Консерванты (метилизотиазолинон и др.)",
          "Preservatives (methylisothiazolinone etc.)",
        ),
      ),
      QuizOption('lanolin', _t("Lanolin", "Ланолин", "Lanolin")),
      QuizOption(
        'hair_dye',
        _t("Saç boyası (PPD)", "Краска для волос (PPD)", "Hair dye (PPD)"),
      ),
      QuizOption('none', _t("Yoxdur", "Нет", "None"), exclusive: true),
      QuizOption(
        'unsure',
        _t("Bilmirəm", "Не знаю", "Not sure"),
        exclusive: true,
      ),
    ],
  ),
  QuizQuestion(
    id: 'sun_exposure',
    section: QuizSection.lifestyle,
    text: _t(
      "Gündə birbaşa günəş altında nə qədər vaxt keçirirsən (yol, gəzinti, idman)?",
      "Сколько времени в день ты проводишь под прямым солнцем (дорога, прогулки, спорт)?",
      "How long are you in direct sun each day (commute, walks, sport)?",
    ),
    why: _t(
      "SPF-i təzələmək üçün xatırlatmaları buna görə qururuq.",
      "По этому настраиваем тебе напоминания обновить SPF.",
      "We use this to set reminders to reapply sunscreen.",
    ),
    options: [
      QuizOption('low', _t("1 saatdan az", "Меньше часа", "Less than an hour")),
      QuizOption('medium', _t("1–3 saat", "1–3 часа", "1–3 hours")),
      QuizOption(
        'high',
        _t("3 saatdan çox", "Больше 3 часов", "More than 3 hours"),
      ),
    ],
  ),
  QuizQuestion(
    id: 'makeup_spf',
    section: QuizSection.lifestyle,
    text: _t(
      "Makiyaj və ya suya davamlı SPF istifadə edirsən?",
      "Ты пользуешься макияжем или водостойким SPF?",
      "Do you wear makeup or water-resistant sunscreen?",
    ),
    why: _t(
      "Belədirsə, axşam rutininə iki mərhələli təmizləmə əlavə edirik.",
      "Если да, добавим тебе вечернее двухэтапное очищение.",
      "If so, we add an evening double cleanse.",
    ),
    options: [
      QuizOption('daily', _t("Hər gün", "Каждый день", "Every day")),
      QuizOption('sometimes', _t("Bəzən", "Иногда", "Sometimes")),
      QuizOption('no', _t("Xeyr", "Нет", "No")),
    ],
  ),
  QuizQuestion(
    id: 'routine_level',
    section: QuizSection.lifestyle,
    text: _t(
      "Rutinə nə qədər vaxt ayıra bilərsən?",
      "Сколько времени ты готова уделять уходу?",
      "How much time can you give your routine?",
    ),
    why: _t(
      "Qısa və sadə rutini hər gün davam etdirmək daha asandır.",
      "Короткий простой уход легче соблюдать каждый день.",
      "A short, simple routine is easier to stick with.",
    ),
    options: [
      QuizOption(
        'minimal',
        _t("Minimum: 3 addım", "Минимум: 3 шага", "Minimal: 3 steps"),
      ),
      QuizOption(
        'standard',
        _t("Orta: 4–5 addım", "Средний: 4–5 шагов", "Standard: 4–5 steps"),
      ),
      QuizOption('full', _t("Tam rutin", "Полный уход", "Full routine")),
    ],
  ),
  QuizQuestion(
    id: 'actives_experience',
    section: QuizSection.lifestyle,
    text: _t(
      "Retinol, retinal, AHA/BHA turşuları və ya C vitamini serumu istifadə etmisən?",
      "Пользовалась ли ты ретинолом, ретиналем, кислотами AHA/BHA или сывороткой с витамином C?",
      "Have you used retinol, retinal, AHA/BHA acids or a vitamin C serum?",
    ),
    why: _t(
      "Təcrübən yoxdursa, aktivləri yavaş-yavaş, bir-bir əlavə edirik.",
      "Если опыта нет, добавляем активы постепенно, по одному.",
      "If you're new to them, we add actives slowly, one at a time.",
    ),
    options: [
      QuizOption('never', _t("Heç vaxt", "Никогда", "Never")),
      QuizOption('some', _t("Bir neçə dəfə", "Несколько раз", "A few times")),
      QuizOption(
        'regular',
        _t(
          "Müntəzəm (3 aydan çox)",
          "Регулярно (дольше 3 месяцев)",
          "Regularly (over 3 months)",
        ),
      ),
    ],
  ),
  // No longer asked (2026-12-02): sensitive, flushing, eczema, rosacea and
  // fragrance-allergy answers turn the fragrance-free filter on by
  // themselves. Kept so older app builds can still save it.
  QuizQuestion(
    id: 'fragrance_pref',
    section: QuizSection.lifestyle,
    asked: false,
    text: _t(
      "Ətirli məhsullara münasibətin necədir?",
      "Как ты относишься к средствам с отдушками?",
      "How do you feel about fragranced products?",
    ),
    options: [
      QuizOption(
        'avoid',
        _t("Ətirsiz istəyirəm", "Хочу без отдушек", "I prefer fragrance-free"),
      ),
      QuizOption('ok', _t("Fərqi yoxdur", "Всё равно", "No preference")),
    ],
  ),
  QuizQuestion(
    id: 'body_skin',
    section: QuizSection.body,
    text: _t(
      "Duşdan sonra krem sürtməsən, bədən dərin necə olur?",
      "Какая кожа тела после душа, если не наносить крем?",
      "After a shower, with no lotion, how does the skin on your body feel?",
    ),
    why: _t(
      "Bədən rutinini buna görə qururuq.",
      "По этому строим твой уход за телом.",
      "We build your body routine from this.",
    ),
    options: [
      QuizOption('dry', _t("Quru", "Сухая", "Dry")),
      QuizOption('normal', _t("Normal", "Нормальная", "Normal")),
      QuizOption('oily', _t("Yağlı", "Жирная", "Oily")),
      QuizOption(
        'rough_bumps',
        _t(
          "Qollarda/budlarda kobud düyünlər",
          "Шершавые бугорки на руках/бёдрах",
          "Rough bumps on arms/thighs",
        ),
      ),
    ],
  ),
  QuizQuestion(
    id: 'body_concerns',
    section: QuizSection.body,
    multiple: true,
    text: _t(
      "Bədəndə səni nə narahat edir?",
      "Что тебя беспокоит в коже тела?",
      "What bothers you about your body skin?",
    ),
    why: _t(
      "Sənə lazım olan addımları (əl, ayaq, kürək) buna görə əlavə edirik.",
      "По этому добавляем нужные тебе шаги (руки, стопы, спина).",
      "We add the steps you need (hands, feet, back).",
    ),
    options: [
      QuizOption(
        'back_acne',
        _t(
          "Kürək/sinədə səpgi",
          "Высыпания на спине/груди",
          "Back/chest breakouts",
        ),
      ),
      QuizOption(
        'dry_hands',
        _t(
          "Quru, çatlayan əllər",
          "Сухие, трескающиеся руки",
          "Dry, cracked hands",
        ),
      ),
      QuizOption(
        'cracked_heels',
        _t("Daban çatları", "Трещины на пятках", "Cracked heels"),
      ),
      QuizOption(
        'ingrown',
        _t(
          "Epilyasiyadan sonra batıq tüklər",
          "Вросшие волосы после эпиляции",
          "Ingrown hairs after hair removal",
        ),
      ),
      QuizOption('none', _t("Yoxdur", "Ничего", "Nothing"), exclusive: true),
    ],
  ),
  QuizQuestion(
    id: 'hair_type',
    section: QuizSection.hair,
    text: _t(
      "Saçının təbii forması?",
      "Естественная форма твоих волос?",
      "Your hair's natural texture?",
    ),
    why: _t(
      "Buruq saç daha tez quruyur və əlavə nəmləndirmə istəyir.",
      "Кудрявые волосы суше и нуждаются в дополнительном увлажнении.",
      "Curly hair tends to be drier and needs extra moisture.",
    ),
    options: [
      QuizOption('straight', _t("Düz", "Прямые", "Straight")),
      QuizOption('wavy', _t("Dalğalı", "Волнистые", "Wavy")),
      QuizOption('curly', _t("Buruq", "Кудрявые", "Curly")),
      QuizOption(
        'coily',
        _t("Çox buruq (qıvrım)", "Очень кудрявые (завитки-пружинки)", "Coily"),
      ),
    ],
  ),
  QuizQuestion(
    id: 'scalp',
    section: QuizSection.hair,
    multiple: true,
    text: _t(
      "Saçını yuyandan 1–2 gün sonra baş dərin necə olur?",
      "Какая кожа головы через 1–2 дня после мытья?",
      "One to two days after washing, how is your scalp?",
    ),
    why: _t(
      "Şampunun növünü və yuyunma tezliyini buna görə seçirik.",
      "По этому выбираем тебе шампунь и частоту мытья.",
      "We choose your shampoo and wash frequency from this.",
    ),
    options: [
      QuizOption(
        'oily',
        _t("Tez yağlanır", "Быстро жирнеет", "Gets oily quickly"),
      ),
      QuizOption('dry', _t("Quru, dartılır", "Сухая, стянутая", "Dry, tight")),
      QuizOption('flaky', _t("Kəpək var", "Есть перхоть", "Flaky / dandruff")),
      QuizOption(
        'itchy',
        _t("Qaşınır, qızarır", "Чешется, краснеет", "Itchy, red"),
      ),
      QuizOption(
        'normal',
        _t("Normal", "Нормальная", "Normal"),
        exclusive: true,
      ),
    ],
  ),
  QuizQuestion(
    id: 'hair_concerns',
    section: QuizSection.hair,
    multiple: true,
    text: _t(
      "Saçında səni nə narahat edir?",
      "Что тебя беспокоит в волосах?",
      "What bothers you about your hair?",
    ),
    why: _t(
      "Saç rutinində hansı addımların olacağını bu müəyyənləşdirir.",
      "От этого зависят шаги твоего ухода за волосами.",
      "This decides which steps go into your hair routine.",
    ),
    options: [
      QuizOption(
        'shedding',
        _t(
          "Adətindən çox tökülmə (darağda, yastıqda)",
          "Выпадение больше обычного (на расчёске, подушке)",
          "More shedding than usual (on your brush or pillow)",
        ),
      ),
      QuizOption(
        'breakage',
        _t(
          "Qırılma, parçalanmış uclar",
          "Ломкость, секущиеся кончики",
          "Breakage, split ends",
        ),
      ),
      QuizOption('frizz', _t("Qabarma", "Пушистость", "Frizz")),
      QuizOption('dullness', _t("Parlaqlıq yoxdur", "Тусклость", "Dullness")),
      QuizOption('none', _t("Yoxdur", "Ничего", "Nothing"), exclusive: true),
    ],
  ),
  QuizQuestion(
    id: 'heat_styling',
    section: QuizSection.hair,
    text: _t(
      "Fen, ütü və ya büzmə maşasını nə qədər tez-tez istifadə edirsən?",
      "Как часто ты пользуешься феном, утюжком или плойкой?",
      "How often do you use a blow-dryer, flat iron or curling iron?",
    ),
    why: _t(
      "İstidən qoruyucu addımı buna görə əlavə edirik.",
      "По этому добавляем шаг с термозащитой.",
      "We add a heat-protection step based on this.",
    ),
    options: [
      QuizOption(
        'often',
        _t(
          "Həftədə 3 dəfə və daha çox",
          "3 и более раз в неделю",
          "3+ times a week",
        ),
      ),
      QuizOption(
        'sometimes',
        _t("Həftədə 1–2 dəfə", "1–2 раза в неделю", "1–2 times a week"),
      ),
      QuizOption(
        'rarely',
        _t("Nadir və ya heç", "Редко или никогда", "Rarely or never"),
      ),
    ],
  ),
  QuizQuestion(
    id: 'wash_frequency',
    section: QuizSection.hair,
    text: _t(
      "Saçını nə qədər tez-tez yuyursan?",
      "Как часто ты моешь волосы?",
      "How often do you wash your hair?",
    ),
    why: _t(
      "Saç rutinin “yuyunma günləri”nə görə qurulur.",
      "Твой уход за волосами строится по дням мытья.",
      "Your hair routine is planned around wash days.",
    ),
    options: [
      QuizOption('daily', _t("Hər gün", "Каждый день", "Every day")),
      QuizOption(
        'every_2_3',
        _t("2–3 gündən bir", "Раз в 2–3 дня", "Every 2–3 days"),
      ),
      QuizOption('weekly', _t("Həftədə bir", "Раз в неделю", "Once a week")),
    ],
  ),
  QuizQuestion(
    id: 'hair_treated',
    section: QuizSection.hair,
    multiple: true,
    text: _t(
      "Saçın boyanıb və ya kimyəvi işlənib?",
      "Твои волосы окрашены или химически обработаны?",
      "Is your hair coloured or chemically treated?",
    ),
    why: _t(
      "Boyanmış saça həftəlik maska və yaxalanmayan kondisioner əlavə edirik.",
      "Для окрашенных волос добавляем маску и несмываемый кондиционер.",
      "For coloured hair we add a weekly mask and a leave-in conditioner.",
    ),
    options: [
      QuizOption('colored', _t("Boyanıb", "Окрашены", "Coloured")),
      QuizOption(
        'chemical',
        _t(
          "Kimyəvi düzləşdirmə və ya buruq",
          "Химическое выпрямление или завивка",
          "Chemically straightened or permed",
        ),
      ),
      QuizOption('none', _t("Xeyr", "Нет", "No"), exclusive: true),
    ],
  ),
  QuizQuestion(
    id: 'warning_signs',
    section: QuizSection.safety,
    stored: false,
    multiple: true,
    redFlagOptionIds: {
      'changing_mole',
      'non_healing',
      'hair_loss',
      'painful_rash',
      'severe_acne',
      'swelling',
    },
    text: _t(
      'Son vaxtlar bunlardan hər hansı birini görmüsən?',
      'Замечала ли ты недавно что-то из этого?',
      'Have you recently noticed any of these?',
    ),
    options: [
      QuizOption(
        'changing_mole',
        _t(
          'Yeni yaranan, forması, rəngi və ya ölçüsü dəyişən, qaşınan və ya qanayan xal',
          'Новая родинка или родинка, которая меняет форму, цвет или размер, чешется или кровоточит',
          'A new mole, or one that changes shape, colour or size, itches or bleeds',
        ),
      ),
      QuizOption(
        'non_healing',
        _t(
          '4 həftədən çox sağalmayan yara',
          'Ранка, которая не заживает больше 4 недель',
          "A sore that hasn't healed in over 4 weeks",
        ),
      ),
      QuizOption(
        'hair_loss',
        _t(
          'Qəfil, dəstə-dəstə və ya başda dairəvi keçəl yer qoyan saç tökülməsi',
          'Внезапное выпадение волос прядями или с круглыми проплешинами',
          'Sudden hair loss in clumps or with round bald patches',
        ),
      ),
      QuizOption(
        'painful_rash',
        _t(
          'Ağrılı, qabarcıqlı və ya sürətlə yayılan səpgi, xüsusən qızdırma ilə',
          'Болезненная, пузырчатая или быстро распространяющаяся сыпь, особенно с температурой',
          'A painful, blistering or fast-spreading rash, especially with a fever',
        ),
      ),
      QuizOption(
        'severe_acne',
        _t(
          'Dərin, ağrılı, çapıq qoyan sızanaqlar',
          'Глубокие болезненные прыщи, оставляющие рубцы',
          'Deep, painful spots that leave scars',
        ),
      ),
      QuizOption(
        'swelling',
        _t(
          'Kosmetikadan sonra üzün, göz qapaqlarının və ya dodaqların şişməsi',
          'Отёк лица, век или губ после косметики',
          'Swelling of the face, eyelids or lips after a product',
        ),
      ),
      QuizOption(
        'none',
        _t('Heç biri', 'Ничего из этого', 'None of these'),
        exclusive: true,
      ),
    ],
  ),
];

/// The question with [id], or `null`.
QuizQuestion? quizQuestion(String id) {
  for (final q in quizQuestions) {
    if (q.id == id) return q;
  }
  return null;
}

/// Answers keyed by question id. A declined question is absent from
/// [chosen] and present in [declined].
class QuizAnswers {
  const QuizAnswers({
    this.chosen = const {},
    this.declined = const {},
    this.months = const {},
  });

  final Map<String, List<String>> chosen;
  final Set<String> declined;

  /// The month ("2026-11") each health answer was last given or confirmed,
  /// as the server stored it; missing for older answers.
  final Map<String, String> months;

  List<String> of(String questionId) => chosen[questionId] ?? const [];

  bool has(String questionId, String optionId) =>
      of(questionId).contains(optionId);

  bool answered(String questionId) => chosen.containsKey(questionId);
}

/// Whether any answer is a warning sign that needs a doctor (M-12).
bool hasRedFlag(QuizAnswers answers) => quizQuestions.any(
  (q) => q.redFlagOptionIds.any((id) => answers.has(q.id, id)),
);
