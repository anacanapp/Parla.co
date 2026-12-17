/// "Sənə özəl": five care areas with their own questions; the AI suggests
/// product types, key ingredients and brands for the answers.
///
/// DRAFT QUESTIONS by the Parla team, NOT REVIEWED by a dermatologist or a
/// make-up artist. Questions never ask about a diagnosis, photos, weight or
/// height. A warning sign sends the person to a doctor instead of the AI.
/// Brands (owner decision, 2026-12-13): products from the Parla catalogue
/// first, then brand examples by the AI, marked as examples. Sponsorship
/// never changes the choice.
library;

import 'dart:convert';

import 'ai_rules.dart';
import 'content_rules.dart';
import 'quiz.dart' show QuizOption;

/// The five areas.
abstract final class ForYouSections {
  static const all = ['face', 'makeup', 'body', 'hands_feet', 'hair'];

  /// The shop category whose products may be suggested for [section].
  static String productCategoryOf(String section) => switch (section) {
    'hands_feet' => 'body',
    _ => section,
  };
}

/// One question of an area.
class ForYouQuestion {
  const ForYouQuestion(
    this.id,
    this.text,
    this.options, {
    this.multiple = false,
    this.maxChoices,
    this.warning = false,
  });

  final String id;
  final Map<String, String> text;
  final List<QuizOption> options;
  final bool multiple;
  final int? maxChoices;

  /// Any option but "none" sends her to a doctor and the AI is not asked.
  final bool warning;

  bool hasOption(String id) => options.any((o) => o.id == id);
}

QuizOption _o(
  String id,
  String az,
  String ru,
  String en, {
  bool only = false,
}) => QuizOption(id, {'az': az, 'ru': ru, 'en': en}, exclusive: only);

Map<String, String> _t(String az, String ru, String en) => {
  'az': az,
  'ru': ru,
  'en': en,
};

final _budget = ForYouQuestion(
  'budget',
  _t('Büdcən necədir?', 'Какой у тебя бюджет?', 'What is your budget?'),
  [
    _o('budget', 'Sərfəli', 'Доступный', 'Affordable'),
    _o('mid', 'Orta', 'Средний', 'Mid-range'),
    _o('premium', 'Premium', 'Премиум', 'Premium'),
  ],
);

final _fragrance = ForYouQuestion(
  'fragrance',
  _t(
    'Ətirli məhsullar?',
    'Ароматизированные средства?',
    'Fragranced products?',
  ),
  [
    _o('any', 'Fərqi yoxdur', 'Без разницы', 'No preference'),
    _o(
      'free',
      'Ətirsiz istəyirəm',
      'Хочу без отдушек',
      'I prefer fragrance-free',
    ),
  ],
);

final _pregnancy = ForYouQuestion(
  'pregnancy',
  _t(
    'Hamiləsən və ya əmizdirirsən?',
    'Ты беременна или кормишь грудью?',
    'Are you pregnant or breastfeeding?',
  ),
  [
    _o('no', 'Xeyr', 'Нет', 'No'),
    _o('pregnant', 'Hamiləyəm', 'Беременна', 'Pregnant'),
    _o('breastfeeding', 'Əmizdirirəm', 'Кормлю грудью', 'Breastfeeding'),
  ],
);

final _skinType = ForYouQuestion(
  'skin_type',
  _t(
    'Dərin günortaya necə olur?',
    'Какая кожа к середине дня?',
    'How is your skin by midday?',
  ),
  [
    _o('dry', 'Quru, dartılır', 'Сухая, стянутая', 'Dry, tight'),
    _o('oily', 'Hər yeri parlayır', 'Блестит везде', 'Shiny all over'),
    _o('combination', 'T-zona parlayır', 'Блестит Т-зона', 'Shiny T-zone'),
    _o('normal', 'Rahat', 'Комфортно', 'Comfortable'),
  ],
);

/// The questions of every area, in order.
final Map<String, List<ForYouQuestion>> forYouQuestions = {
  'face': [
    ForYouQuestion(
      'warning',
      _t(
        'Bunlardan biri var?',
        'Есть ли что-то из этого?',
        'Do you have any of these?',
      ),
      [
        _o('none', 'Heç biri', 'Ничего из этого', 'None of these', only: true),
        _o(
          'mole',
          'Ölçüsü, rəngi dəyişən xal',
          'Родинка меняет размер или цвет',
          'A mole changing size or colour',
        ),
        _o(
          'wound',
          'Sağalmayan yara',
          'Незаживающая ранка',
          'A sore that does not heal',
        ),
        _o(
          'painful',
          'Ağrılı, dərin sızanaqlar',
          'Болезненные глубокие высыпания',
          'Painful, deep breakouts',
        ),
      ],
      multiple: true,
      warning: true,
    ),
    _skinType,
    ForYouQuestion(
      'sensitivity',
      _t(
        'Dərin nə qədər həssasdır?',
        'Насколько кожа чувствительна?',
        'How sensitive is your skin?',
      ),
      [
        _o(
          'often',
          'Tez qızarır, göynəyir',
          'Часто краснеет, щиплет',
          'Often red or stinging',
        ),
        _o('sometimes', 'Bəzən', 'Иногда', 'Sometimes'),
        _o('rarely', 'Demək olar ki, yox', 'Почти никогда', 'Rarely'),
      ],
    ),
    ForYouQuestion(
      'concerns',
      _t(
        'Nəyi dəyişmək istəyirsən?',
        'Что хочешь изменить?',
        'What would you like to change?',
      ),
      [
        _o('breakouts', 'Sızanaqlar', 'Высыпания', 'Breakouts'),
        _o(
          'pores',
          'Məsamələr, qara nöqtələr',
          'Поры, чёрные точки',
          'Pores, blackheads',
        ),
        _o(
          'spots',
          'Ləkələr, qeyri-bərabər ton',
          'Пятна, неровный тон',
          'Dark spots, uneven tone',
        ),
        _o('redness', 'Qızartı', 'Покраснения', 'Redness'),
        _o('dullness', 'Solğunluq', 'Тусклость', 'Dullness'),
        _o('lines', 'İncə xətlər', 'Мелкие морщинки', 'Fine lines'),
        _o('dehydration', 'Susuzluq hissi', 'Обезвоженность', 'Dehydration'),
        _o('eyes', 'Göz altı', 'Зона под глазами', 'Under-eye area'),
      ],
      multiple: true,
    ),
    ForYouQuestion(
      'spf',
      _t(
        'Gün kremi istifadə edirsən?',
        'Пользуешься солнцезащитным кремом?',
        'Do you use sunscreen?',
      ),
      [
        _o('daily', 'Hər gün', 'Каждый день', 'Every day'),
        _o('sometimes', 'Bəzən', 'Иногда', 'Sometimes'),
        _o('never', 'Yox', 'Нет', 'No'),
      ],
    ),
    ForYouQuestion(
      'routine',
      _t(
        'Neçə addımlıq qulluq istəyirsən?',
        'Сколько шагов ухода хочешь?',
        'How many steps do you want?',
      ),
      [
        _o('minimal', '2–3 addım', '2–3 шага', '2–3 steps'),
        _o('moderate', '4–5 addım', '4–5 шагов', '4–5 steps'),
        _o('full', 'Tam qulluq', 'Полный уход', 'A full routine'),
      ],
    ),
    _pregnancy,
    _fragrance,
    _budget,
  ],
  'makeup': [
    _skinType,
    ForYouQuestion(
      'depth',
      _t('Dərinin tonu?', 'Тон кожи?', 'Your skin tone?'),
      [
        _o('fair', 'Çox açıq', 'Очень светлый', 'Fair'),
        _o('light', 'Açıq', 'Светлый', 'Light'),
        _o('medium', 'Orta', 'Средний', 'Medium'),
        _o('tan', 'Tünd', 'Смуглый', 'Tan'),
        _o('deep', 'Çox tünd', 'Глубокий', 'Deep'),
      ],
    ),
    ForYouQuestion(
      'undertone',
      _t(
        'Biləyindəki damarlar hansı rəngdədir?',
        'Какого цвета вены на запястье?',
        'What colour are the veins on your wrist?',
      ),
      [
        _o(
          'cool',
          'Göy, bənövşəyi (soyuq)',
          'Синие, фиолетовые (холодный)',
          'Blue, purple (cool)',
        ),
        _o('warm', 'Yaşıl (isti)', 'Зелёные (тёплый)', 'Green (warm)'),
        _o(
          'neutral',
          'Qarışıq (neytral)',
          'Смешанные (нейтральный)',
          'Mixed (neutral)',
        ),
        _o('unsure', 'Bilmirəm', 'Не знаю', 'Not sure'),
      ],
    ),
    ForYouQuestion(
      'coverage',
      _t(
        'Necə örtücülük istəyirsən?',
        'Какое покрытие нравится?',
        'How much coverage?',
      ),
      [
        _o('sheer', 'Yüngül', 'Лёгкое', 'Sheer'),
        _o('medium', 'Orta', 'Среднее', 'Medium'),
        _o('full', 'Tam', 'Плотное', 'Full'),
      ],
    ),
    ForYouQuestion(
      'finish',
      _t('Hansı görünüş?', 'Какой финиш?', 'Which finish?'),
      [
        _o('matte', 'Mat', 'Матовый', 'Matte'),
        _o('natural', 'Təbii', 'Естественный', 'Natural'),
        _o('dewy', 'Parıltılı', 'Сияющий', 'Dewy'),
      ],
    ),
    ForYouQuestion(
      'focus',
      _t('Nəyə ehtiyacın var?', 'Что нужно?', 'What do you need?'),
      [
        _o('base', 'Tonal və konsiler', 'Тон и консилер', 'Base and concealer'),
        _o('eyes', 'Gözlər', 'Глаза', 'Eyes'),
        _o('brows', 'Qaşlar', 'Брови', 'Brows'),
        _o('lips', 'Dodaqlar', 'Губы', 'Lips'),
        _o('cheeks', 'Yanaqlar', 'Скулы и румяна', 'Cheeks'),
      ],
      multiple: true,
    ),
    ForYouQuestion(
      'occasion',
      _t(
        'Harada istifadə edəcəksən?',
        'Для какого случая?',
        'For which occasion?',
      ),
      [
        _o('everyday', 'Hər gün', 'Каждый день', 'Every day'),
        _o('work', 'İş', 'Работа', 'Work'),
        _o('evening', 'Axşam, tədbir', 'Вечер, событие', 'Evening, events'),
      ],
    ),
    ForYouQuestion(
      'sensitive_eyes',
      _t(
        'Gözlərin həssasdır və ya linza taxırsan?',
        'Чувствительные глаза или линзы?',
        'Sensitive eyes or contact lenses?',
      ),
      [_o('yes', 'Bəli', 'Да', 'Yes'), _o('no', 'Xeyr', 'Нет', 'No')],
    ),
    ForYouQuestion(
      'experience',
      _t('Makiyajda təcrübən?', 'Опыт в макияже?', 'Your make-up experience?'),
      [
        _o('beginner', 'Yeni başlayıram', 'Только начинаю', 'Just starting'),
        _o('some', 'Bir az bilirəm', 'Немного умею', 'Some'),
        _o('confident', 'Əminəm', 'Уверенно', 'Confident'),
      ],
    ),
    _budget,
  ],
  'body': [
    ForYouQuestion(
      'body_skin',
      _t(
        'Bədən dərin necədir?',
        'Какая кожа тела?',
        'How is the skin on your body?',
      ),
      [
        _o('dry', 'Quru', 'Сухая', 'Dry'),
        _o('normal', 'Normal', 'Нормальная', 'Normal'),
        _o('oily', 'Yağlı', 'Жирная', 'Oily'),
      ],
    ),
    ForYouQuestion(
      'concerns',
      _t(
        'Nəyi dəyişmək istəyirsən?',
        'Что хочешь изменить?',
        'What would you like to change?',
      ),
      [
        _o('dryness', 'Quruluq, qaşınma', 'Сухость, зуд', 'Dryness, itching'),
        _o(
          'bumps',
          'Kiçik qabarcıqlar (toyuq dərisi)',
          'Мелкие бугорки («гусиная кожа»)',
          'Small bumps ("chicken skin")',
        ),
        _o(
          'back_breakouts',
          'Kürəkdə sızanaq',
          'Высыпания на спине',
          'Breakouts on the back',
        ),
        _o('stretch_marks', 'Çatlar', 'Растяжки', 'Stretch marks'),
        _o('uneven', 'Qeyri-bərabər ton', 'Неровный тон', 'Uneven tone'),
        _o('ingrown', 'Batan tüklər', 'Вросшие волосы', 'Ingrown hairs'),
        _o('firmness', 'Elastiklik', 'Упругость', 'Firmness'),
      ],
      multiple: true,
    ),
    ForYouQuestion(
      'hair_removal',
      _t(
        'Tükləri necə təmizləyirsən?',
        'Как удаляешь волосы?',
        'How do you remove hair?',
      ),
      [
        _o('shaving', 'Ülgüc', 'Бритва', 'Shaving'),
        _o('waxing', 'Mum, şəkər', 'Воск, шугаринг', 'Waxing, sugaring'),
        _o('laser', 'Lazer', 'Лазер', 'Laser'),
        _o('none', 'Etmirəm', 'Не удаляю', 'I don’t'),
      ],
    ),
    ForYouQuestion(
      'sun',
      _t(
        'Gündə nə qədər günəşdə olursan?',
        'Сколько времени на солнце?',
        'How much sun do you get?',
      ),
      [
        _o('low', 'Az', 'Мало', 'Little'),
        _o('medium', 'Orta', 'Средне', 'Some'),
        _o('high', 'Çox', 'Много', 'A lot'),
      ],
    ),
    _pregnancy,
    _fragrance,
    _budget,
  ],
  'hands_feet': [
    ForYouQuestion(
      'warning',
      _t(
        'Bunlardan biri var?',
        'Есть ли что-то из этого?',
        'Do you have any of these?',
      ),
      [
        _o('none', 'Heç biri', 'Ничего из этого', 'None of these', only: true),
        _o(
          'wound',
          'Ayaqda sağalmayan yara',
          'Незаживающая ранка на стопе',
          'A sore on the foot that does not heal',
        ),
        _o(
          'nail_change',
          'Dırnaq qalınlaşıb, rəngi dəyişib',
          'Ноготь утолщён, изменил цвет',
          'A thickened or discoloured nail',
        ),
        _o(
          'doctor_feet',
          'Həkim ayaqlarıma diqqət etməyimi deyib',
          'Врач просил следить за стопами',
          'A doctor asked me to watch my feet',
        ),
      ],
      multiple: true,
      warning: true,
    ),
    ForYouQuestion('hands', _t('Əllər üçün?', 'Для рук?', 'For your hands?'), [
      _o('dry_hands', 'Quru əllər', 'Сухие руки', 'Dry hands'),
      _o('cuticles', 'Dırnaq ətrafı', 'Кутикула', 'Cuticles'),
      _o('nails', 'Kövrək dırnaqlar', 'Ломкие ногти', 'Brittle nails'),
      _o('spots', 'Ləkələr', 'Пятна', 'Dark spots'),
      _o('none', 'Problem yoxdur', 'Всё в порядке', 'All good'),
    ], multiple: true),
    ForYouQuestion('feet', _t('Ayaqlar üçün?', 'Для стоп?', 'For your feet?'), [
      _o('dry_heels', 'Quru daban', 'Сухие пятки', 'Dry heels'),
      _o(
        'cracked_heels',
        'Çatlamış daban',
        'Трещины на пятках',
        'Cracked heels',
      ),
      _o('calluses', 'Döyənək', 'Мозоли', 'Calluses'),
      _o('odor', 'Tər və qoxu', 'Потливость и запах', 'Sweat and odour'),
      _o('none', 'Problem yoxdur', 'Всё в порядке', 'All good'),
    ], multiple: true),
    ForYouQuestion(
      'washing',
      _t(
        'Əllərini tez-tez yuyursan?',
        'Часто моешь руки?',
        'Do you wash your hands often?',
      ),
      [
        _o('often', 'Bəli, çox', 'Да, очень', 'Yes, a lot'),
        _o('normal', 'Adi qədər', 'Как обычно', 'As usual'),
      ],
    ),
    ForYouQuestion('manicure', _t('Manikür?', 'Маникюр?', 'Manicure?'), [
      _o('gel', 'Gel lak', 'Гель-лак', 'Gel polish'),
      _o('polish', 'Adi lak', 'Обычный лак', 'Regular polish'),
      _o('none', 'Etmirəm', 'Не делаю', 'None'),
    ]),
    _fragrance,
    _budget,
  ],
  'hair': [
    ForYouQuestion(
      'warning',
      _t(
        'Bunlardan biri var?',
        'Есть ли что-то из этого?',
        'Do you have any of these?',
      ),
      [
        _o('none', 'Heç biri', 'Ничего из этого', 'None of these', only: true),
        _o(
          'patches',
          'Birdən yaranan keçəl sahələr',
          'Внезапные участки облысения',
          'Sudden bald patches',
        ),
        _o(
          'heavy_loss',
          'Son aylarda çox güclü tökülmə',
          'Очень сильное выпадение в последние месяцы',
          'Very heavy shedding in recent months',
        ),
        _o(
          'scalp_pain',
          'Baş dərisində ağrı, yara',
          'Боль или ранки на коже головы',
          'Pain or sores on the scalp',
        ),
      ],
      multiple: true,
      warning: true,
    ),
    ForYouQuestion(
      'hair_type',
      _t('Saçın necədir?', 'Какие у тебя волосы?', 'What is your hair like?'),
      [
        _o('straight', 'Düz', 'Прямые', 'Straight'),
        _o('wavy', 'Dalğalı', 'Волнистые', 'Wavy'),
        _o('curly', 'Buruq', 'Кудрявые', 'Curly'),
        _o('coily', 'Çox buruq', 'Очень кудрявые', 'Coily'),
      ],
    ),
    ForYouQuestion(
      'thickness',
      _t('Saç teli?', 'Толщина волоса?', 'Hair strands?'),
      [
        _o('fine', 'İncə', 'Тонкие', 'Fine'),
        _o('medium', 'Orta', 'Средние', 'Medium'),
        _o('thick', 'Qalın', 'Толстые', 'Thick'),
      ],
    ),
    ForYouQuestion('scalp', _t('Baş dərisi?', 'Кожа головы?', 'Your scalp?'), [
      _o('dry', 'Quru', 'Сухая', 'Dry'),
      _o('oily', 'Tez yağlanır', 'Быстро жирнеет', 'Gets oily fast'),
      _o('flakes', 'Kəpək', 'Перхоть', 'Flakes'),
      _o('sensitive', 'Həssas', 'Чувствительная', 'Sensitive'),
      _o('normal', 'Normal', 'Нормальная', 'Normal'),
    ]),
    ForYouQuestion(
      'concerns',
      _t(
        'Nəyi dəyişmək istəyirsən?',
        'Что хочешь изменить?',
        'What would you like to change?',
      ),
      [
        _o('shedding', 'Tökülmə', 'Выпадение', 'Shedding'),
        _o('breakage', 'Qırılma', 'Ломкость', 'Breakage'),
        _o('frizz', 'Pırpızlıq', 'Пушистость', 'Frizz'),
        _o('dullness', 'Parıltısızlıq', 'Тусклость', 'Dullness'),
        _o('split_ends', 'Uc ayrılması', 'Секущиеся кончики', 'Split ends'),
        _o('color', 'Rəngin solması', 'Вымывание цвета', 'Colour fading'),
        _o('volume', 'Həcm', 'Объём', 'Volume'),
      ],
      multiple: true,
    ),
    ForYouQuestion(
      'treated',
      _t(
        'Saçına nə edilib?',
        'Что делали с волосами?',
        'What has been done to your hair?',
      ),
      [
        _o('none', 'Heç nə', 'Ничего', 'Nothing'),
        _o('colored', 'Boyanıb', 'Окрашены', 'Coloured'),
        _o('bleached', 'Açılıb', 'Осветлены', 'Bleached'),
        _o(
          'straightened',
          'Keratin, düzləşdirmə',
          'Кератин, выпрямление',
          'Keratin, straightened',
        ),
      ],
    ),
    ForYouQuestion(
      'heat',
      _t('Fen, ütü?', 'Фен, утюжок?', 'Hair dryer, straightener?'),
      [
        _o('rarely', 'Az', 'Редко', 'Rarely'),
        _o(
          'weekly',
          'Həftədə bir neçə dəfə',
          'Несколько раз в неделю',
          'A few times a week',
        ),
        _o('daily', 'Hər gün', 'Каждый день', 'Every day'),
      ],
    ),
    ForYouQuestion(
      'wash',
      _t(
        'Saçını nə vaxtdan bir yuyursan?',
        'Как часто моешь голову?',
        'How often do you wash your hair?',
      ),
      [
        _o('daily', 'Hər gün', 'Каждый день', 'Every day'),
        _o('2_3', 'Həftədə 2–3 dəfə', '2–3 раза в неделю', '2–3 times a week'),
        _o('weekly', 'Həftədə bir', 'Раз в неделю', 'Once a week'),
      ],
    ),
    _pregnancy,
    _budget,
  ],
};

/// Checks and helpers for the answers.
abstract final class ForYouRules {
  /// Whether [answers] ("question id" → option ids) fit [section].
  static bool answersValid(String section, Map<String, Object?> answers) {
    final questions = forYouQuestions[section];
    if (questions == null) return false;
    if (answers.length != questions.length) return false;
    for (final q in questions) {
      final v = answers[q.id];
      if (v is! List || v.isEmpty) return false;
      if (!q.multiple && v.length != 1) return false;
      if (v.length > (q.maxChoices ?? q.options.length)) return false;
      if (v.toSet().length != v.length) return false;
      if (!v.every((x) => x is String && q.hasOption(x))) return false;
      final exclusive = q.options.where((o) => o.exclusive).map((o) => o.id);
      if (v.length > 1 && v.any(exclusive.contains)) return false;
    }
    return true;
  }

  /// Whether a warning sign was chosen: no AI, a doctor first.
  static bool seeDoctor(String section, Map<String, Object?> answers) {
    for (final q in forYouQuestions[section] ?? const <ForYouQuestion>[]) {
      if (!q.warning) continue;
      final v = answers[q.id];
      if (v is List && v.any((x) => x != 'none')) return true;
    }
    return false;
  }

  /// [json] decoded as answers, or `null`.
  static Map<String, Object?>? decode(String section, String json) {
    if (json.length > 4096) return null;
    try {
      final v = jsonDecode(json);
      if (v is! Map<String, Object?>) return null;
      return answersValid(section, v) ? v : null;
    } on FormatException {
      return null;
    }
  }
}

/// One step of the suggested routine.
class ForYouStep {
  const ForYouStep(
    this.when,
    this.productType,
    this.ingredients,
    this.why, [
    this.products = const [],
    this.area,
  ]);

  /// The most brand products the AI suggests for one step.
  static const maxProducts = 3;

  static const times = ['morning', 'evening', 'both', 'weekly', 'as_needed'];

  /// Make-up areas in the order of application; the app shows the area's
  /// name instead of a time of day ("none" for the other sections).
  static const makeupAreas = [
    'prep',
    'base',
    'conceal',
    'brows',
    'eyes',
    'cheeks',
    'lips',
    'set',
  ];

  final String when;
  final String productType;
  final List<String> ingredients;
  final String why;

  /// Brand products for this step (from different brands where possible).
  final List<ForYouExample> products;

  /// The make-up area of this step (one of [makeupAreas]), or `null`.
  final String? area;

  Map<String, Object?> toJson() => {
    'when': when,
    'productType': productType,
    'ingredients': ingredients,
    'why': why,
    'products': [for (final p in products) p.toJson()],
    if (area != null) 'area': area,
  };
}

/// A brand example by the AI (not from the catalogue).
class ForYouExample {
  const ForYouExample(this.brand, this.product, this.productType, [this.offer]);

  final String brand;
  final String product;
  final String productType;

  /// The partner shop's offer for this product (picture, price, link), when
  /// it is one of the approved partner products.
  final ForYouOffer? offer;

  Map<String, Object?> toJson() => {
    'brand': brand,
    'product': product,
    'productType': productType,
    if (offer != null) 'offer': offer!.toJson(),
  };
}

/// A partner shop's offer (affiliate): the picture Parla serves, the price
/// when the advice was made, and the partner's link. Nothing about the user
/// is in it.
class ForYouOffer {
  const ForYouOffer({
    required this.partner,
    required this.price,
    required this.currency,
    required this.url,
    this.imageUrl,
  });

  /// Shown names of the partners.
  static const partnerNames = {'trendyol': 'Trendyol'};

  /// Partner id, e.g. `trendyol`.
  final String partner;

  /// The partner's shown name.
  String get partnerName => partnerNames[partner] ?? partner;

  /// "24.90".
  final String price;

  /// ISO code, e.g. AZN.
  final String currency;

  /// The partner's link (https).
  final String url;

  /// The picture's address on Parla's media host (https), or `null`.
  final String? imageUrl;

  Map<String, Object?> toJson() => {
    'partner': partner,
    'price': price,
    'currency': currency,
    'url': url,
    if (imageUrl != null) 'imageUrl': imageUrl,
  };

  /// The offer of [raw], or `null` when anything is off.
  static ForYouOffer? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final partner = raw['partner'];
    final price = raw['price'];
    final currency = raw['currency'];
    final url = raw['url'];
    final image = raw['imageUrl'];
    if (partner is! String || !RegExp(r'^[a-z]{2,20}$').hasMatch(partner)) {
      return null;
    }
    if (price is! String || !RegExp(r'^\d{1,6}\.\d{2}$').hasMatch(price)) {
      return null;
    }
    if (currency is! String || !RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      return null;
    }
    if (url is! String || !ContentRules.isAdUrl(url)) return null;
    final imageUrl = image is String && ContentRules.isAdUrl(image)
        ? image
        : null;
    return ForYouOffer(
      partner: partner,
      price: price,
      currency: currency,
      url: url,
      imageUrl: imageUrl,
    );
  }
}

/// The advice for one area, checked.
class ForYouAdvice {
  const ForYouAdvice({
    required this.section,
    required this.language,
    required this.summary,
    required this.steps,
    this.avoid = const [],
    this.tips = const [],
    this.catalog = const [],
    this.examples = const [],
    this.seeDoctor = false,
  });

  /// The "see a doctor first" advice for a warning sign.
  const ForYouAdvice.doctor(this.section, this.language)
    : summary = '',
      steps = const [],
      avoid = const [],
      tips = const [],
      catalog = const [],
      examples = const [],
      seeDoctor = true;

  final String section;
  final String language;
  final String summary;
  final List<ForYouStep> steps;
  final List<String> avoid;
  final List<String> tips;

  /// Ids of Parla catalogue products, best first.
  final List<int> catalog;
  final List<ForYouExample> examples;
  final bool seeDoctor;

  /// The most steps kept (owner, 2026-12-14: a full make-up routine with
  /// every area chosen needs about 10).
  static const maxSteps = 10;

  Map<String, Object?> toJson() => {
    'section': section,
    'language': language,
    'summary': summary,
    'steps': [for (final s in steps) s.toJson()],
    'avoid': avoid,
    'tips': tips,
    'catalog': catalog,
    'examples': [for (final e in examples) e.toJson()],
    'seeDoctor': seeDoctor,
  };

  /// The advice from the AI's JSON ([raw]) or a stored one, cleaned:
  /// banned words drop the text, catalogue ids must be in [productIds]
  /// (when given). `null` when nothing usable is left.
  static ForYouAdvice? fromJson(
    Object? raw, {
    required String section,
    required String language,
    Set<int>? productIds,
  }) {
    if (raw is! Map) return null;
    if (raw['seeDoctor'] == true) return ForYouAdvice.doctor(section, language);
    final summary = AiText.clean(raw['summary'], max: 400);
    final steps = <ForYouStep>[];
    for (final s in raw['steps'] is List ? raw['steps'] as List : const []) {
      if (s is! Map) continue;
      final type = AiText.clean(s['productType'], max: 60);
      final why = AiText.clean(s['why'], max: 200);
      if (type == null || why == null) continue;
      steps.add(
        ForYouStep(
          ForYouStep.times.contains(s['when'])
              ? s['when'] as String
              : 'as_needed',
          type,
          AiText.cleanList(s['ingredients'], count: 5, max: 40),
          why,
          _examples(s['products'], type).take(ForYouStep.maxProducts).toList(),
          ForYouStep.makeupAreas.contains(s['area'])
              ? s['area'] as String
              : null,
        ),
      );
    }
    if (summary == null || steps.isEmpty) return null;
    // Stored advice and older answers have one list; newer ones keep the
    // products in the steps, and the list repeats them for app versions
    // that only show the list.
    final examples = raw['examples'] is List
        ? _examples(raw['examples'], null)
        : [for (final s in steps) ...s.products];
    final ids = <int>[];
    for (final id
        in raw['catalog'] is List ? raw['catalog'] as List : const []) {
      final n = id is num ? id.toInt() : int.tryParse('$id');
      if (n != null && (productIds?.contains(n) ?? true) && !ids.contains(n)) {
        ids.add(n);
      }
    }
    return ForYouAdvice(
      section: section,
      language: language,
      summary: summary,
      steps: steps.take(maxSteps).toList(),
      avoid: AiText.cleanList(raw['avoid'], count: 5, max: 160),
      tips: AiText.cleanList(raw['tips'], count: 5, max: 200),
      catalog: ids.take(6).toList(),
      examples: examples.take(maxSteps * ForYouStep.maxProducts).toList(),
    );
  }

  /// Brand products from [raw]; [type] is the step's product type when
  /// they belong to a step.
  static List<ForYouExample> _examples(Object? raw, String? type) => [
    for (final e in raw is List ? raw : const [])
      if (e is Map)
        if ((
              AiText.clean(e['brand'], max: 40),
              AiText.clean(e['product'], max: 120),
              type ?? AiText.clean(e['productType'], max: 60),
            )
            case (final String b, final String p, final String t))
          ForYouExample(b, p, t, ForYouOffer.fromJson(e['offer'])),
  ];
}
