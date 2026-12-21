# Quiz skin-type photos

Photos for the skin-type cards of the quiz's first question (`skin_type`).
Until a photo is added, its card keeps the colour blob.

## How to add one

1. Make the photo with an image generator whose licence allows commercial
   use in an app. AI image, no real person.
2. Export at least 1536×1024 and send it to the developer. They save it
   as `parla_flutter/assets/images/quiz/skin_<id>.webp` (about 1000 px
   wide, under 120 KB, no metadata) and add `<id>` to `_photos` in
   `_SkinTypeGrid` (`parla_flutter/lib/screens/quiz_screen.dart`).
3. The photo is decorative: the card's label already says the same, so
   screen readers skip it. The alt texts below are for the content sheet.

Show every skin type kindly. No option should look like "bad skin", and
no option should be called harmful.

## Shared style (put in front of every prompt)

```text
Photorealistic beauty close-up of the same beautiful young European woman, about 25, light natural makeup-free skin, soft brown hair pulled back, calm natural expression. Warm cream background (#FFF6E8), soft diffused daylight from the left, warm espresso and cream palette, gentle shadows. Realistic skin texture with visible fine pores, no heavy retouching, no blemishes exaggerated. Framed from forehead to chin, face centred, slight three-quarter angle. No text, no logos, no jewellery, no watermark. Editorial skincare style, calm and kind mood. Aspect ratio 3:2.
```

## Per option

| id | Option (az) | Prompt | Alt text az / ru / en |
|---|---|---|---|
| `dry` | Dartılır, bəzən qabıq verir | Her skin looks matte and slightly tight, with a few very fine dry flakes near the sides of the nose and on the cheeks, no shine anywhere. She lightly touches her cheek with her fingertips. Soft cream knit sweater at the bottom edge. | Matlı, bir az dartılmış görünən dəri / Матовая, слегка стянутая кожа / Matte skin that looks slightly tight |
| `oily` | Bütün üz parlayır | Her whole face has an even, natural glossy sheen: forehead, nose, cheeks and chin catch the daylight with soft highlights. Pores slightly more visible on the nose and cheeks. The shine looks natural and healthy, not greasy or unflattering. | Bütün üzdə yumşaq parıltı / Мягкий блеск по всему лицу / A soft sheen across the whole face |
| `combination` | Alın, burun, çənə parlayır, yanaqlar normal və ya quru | Clear contrast between zones: soft shine only on the forehead, nose and chin (T-zone), while the cheeks look matte and smooth, slightly dry. The light makes the T-zone highlight easy to see. | Alın, burun və çənədə parıltı, yanaqlar mat / Блеск на лбу, носу и подбородке, щёки матовые / Shine on forehead, nose and chin, matte cheeks |
| `normal` | Rahatdır, nə dartılır, nə parlayır | Balanced, comfortable-looking skin: even soft satin finish, no shine and no dryness, smooth texture. Relaxed gentle smile. | Bərabər, rahat görünən dəri / Ровная, спокойная кожа / Even, comfortable-looking skin |
| `unsure` | Bilmirəm | She looks into a small round mirror with a curious, thoughtful expression, one hand near her chin. Neutral soft skin finish. | Güzgüyə baxan, düşüncəli qadın / Задумчивая женщина смотрит в зеркало / A thoughtful woman looking into a mirror |
