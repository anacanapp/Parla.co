# New exercises for the AI coach (proposal, 2026-12-13)

All 75 exercises in the catalogue already have a video; nothing is missing
for them. The AI coach can only use catalogue exercises, so goals such as
"firmer glutes", "toned arms" or a stronger core get better plans with the
moves below. They are **proposals**: a trainer or physiotherapist checks
each one (form, level, cautions) before it is added to `sport_rules.dart`
and its video is published (see "Exercise videos" in ARCHITECTURE.md).

Spot reduction is not possible: these moves strengthen and tone an area;
the app never promises to slim one body part.

## Video rules (for every prompt)

Add this style block to each prompt:

> Vertical 3:4 video, 720p, 24–30 fps, 8–12 seconds, seamless loop of 2–3
> clean repetitions. One adult woman in plain dark-espresso sportswear,
> **face not shown** (framed from the chin down or turned away), no logos,
> no jewellery. Warm cream studio background (#FFF6E8), soft daylight, no
> text, no music, no other people. Side or three-quarter view that shows
> the joints clearly. Slow, controlled tempo; neutral spine; realistic body,
> no exaggerated proportions.

The licence of the generated or filmed video must allow use in the app,
and the alt text is written in az, ru and en.

## Moves

| id | az name | Level | Equipment | Area | Prompt (add the style block) |
| --- | --- | --- | --- | --- | --- |
| `hip_thrust` | Kalça itələmə (divana söykənərək) | intermediate | sofa or bench | glutes | Woman sits on the floor, upper back resting on the edge of a low sofa, feet flat hip-width apart, knees bent. She drives through the heels and lifts the hips until the body forms a straight line from shoulders to knees, squeezes the glutes for one second, then lowers slowly. Chin stays tucked. |
| `goblet_squat` | Hantelli qədəh squat | intermediate | one dumbbell | legs, glutes | Woman holds one light dumbbell vertically at chest height with both hands, feet slightly wider than hips, toes turned out a little. She sits back and down into a squat, knees following the toes, chest up, then stands up. Heels stay on the floor. |
| `split_squat` | Bolqar split squat (stulla) | advanced | chair | legs, glutes | Woman stands a big step in front of a sturdy chair, the top of her back foot resting on the seat. She lowers straight down until the front thigh is about parallel to the floor, front knee over the ankle, torso upright, then pushes back up. Show one side. |
| `curtsy_lunge` | Reverans lunge | intermediate | none | legs, glutes | Woman steps one leg diagonally behind the other, like a curtsy, and bends both knees, keeping the hips facing forward and the front knee over the ankle, then returns to standing. Alternate sides. |
| `inner_thigh_lift` | Yan yatıb daxili bud qaldırma | beginner | mat | inner thighs | Woman lies on her side on a mat, head resting on her lower arm, top leg bent with the foot on the floor in front of the lower knee. She lifts the straight lower leg a few centimetres, pauses, lowers slowly. |
| `fire_hydrant` | Yan tərəfə diz qaldırma (dördayaq) | beginner | mat | glutes, hips | Woman on hands and knees on a mat, wrists under shoulders, knees under hips. She lifts one bent knee out to the side to hip height without tilting the pelvis, then lowers. Back stays flat. |
| `lateral_raise` | Yana qol qaldırma | beginner | light dumbbells | shoulders, arms | Woman stands holding light dumbbells at her sides, a soft bend in the elbows. She raises both arms out to the side to shoulder height, palms down, shoulders relaxed away from the ears, then lowers slowly. |
| `triceps_kickback` | Triseps geri itələmə | beginner | light dumbbells | arms (back of the arm) | Woman hinges forward from the hips with a flat back, upper arms close to the body and parallel to the floor, elbows bent 90°. She straightens the elbows to push the dumbbells back, pauses, bends again. Upper arms do not move. |
| `overhead_triceps` | Baş üstündən triseps açma | intermediate | one dumbbell | arms (back of the arm) | Woman stands or sits tall holding one dumbbell with both hands above the head. She bends the elbows to lower the dumbbell behind the head, elbows pointing forward and close, then straightens the arms. Ribs stay down. |
| `reverse_fly` | Arxa çiyin açma (əyilərək) | beginner | light dumbbells | upper back, posture | Woman hinges forward from the hips with a flat back, arms hanging under the shoulders with light dumbbells, soft elbows. She opens the arms out to the sides to shoulder height, squeezing the shoulder blades together, then lowers. |
| `floor_press` | Yerdə sinə presi | beginner | light dumbbells, mat | chest, arms | Woman lies on her back on a mat, knees bent, upper arms on the floor at 45° from the body with dumbbells above the elbows. She presses the dumbbells up over the chest until the arms are straight, then lowers until the upper arms touch the floor. |
| `russian_twist` | Rus burulması (ayaqlar yerdə) | intermediate | mat | waist, core | Woman sits on a mat, knees bent, heels on the floor, leaning back slightly with a long spine, hands together in front of the chest. She turns the ribcage to one side and then the other; the hips stay still. Feet stay on the floor (easier version). |
| `leg_raise` | Uzanaraq ayaq endirmə | intermediate | mat | lower belly, core | Woman lies on her back on a mat, hands under the lower back or by the sides, legs straight up. She lowers both legs slowly only as far as the lower back stays pressed to the floor, then raises them back. |
| `heel_touch` | Topuğa toxunma | beginner | mat | waist, core | Woman lies on her back, knees bent, feet flat, head and shoulders lifted slightly off the mat. She reaches the right hand to the right heel, then the left hand to the left heel, bending sideways at the waist. Neck relaxed. |
| `standing_crunch` | Ayaq üstə çəp dartma | beginner | none | waist, core | Woman stands with hands lightly behind the head, elbows wide. She lifts one knee up and to the side while bringing the same-side elbow down toward it, then returns. Alternate sides. Good when floor work is hard. |

## Cautions to check (trainer)

- `hip_thrust`, `split_squat`: knee or lower-back pain → leave out
  (`avoid: knee` / `back`); the sofa must not slide.
- `russian_twist`, `leg_raise`: avoid with lower-back pain, pregnancy and
  the months after birth (diastasis); `heel_touch` and `standing_crunch`
  are the gentler options.
- `overhead_triceps`, `lateral_raise`: shoulder pain → leave out.
- `split_squat`: advanced only; balance near a wall.

## Added: stomach vacuum (owner, 2026-12-17)

`stomach_vacuum` (az "Vakuum") is in the catalogue: pilates, also used on
fitness core days, held at most 20 s, left out during pregnancy only. Its
texts and caution are in `exercise_sheet_texts.dart`. It needs a video,
uploaded for this id in the admin panel. Prompt (add the style block):

> Woman stands side-on to the camera, feet hip-width apart, knees soft,
> hands resting on her thighs, torso hinged slightly forward with a long,
> neutral spine. Camera at belly height. She breathes in through the nose,
> breathes out fully through the mouth, then gently draws the belly button
> in and up toward the spine so the stomach visibly hollows under the ribs.
> She holds still for about 3 seconds, shoulders relaxed, back not
> rounding, then releases and takes a calm breath. A fitted, plain
> dark-espresso sports top so the belly movement is visible; no strain in
> the neck.

Alt text: az "Qadın yan tərəfdən: nəfəsini verib qarnını içəri çəkir və
saxlayır"; ru "Женщина сбоку: выдыхает, втягивает живот и удерживает"; en
"Woman side-on: breathes out, draws the belly in and holds".

Cautions to check (physiotherapist): not during pregnancy; after birth only
with approval (diastasis); not with high blood pressure, a heart condition
or a hernia; at least 2 hours after eating; stop with dizziness or pain.
