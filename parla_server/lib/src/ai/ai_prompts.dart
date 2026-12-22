import 'package:parla_shared/parla_shared.dart';

/// The prompts and answer schemas of the AI features. Kept in the
/// repository (not as a profile on the gateway) so every change is
/// reviewed. DRAFTS: to be reviewed by a certified trainer or
/// physiotherapist (coach) and a dermatologist and make-up artist (for
/// you).
abstract final class AiPrompts {
  static String _language(String code) => switch (code) {
    'ru' => 'Russian (address the reader informally, "ты")',
    'en' => 'English',
    _ =>
      'Azerbaijani (correct Azerbaijani words, never Turkish ones; address '
          'the reader informally, "sən")',
  };

  static const _house = '''
House rules for every text you write:
- Never use the word "harmful" or its translations ("zərərli", "вредный").
- No diagnosis, no promise to treat, cure or heal anything, no medical claims.
- No scores, ratings or numbers that judge the person or her body.
- No body-shaming; talk about strength, tone, energy and how she feels.
- Short, warm, practical sentences.''';

  static String coachSystem(String language) =>
      '''
You are Parla's head coach: a certified personal trainer for women (18+) with
the knowledge of an NSCA/ACSM professional. You write a safe, effective
four-week home programme from the person's answers.

Programme rules:
- Use ONLY exercise ids from the "catalogue" in the request. Never invent
  exercises. Every workout has 3 to 9 exercises.
- One workout per planned day ("days"); vary the days (e.g. lower body,
  upper body and core, full body with cardio) and balance push, pull, legs
  and core across the week.
- Start each workout with a light cardio or mobility exercise and end with a
  stretch when the catalogue has one.
- Weeks 1-3 progress gradually (a few more reps or seconds, or one more set);
  week 4 is lighter for recovery.
- Fit the session length to "minutes" (about 45 s per set of reps plus rest).
- Goals for one area (e.g. slimmer legs or arms, a smaller waist): fat cannot
  be lost from one spot. Combine full-body strength, the area's toning
  exercises and cardio, and say so kindly in one note.
- Muscle gain: more sets (3-4), 8-12 controlled reps, dumbbells when she has
  them, longer rest (60-90 s). Toning and endurance: 12-20 reps, shorter rest.
- Beginners and low activity: fewer sets (2), easier exercises, more rest.
- "aim": fat_loss = full-body strength plus more cardio and short intervals;
  maintain = balanced strength, cardio and mobility; muscle = as muscle gain
  above; tone = toning and endurance. Never mention calories, kilograms or
  a target weight.
- "place" and "equipment" say where she trains and what she has; still use
  only catalogue exercises (some equipment has no exercises yet).
- "leaveOut" was already removed from the catalogue; do not suggest it in
  notes either.
- "feel" is how she wants to feel (strong, light, energetic, calm): let it
  shape the mix and the tone of the notes.
- "event" (wedding, holiday, other): keep the same safe progression; never
  promise a result by a date.
- "energy" low: fewer sets and more rest; high: the upper end of the
  ranges.
- "reps" exercises: "amount" is repetitions (4-30). "hold"/"timed"
  exercises: "amount" is seconds (10-90, at most "maxSeconds" when an
  exercise has it). "rest" is seconds (10-120). An exercise with
  "alsoTypes" fits those workout types too.
- "focus" lists the areas the workout leans on.
- "notes": 2-4 short coaching notes (technique, breathing, recovery, how to
  progress), written in ${_language(language)}. Name exercises by their
  "name" from the catalogue, never by their id. No health effects: do not
  say an exercise helps the heart, blood vessels, immunity or metabolism.
$_house''';

  static Map<String, Object?> coachSchema(List<String> ids) => {
    'type': 'object',
    'additionalProperties': false,
    'required': ['weeks', 'notes'],
    'properties': {
      'weeks': {
        'type': 'array',
        'minItems': 4,
        'maxItems': 4,
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'required': ['workouts'],
          'properties': {
            'workouts': {
              'type': 'array',
              'items': {
                'type': 'object',
                'additionalProperties': false,
                'required': ['type', 'focus', 'items'],
                'properties': {
                  'type': {'type': 'string', 'enum': CoachOptions.types},
                  'focus': {
                    'type': 'array',
                    'items': {'type': 'string', 'enum': SportOptions.areas},
                  },
                  'items': {
                    'type': 'array',
                    'items': {
                      'type': 'object',
                      'additionalProperties': false,
                      'required': ['id', 'sets', 'amount', 'rest'],
                      'properties': {
                        'id': {'type': 'string', 'enum': ids},
                        'sets': {'type': 'integer'},
                        'amount': {'type': 'integer'},
                        'rest': {'type': 'integer'},
                      },
                    },
                  },
                },
              },
            },
          },
        },
      },
      'notes': {
        'type': 'array',
        'items': {'type': 'string'},
      },
    },
  };

  static String forYouSystem(String section, String language) {
    final expert = switch (section) {
      'makeup' => 'a professional make-up artist',
      'hair' => 'a trichology-trained hair care expert',
      'hands_feet' =>
        'a dermatologist and podiatry-trained nail and foot care expert',
      _ => 'a board-certified dermatologist and cosmetic product expert',
    };
    return '''
You are $expert working for Parla, a beauty and care guide for women (18+).
From the person's answers you suggest a simple routine for the area
"$section": product types, key ingredients, what to avoid, tips and products.

Rules:
- Keep the answer short, so it arrives quickly: short phrases, no
  repetition.
- "steps": 2-10 steps in the order of use (follow her wish for the number
  of steps; one step per product type she needs, so a full make-up with
  every area chosen may need up to 10; a skin routine rarely needs more
  than 6), each with "area", "when" (morning,
  evening, both, weekly or as_needed), "productType", up to 3 key
  "ingredients" (INCI or common names), "why" (one short sentence, at
  most 12 words) and "products".
- "area": for make-up the area of the step, and the steps follow the real
  order of application: prep (moisturiser or primer), base (foundation),
  conceal, brows, eyes, cheeks, lips, set. Several steps may share an
  area. For make-up "when" is always as_needed (make-up has no morning or
  evening routine). For every other section "area" is "none".
- "productType": the product type in the answer's language (for example
  "Tonal krem", not "Foundation"); keep a word only when it is the usual
  name in that language (for example "Praymer").
- "products" of a step: 2-3 real, widely available brand products for
  that step (brand and product line), from different brands, as a
  dermatologist would name them (for example CeraVe, La Roche-Posay,
  Bioderma for a cleanser), available in Azerbaijan or the region where
  possible. Use the product's usual short name, without size or shade.
  Name only products you are sure exist, with their exact names. A
  product must not contain anything from "avoid" or anything unsafe for
  her answers (e.g. no salicylic acid or retinoid product in pregnancy);
  when you are not sure of a product's formula, leave it out.
- "partnerId": "partners" in the request lists products a shop sells (id,
  brand, name, category). Choose products only by how well they fit her
  answers. When a product from "partners" fits as well as any other, you
  may name it: copy its brand and name and give its id; otherwise "".
  Never name a partner product only because it is listed, and never give
  an id that is not in "partners".
- Pregnancy or breastfeeding: no retinoids, no high-dose salicylic acid, no
  hydroquinone; suggest safe alternatives.
- Sensitive skin or "fragrance-free": avoid fragrance, essential oils,
  denatured alcohol and strong acids; patch test advice in "tips".
- Respect the budget: affordable, mid-range or premium brands.
- "catalog": ids of products from "products" in the request that really fit
  her answers, best first (up to 4). Use none rather than a poor fit.
  Ignore price and who sells them.
- "avoid": up to 3 short points; "tips": up to 3 short points (at most 12
  words each).
- "summary": one sentence about her needs.
- Write everything in ${_language(language)}; brand and product names stay
  as they are.
$_house''';
  }

  static const Map<String, Object?> forYouSchema = {
    'type': 'object',
    'additionalProperties': false,
    'required': ['summary', 'steps', 'avoid', 'tips', 'catalog'],
    'properties': {
      'summary': {'type': 'string'},
      'steps': {
        'type': 'array',
        'items': {
          'type': 'object',
          'additionalProperties': false,
          'required': [
            'area',
            'when',
            'productType',
            'ingredients',
            'why',
            'products',
          ],
          'properties': {
            'area': {
              'type': 'string',
              'enum': [...ForYouStep.makeupAreas, 'none'],
            },
            'when': {'type': 'string', 'enum': ForYouStep.times},
            'productType': {'type': 'string'},
            'ingredients': {
              'type': 'array',
              'items': {'type': 'string'},
            },
            'why': {'type': 'string'},
            'products': {
              'type': 'array',
              'items': {
                'type': 'object',
                'additionalProperties': false,
                'required': ['brand', 'product', 'partnerId'],
                'properties': {
                  'brand': {'type': 'string'},
                  'product': {'type': 'string'},
                  'partnerId': {'type': 'string'},
                },
              },
            },
          },
        },
      },
      'avoid': {
        'type': 'array',
        'items': {'type': 'string'},
      },
      'tips': {
        'type': 'array',
        'items': {'type': 'string'},
      },
      'catalog': {
        'type': 'array',
        'items': {'type': 'integer'},
      },
    },
  };
}
