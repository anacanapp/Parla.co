/// "Dəri profilin": a plain-language summary of the skin answers, shown
/// after the quiz and on the routine screen (owner, 2026-12-21).
///
/// It only restates what the answers say and what usually suits them. It
/// is NOT a diagnosis and never names a condition. No scores or ratings.
/// The gentle ingredients listed are general examples, not product picks;
/// actives such as acids and retinoids stay with the routine rules, which
/// know about pregnancy and medication. Vitamin C is left out for reactive
/// skin, as in the routine rules.
///
/// DRAFT TEXTS by the Parla team, NOT REVIEWED by a dermatologist.
library;

import 'quiz.dart';
import 'texts/translations.dart';

/// The parts of the profile, in the order they are shown.
enum SkinProfilePart {
  skinType,
  undertone,
  sensitivity,
  sun,
  textures,
  ingredients,
}

/// One part: a text, or a list of ingredient names (each per language).
class SkinProfileItem {
  const SkinProfileItem(this.part, {this.text, this.names = const []});

  final SkinProfilePart part;
  final Map<String, String>? text;
  final List<Map<String, String>> names;
}

Map<String, String> _t(String az, String ru, String en) =>
    withTranslations({'az': az, 'ru': ru, 'en': en});

final _skinTypeTexts = {
  'dry': _t(
    "Quru dəri. Dərin az yağ ifraz edir, ona görə tez dartılır və qabıq verə bilər. Nəmi saxlayan, qidalandırıcı baxım ona rahatlıq verir.",
    "Сухая кожа. Кожа вырабатывает мало себума, поэтому быстро стягивается и может шелушиться. Ей комфортен питательный уход, который удерживает влагу.",
    "Dry skin. Your skin makes little oil, so it feels tight quickly and can flake. Nourishing care that holds in moisture keeps it comfortable.",
  ),
  'oily': _t(
    "Yağlı dəri. Dərin bütün üzdə çox yağ ifraz edir, ona görə gün ərzində parlayır və məsamələr daha çox görünə bilər. Yüngül, balanslaşdıran baxım ona yaraşır.",
    "Жирная кожа. Кожа вырабатывает много себума по всему лицу, поэтому днём блестит, а поры могут быть заметнее. Ей подходит лёгкий, балансирующий уход.",
    "Oily skin. Your skin makes plenty of oil all over, so it gets shiny during the day and pores can look more visible. Light, balancing care suits it.",
  ),
  'combination': _t(
    "Qarışıq dəri. Alın, burun və çənədə (T-zona) yağ çox, yanaqlarda isə normal və ya azdır. Hər zonaya bir az fərqli yanaşmaq olar.",
    "Комбинированная кожа. На лбу, носу и подбородке (Т-зона) себума много, на щеках нормально или мало. К каждой зоне можно подходить немного по-разному.",
    "Combination skin. Your forehead, nose and chin (the T-zone) make more oil, while your cheeks are normal or dry. Each zone can get slightly different care.",
  ),
  'normal': _t(
    "Normal dəri. Yağ və nəm balansdadır: dərin nə dartılır, nə parlayır. Əsas məqsəd bu balansı qorumaqdır.",
    "Нормальная кожа. Себум и влага в балансе: кожа не стягивается и не блестит. Главное — сохранить этот баланс.",
    "Normal skin. Oil and moisture are in balance: your skin is neither tight nor shiny. The aim is to keep that balance.",
  ),
  'unsure': _t(
    "Dəri tipin hələ bəlli deyil. Üzünü yumşaq təmizləyici ilə yu və 1–2 saat heç nə sürtmə: dartılırsa quru, hər yeri parlayırsa yağlı, yalnız alın, burun və çənə parlayırsa qarışıq ola bilər.",
    "Тип кожи пока неясен. Умойся мягким средством и 1–2 часа ничего не наноси: если стягивает — кожа сухая, если блестит всё лицо — жирная, если только лоб, нос и подбородок — комбинированная.",
    "Your skin type is not clear yet. Wash with a gentle cleanser and apply nothing for 1–2 hours: tight means dry, shiny all over means oily, shiny only on the forehead, nose and chin means combination.",
  ),
};

final _undertoneTexts = {
  'cool': _t(
    "Soyuq alt ton. Dərində çəhrayı və mavimtıl çalar üstündür. Adətən gümüşü bəzək, soyuq çəhrayı, gavalı və mavi çalarlar yaraşır. Tonal krem seçəndə çəhrayı alt tonlu çalarlara bax.",
    "Холодный подтон. В коже преобладают розовые и голубоватые оттенки. Обычно идут серебро, холодный розовый, сливовый и синий. Тональный крем ищи с розовым подтоном.",
    "Cool undertone. Pink and bluish hues lead in your skin. Silver jewellery, cool pinks, plum and blue usually suit you. Look for foundation shades with a pink undertone.",
  ),
  'warm': _t(
    "İsti alt ton. Dərində sarı və qızılı çalar üstündür. Adətən qızılı bəzək, şaftalı, mərcan və terrakota çalarları yaraşır. Tonal krem seçəndə sarı və ya qızılı alt tonlu çalarlara bax.",
    "Тёплый подтон. В коже преобладают жёлтые и золотистые оттенки. Обычно идут золото, персиковый, коралловый и терракотовый. Тональный крем ищи с жёлтым или золотистым подтоном.",
    "Warm undertone. Yellow and golden hues lead in your skin. Gold jewellery, peach, coral and terracotta usually suit you. Look for foundation shades with a yellow or golden undertone.",
  ),
  'neutral': _t(
    "Neytral alt ton. Dərində soyuq və isti çalarlar balanslıdır, ona görə həm gümüşü, həm qızılı yaraşa bilər. Tonal krem seçəndə neytral alt tonlu çalarlara bax.",
    "Нейтральный подтон. Холодные и тёплые оттенки в коже уравновешены, поэтому может идти и серебро, и золото. Тональный крем ищи с нейтральным подтоном.",
    "Neutral undertone. Cool and warm hues are balanced in your skin, so both silver and gold can suit you. Look for foundation shades with a neutral undertone.",
  ),
  'unsure': _t(
    "Alt tonu yoxlamaq üçün gün işığında üzünün yanında ağ və krem rəngli parça tut: ağ daha çox yaraşırsa soyuq, krem daha çox yaraşırsa isti, ikisi də yaraşırsa neytral ola bilər.",
    "Чтобы понять подтон, при дневном свете приложи к лицу белую и кремовую ткань: если больше идёт белая — подтон холодный, кремовая — тёплый, обе — нейтральный.",
    "To check your undertone, hold white and cream fabric next to your face in daylight: if white suits you more it may be cool, cream means warm, both means neutral.",
  ),
};

final _sensitiveOften = _t(
  "Dərin tez reaksiya verir. Ətirsiz, qısa tərkibli məhsullar seç və hər yeni məhsulu əvvəlcə kiçik sahədə sına.",
  "Кожа быстро реагирует. Выбирай средства без отдушек с коротким составом и каждое новое сначала пробуй на небольшом участке.",
  "Your skin reacts quickly. Choose fragrance-free products with short ingredient lists and try each new one on a small patch first.",
);
final _sensitiveSometimes = _t(
  "Dərin bəzən reaksiya verir. Yeni məhsulları bir-bir əlavə et ki, hansının yaraşmadığını görəsən.",
  "Кожа иногда реагирует. Добавляй новые средства по одному, чтобы видеть, какое не подходит.",
  "Your skin sometimes reacts. Add new products one at a time so you can tell which one does not suit you.",
);
final _flushes = _t(
  "Üzün tez qızarır. Çox isti su və sərt skrablar əvəzinə ılıq su və yumşaq toxunuş seç.",
  "Лицо быстро краснеет. Вместо горячей воды и жёстких скрабов выбирай тёплую воду и мягкие движения.",
  "Your face flushes easily. Choose lukewarm water and a gentle touch instead of hot water and harsh scrubs.",
);

final _sunTexts = {
  'burns': _t(
    "Dərin günəşdə tez yanır. Hər gün geniş spektrli SPF 50 sürt və uzun müddət çöldə olanda 2 saatdan bir yenilə.",
    "Кожа быстро сгорает на солнце. Каждый день наноси SPF 50 широкого спектра и обновляй каждые 2 часа, если долго на улице.",
    "Your skin burns quickly in the sun. Use broad-spectrum SPF 50 every day and reapply every 2 hours when you are outside for long.",
  ),
  'burns_tans': _t(
    "Dərin əvvəl yanır, sonra qaralır. Hər gün geniş spektrli SPF 50 sürt və uzun müddət çöldə olanda 2 saatdan bir yenilə.",
    "Кожа сначала сгорает, потом загорает. Каждый день наноси SPF 50 широкого спектра и обновляй каждые 2 часа, если долго на улице.",
    "Your skin burns first, then tans. Use broad-spectrum SPF 50 every day and reapply every 2 hours when you are outside for long.",
  ),
  'tans': _t(
    "Dərin asan qaralır, amma günəş yenə də ona təsir edir. Hər gün geniş spektrli SPF 30 və ya daha yüksəyini sürt.",
    "Кожа легко загорает, но солнце всё равно на неё действует. Каждый день наноси SPF 30 широкого спектра или выше.",
    "Your skin tans easily, but the sun still affects it. Use broad-spectrum SPF 30 or higher every day.",
  ),
  'never_burns': _t(
    "Dərin demək olar ki, yanmır, amma günəş ləkə yarada bilər. Hər gün geniş spektrli SPF 30 və ya daha yüksəyini sürt.",
    "Кожа почти не сгорает, но солнце может оставлять пятна. Каждый день наноси SPF 30 широкого спектра или выше.",
    "Your skin hardly burns, but the sun can still leave marks. Use broad-spectrum SPF 30 or higher every day.",
  ),
};
final _marks = _t(
  "Ləkə qalmağa meyillisən, ona görə SPF xüsusilə vacibdir.",
  "Ты склонна к пятнам, поэтому SPF особенно важен.",
  "You tend to get marks, so SPF matters even more.",
);

final _textureTexts = {
  'dry': _t(
    "Kremli və ya süd kimi yumşaq təmizləyici, qalın krem və ya balzam.",
    "Мягкое кремовое очищение или молочко, плотный крем или бальзам.",
    "A creamy or milky gentle cleanser, a rich cream or balm.",
  ),
  'oily': _t(
    "Yumşaq köpüklənən təmizləyici, yüngül gel və ya fluid, məsamələri tıxamayan (qeyri-komedogen) məhsullar.",
    "Мягкое пенящееся очищение, лёгкий гель или флюид, некомедогенные средства.",
    "A gentle foaming cleanser, a light gel or fluid, non-comedogenic products.",
  ),
  'combination': _t(
    "Yumşaq gel təmizləyici, yüngül gel-krem; yanaqlar quruyanda onlara bir az daha qidalandırıcı krem.",
    "Мягкий очищающий гель, лёгкий гель-крем; если щёки сохнут — на них чуть более питательный крем.",
    "A gentle gel cleanser, a light gel-cream; a slightly richer cream on your cheeks when they feel dry.",
  ),
  'normal': _t(
    "Yumşaq təmizləyici və yüngül krem və ya losyon. Yayda daha yüngül, qışda daha qidalandırıcı seçə bilərsən.",
    "Мягкое очищение и лёгкий крем или лосьон. Летом можно легче, зимой — питательнее.",
    "A gentle cleanser and a light cream or lotion. Go lighter in summer and richer in winter.",
  ),
};

final _names = {
  'niacinamide': _t("Niasinamid", "Ниацинамид", "Niacinamide"),
  'ceramides': _t("Seramidlər", "Церамиды", "Ceramides"),
  'hyaluronic': _t(
    "Hialuron turşusu",
    "Гиалуроновая кислота",
    "Hyaluronic acid",
  ),
  'glycerin': _t("Qliserin", "Глицерин", "Glycerin"),
  'panthenol': _t("Pantenol", "Пантенол", "Panthenol"),
  'centella': _t("Sentella", "Центелла", "Centella"),
  'vitamin_c': _t("C vitamini", "Витамин C", "Vitamin C"),
  'peptides': _t("Peptidlər", "Пептиды", "Peptides"),
};

/// At most this many ingredient examples.
const skinProfileMaxIngredients = 4;

/// Skin that reacts: the same test as the routine rules' sensitive steps.
bool _reactive(QuizAnswers a) =>
    a.has('sensitivity', 'often') ||
    a.has('flushing', 'often') ||
    a.has('diagnosed_conditions', 'atopic_dermatitis') ||
    a.has('diagnosed_conditions', 'rosacea');

/// Ingredient ids for the answers: concerns first, then the skin type.
List<String> skinProfileIngredients(QuizAnswers a) {
  final reactive = _reactive(a);
  final ids = <String>[];
  void add(String id) {
    if (id == 'vitamin_c' && reactive) return;
    if (!ids.contains(id)) ids.add(id);
  }

  for (final concern in a.of('concerns')) {
    switch (concern) {
      case 'blackheads' || 'breakouts' || 'pores':
        add('niacinamide');
      case 'dark_spots':
        add('niacinamide');
        add('vitamin_c');
      case 'redness':
        add('panthenol');
        add('centella');
      case 'dryness':
        add('ceramides');
        add('hyaluronic');
      case 'fine_lines':
        add('peptides');
        add('vitamin_c');
    }
  }
  if (reactive) add('panthenol');
  for (final type in a.of('skin_type')) {
    switch (type) {
      case 'dry':
        add('ceramides');
        add('glycerin');
      case 'oily':
        add('niacinamide');
      case 'combination':
        add('niacinamide');
        add('hyaluronic');
      case 'normal':
        add('hyaluronic');
        add('glycerin');
    }
  }
  return ids.take(skinProfileMaxIngredients).toList();
}

/// The profile for [a]; empty when the skin questions were not answered.
List<SkinProfileItem> skinProfileOf(QuizAnswers a) {
  String? one(String questionId) {
    final ids = a.of(questionId);
    return ids.isEmpty ? null : ids.first;
  }

  final type = one('skin_type');
  final undertone = one('undertone');
  final sun = one('sun_reaction');

  final sensitivity = [
    if (a.has('sensitivity', 'often'))
      _sensitiveOften
    else if (a.has('sensitivity', 'sometimes'))
      _sensitiveSometimes,
    if (a.has('flushing', 'often') || a.has('flushing', 'sometimes')) _flushes,
  ];
  final sunTexts = [
    ?_sunTexts[sun],
    if (a.has('marks_tendency', 'yes') || a.has('marks_tendency', 'sometimes'))
      _marks,
  ];
  final ingredients = skinProfileIngredients(a);

  return [
    if (_skinTypeTexts[type] case final text?)
      SkinProfileItem(SkinProfilePart.skinType, text: text),
    if (_undertoneTexts[undertone] case final text?)
      SkinProfileItem(SkinProfilePart.undertone, text: text),
    if (sensitivity.isNotEmpty)
      SkinProfileItem(SkinProfilePart.sensitivity, text: _join(sensitivity)),
    if (sunTexts.isNotEmpty)
      SkinProfileItem(SkinProfilePart.sun, text: _join(sunTexts)),
    if (_textureTexts[type] case final text?)
      SkinProfileItem(SkinProfilePart.textures, text: text),
    if (ingredients.isNotEmpty)
      SkinProfileItem(
        SkinProfilePart.ingredients,
        names: [for (final id in ingredients) _names[id]!],
      ),
  ];
}

/// Texts joined with a space, per language they all have.
Map<String, String> _join(List<Map<String, String>> texts) => {
  for (final language in texts.first.keys)
    if (texts.every((t) => t.containsKey(language)))
      language: texts.map((t) => t[language]).join(' '),
};

/// Every text of the profile (for the translation extraction tool).
List<Map<String, String>> get skinProfileTexts => [
  ..._skinTypeTexts.values,
  ..._undertoneTexts.values,
  _sensitiveOften,
  _sensitiveSometimes,
  _flushes,
  ..._sunTexts.values,
  _marks,
  ..._textureTexts.values,
  ..._names.values,
];
