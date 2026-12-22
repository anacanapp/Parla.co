// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'Parla';

  @override
  String get languageTitle => 'Tilni tanla';

  @override
  String get languageName_az => 'Azərbaycanca';

  @override
  String get languageName_ru => 'Русский';

  @override
  String get languageName_en => 'English';

  @override
  String get continueButton => 'Davom etish';

  @override
  String get welcomeTitle => 'Shaxsiy parvarish qoʻllanmang';

  @override
  String get welcomeBody1 =>
      'Tering, soching va tanang uchun mutaxassislar tekshirgan parvarish tartiblari.';

  @override
  String get welcomeBody2 =>
      'Mahsulotni skanerla va har bir tarkibiy qism nima qilishini rasmiy manbalar asosida koʻr.';

  @override
  String get welcomeBody3 => 'Uyqu, suv va harakat: kichik odatlar bir joyda.';

  @override
  String get welcomeStart => 'Boshlash';

  @override
  String get welcomeBrowse => 'Hisobsiz koʻrish';

  @override
  String get welcomeSignIn => 'Hisobim bor';

  @override
  String get ageTitle => 'Qaysi yilda tugʻilgansan?';

  @override
  String get ageWhy =>
      'Parla 18 yosh va undan kattalar uchun. Biz faqat yilni saqlaymiz, toʻliq sanani emas.';

  @override
  String get ageYearLabel => 'Tugʻilgan yil';

  @override
  String get ageInvalid => '1900-yil bilan joriy yil orasidagi yilni kirit.';

  @override
  String get ageBirthdayQuestion => 'Bu yil tugʻilgan kuning oʻtdimi?';

  @override
  String get yes => 'Ha';

  @override
  String get no => 'Yoʻq';

  @override
  String get underageTitle => 'Parla kattalar uchun';

  @override
  String get underageBody =>
      'Parla faqat 18 yosh va undan katta shaxslar uchun mavjud. Sen kiritgan hech qanday maʼlumot saqlanmagan.';

  @override
  String get close => 'Yopish';

  @override
  String get signInTitle => 'Kirish';

  @override
  String get signInBody => 'Pochtang va parolingni kiritib kir.';

  @override
  String get signInFailed => 'Kirish amalga oshmadi. Qayta urinib koʻr.';

  @override
  String get signInLegalNote =>
      'Hisob yaratish orqali Foydalanish shartlarini qabul qilgan boʻlasan. Maʼlumotlaring qanday qayta ishlanishi Maxfiylik siyosatida tavsiflangan.';

  @override
  String get authRegisterTitle => 'Hisob yaratish';

  @override
  String get authRegisterBody =>
      'Pochtangni yoz. Tasdiqlash uchun kod yuboramiz, keyin parol tanlaysan.';

  @override
  String get authResetTitle => 'Parolni tiklash';

  @override
  String get authResetBody =>
      'Hisobing pochtasini yoz. Kod yuboramiz, keyin yangi parol tanlaysan.';

  @override
  String get authEmail => 'E-pochta';

  @override
  String get authPassword => 'Parol';

  @override
  String get authNewPassword => 'Yangi parol';

  @override
  String get authPasswordRepeat => 'Parolni qayta yoz';

  @override
  String get authPasswordRule => 'Kamida 8 ta belgi';

  @override
  String get authShowPassword => 'Parolni ko‘rsatish';

  @override
  String get authHidePassword => 'Parolni yashirish';

  @override
  String get authSignIn => 'Kirish';

  @override
  String get authForgot => 'Parolni unutdingmi?';

  @override
  String get authToRegister => 'Yangimisan? Hisob yarat';

  @override
  String get authToLogin => 'Hisobing bormi? Kir';

  @override
  String get authOldUser =>
      'Avval kod bilan kirarmiding? Parol o‘rnatish uchun bir marta “Parolni unutdingmi?” tugmasini bos.';

  @override
  String get authSendCode => 'Kodni yuborish';

  @override
  String get authCode => '6 xonali kod';

  @override
  String authCodeSent(String email) {
    return '$email manziliga kod yubordik. U 15 daqiqa amal qiladi.';
  }

  @override
  String get authCodeMissing =>
      'Kod kelmadimi? Spam jildini tekshir. Bu pochtada hisob allaqachon bo‘lsa, kir yoki parolni tikla.';

  @override
  String get authCheckCode => 'Davom etish';

  @override
  String get authChangeEmail => 'Pochtani o‘zgartirish';

  @override
  String get authCreateAccount => 'Hisobni yaratish';

  @override
  String get authSavePassword => 'Parolni saqlash';

  @override
  String get authPasswordSaved => 'Parol saqlandi. Endi u bilan kir.';

  @override
  String get countryTitle => 'Qayerda yashaysan?';

  @override
  String get countryWhy =>
      'Maʼlumotlaring mamlakating mintaqasida saqlanadi. Parla avval Ozarbayjonda ishga tushadi.';

  @override
  String get countryComingSoon => 'Tez orada';

  @override
  String get countryName_AZ => 'Ozarbayjon';

  @override
  String get countryName_TR => 'Turkiya';

  @override
  String get countryName_KZ => 'Qozogʻiston';

  @override
  String get countryName_UZ => 'Oʻzbekiston';

  @override
  String get consentTitle => 'Tanlovlaring';

  @override
  String get consentIntro =>
      'Har bir rozilik alohida va sukut boʻyicha oʻchirilgan. Ilova ularsiz ham ishlaydi. Ularni istalgan vaqtda Sozlamalar → Maxfiylik boʻlimida oʻzgartirishing mumkin.';

  @override
  String get consentHealthTitle => 'Sogʻliqqa oid javoblar';

  @override
  String get consentHealthHint =>
      'Faqat teri holatlari, allergiya, homiladorlik va dori-darmonlar haqidagi ixtiyoriy savollar uchun kerak.';

  @override
  String get consentAnalyticsTitle => 'Foydalanish statistikasi';

  @override
  String get consentMarketingTitle =>
      'Elektron pochta orqali yangiliklar va maslahatlar';

  @override
  String consentVersion(String version) {
    return 'Matn versiyasi: $version';
  }

  @override
  String get guestTitle => 'Mahsulot qidirish';

  @override
  String get guestPlaceholder =>
      'Mahsulot qidirish va skanerlash keyingi versiyada qoʻshiladi.';

  @override
  String get errorGeneric => 'Xatolik yuz berdi. Qayta urinib koʻr.';

  @override
  String get error_age_minor =>
      'Parla faqat 18 yosh va undan katta shaxslar uchun mavjud.';

  @override
  String get error_age_needs_confirmation =>
      'Tugʻilgan kun haqidagi savolga javob ber.';

  @override
  String get error_age_invalid => 'Toʻgʻri tugʻilgan yilni kirit.';

  @override
  String get error_country_closed =>
      'Parla bu mamlakatda hali ishga tushmagan.';

  @override
  String get error_language_unsupported =>
      'Bu til hozircha qoʻllab-quvvatlanmaydi.';

  @override
  String get error_profile_exists => 'Profiling allaqachon mavjud.';

  @override
  String get error_consent_outdated_version =>
      'Rozilik matni oʻzgardi. Iltimos, qaytadan koʻrib chiq.';

  @override
  String get homeGreetingMorning => 'Xayrli tong!';

  @override
  String get homeGreetingAfternoon => 'Xayrli kun!';

  @override
  String get homeGreetingEvening => 'Xayrli kech!';

  @override
  String get homeTagline => 'Har kuni oʻzingga biroz yaqinroq.';

  @override
  String get homeProfileButton => 'Profil va maxfiylik';

  @override
  String get routineSwitchLabel => 'Tartibni tanlash';

  @override
  String get routineMorning => 'Ertalab';

  @override
  String get routineEvening => 'Kechqurun';

  @override
  String get routineMorningTitle => 'Ertalabki tartib';

  @override
  String get routineEveningTitle => 'Kechki tartib';

  @override
  String get stepStatusDone => 'Bajarildi';

  @override
  String stepMarkDone(String step) {
    return '$step: bajarildi deb belgilash';
  }

  @override
  String stepMarkUndone(String step) {
    return '$step: bajarildi, bekor qilish';
  }

  @override
  String routineDoneHeader(String routine) {
    return '$routine tayyor';
  }

  @override
  String get routineDoneTitle => 'Bugun ham porlading.';

  @override
  String get routineDoneBody =>
      'Barcha qadamlar bajarildi. Keyingi tartibda koʻrishamiz.';

  @override
  String get routineRestart => 'Qaytadan boshlash';

  @override
  String get habitsTitle => 'Bugungi odatlar';

  @override
  String get habitWater => 'Suv';

  @override
  String habitWaterCount(int count, int goal) {
    return '$count / $goal stakan';
  }

  @override
  String get habitWaterAdd => 'Bir stakan qoʻshish';

  @override
  String get habitWaterRemove => 'Bir stakan ayirish';

  @override
  String get habitSleep => 'Uyqu';

  @override
  String get habitMove => 'Harakat';

  @override
  String get habitNoEntry => 'Hali yozuv yoʻq';

  @override
  String get habitLog => 'Belgilash';

  @override
  String get navMenuLabel => 'Asosiy menyu';

  @override
  String get navToday => 'Bugun';

  @override
  String get comingSoon => 'Bu boʻlim keyingi versiyada qoʻshiladi.';

  @override
  String get routineMorningEyebrow => 'ERTALABKI TARTIB';

  @override
  String get routineEveningEyebrow => 'KECHKI TARTIB';

  @override
  String get routineStatusStart => 'Boshlaymiz';

  @override
  String routineStatusLeft(int left) {
    return '$left qadam qoldi';
  }

  @override
  String get routineStatusDone => 'Hammasi tayyor';

  @override
  String routineMinutesLeft(int minutes) {
    return 'Taxminan $minutes daqiqa';
  }

  @override
  String routineProgressLabel(String routine, int done, int total) {
    return '$routine: $done / $total qadam bajarildi';
  }

  @override
  String get quizIntroTitle => 'Kel, tanishaylik.';

  @override
  String get quizIntroBody =>
      'Tering, soching va kundalik ritming haqida bir nechta savol. Taxminan 3 daqiqa vaqt oladi.';

  @override
  String get quizStart => 'Boshlaymiz';

  @override
  String get quizLater => 'Keyinroq';

  @override
  String quizProgress(int current, int total) {
    return 'Savol $current / $total';
  }

  @override
  String get quizMultipleHint => 'Bir nechtasini tanlashing mumkin';

  @override
  String quizMaxHint(int count) {
    return 'Koʻpi bilan $count tasini tanla';
  }

  @override
  String get quizNext => 'Keyingi';

  @override
  String get quizBack => 'Orqaga';

  @override
  String get quizDecline => 'Javob bermoqchi emasman';

  @override
  String get quizFinish => 'Yakunlash';

  @override
  String get healthGateTitle => 'Bir nechta nozik savol';

  @override
  String get healthGateBody =>
      'Keyingi savollar teri tashxislari, allergiya, homiladorlik va dori-darmonlar haqida. Ular tartibni xavfsiz qilishga yordam beradi. Javoblaring shifrlanadi va faqat roziliging bilan saqlanadi.';

  @override
  String get healthGateAgree => 'Roziman, davom etish';

  @override
  String get healthGateSkip => 'Bu boʻlimni oʻtkazib yuborish';

  @override
  String get healthGateSkipNote =>
      'Oʻtkazib yuborsang, tartib ehtiyotkorroq tuziladi.';

  @override
  String get redFlagTitle => 'Buni shifokorga koʻrsat';

  @override
  String get redFlagBody =>
      'Sen belgilagan alomat shifokor koʻrigini talab qilishi mumkin. Parla tashxis qoʻymaydi va shifokor oʻrnini bosmaydi. Dermatologga murojaat qilishingni tavsiya qilamiz.';

  @override
  String get redFlagOk => 'Tushundim';

  @override
  String get redFlagSwelling =>
      'Nafas olish qiyinlashsa yoki shish tez kattalashsa, darhol tez yordam chaqir.';

  @override
  String get resultTitle => 'Tartibing tayyor';

  @override
  String get resultSkin => 'Teri';

  @override
  String get resultHair => 'Soch';

  @override
  String get resultGoals => 'Muammolar';

  @override
  String get resultSeeRoutine => 'Tartibimni koʻrsatish';

  @override
  String get recheckTitle => 'Javobing hali ham shundaymi?';

  @override
  String recheckSkinBody(String answer, int months) {
    return 'Testda homiladorlik haqidagi javobing: «$answer». Buni $months oy oldin belgilagan eding; tartibing shunga qarab tuziladi.';
  }

  @override
  String recheckSportBody(String answer, int months) {
    return 'Sport soʻrovnomasidagi javobing: «$answer». Buni $months oy oldin belgilagan eding; reja shuning uchun yengil.';
  }

  @override
  String get recheckYes => 'Ha, shunday';

  @override
  String get recheckChange => 'Oʻzgardi';

  @override
  String get recheckRemove => 'Javobni oʻchirish';

  @override
  String get recheckChooseTitle => 'Hozir qanday?';

  @override
  String get recheckSaved => 'Saqlandi.';

  @override
  String get recheckPrivacy =>
      'Javob shifrlangan holda saqlanadi va faqat tartibing va rejang uchun ishlatiladi. Javobni oʻchirsang, tartib ehtiyotkor boʻlib qoladi.';

  @override
  String get homeFocusTitle => 'Kunning fokusi';

  @override
  String get homeFocusSub => 'Tartibing asosida';

  @override
  String get homeFocusDone =>
      'Bugungi tartib bajarildi. Oʻzingga biroz vaqt ajrat.';

  @override
  String get homeFocusOpen => 'Tartibni ochish';

  @override
  String homeFocusSteps(int done, int total) {
    return '$done / $total qadam';
  }

  @override
  String get homePulse => 'Qisqacha';

  @override
  String get homeLater => 'Davomi';

  @override
  String get homeQuizTitle => 'Tartibingni moslashtiraylik';

  @override
  String get homeQuizBody => '3 daqiqalik test — va tartib senga moslashadi.';

  @override
  String get homeQuizStart => 'Testni boshlash';

  @override
  String get homeQuizNewTitle => 'Testga 4 ta yangi savol qoʻshildi';

  @override
  String get homeQuizNewBody =>
      'Qizarish, dogʻ qolishga moyillik va quyoshga reaksiya haqida. 1 daqiqa oladi va parvarishingni aniqlashtiradi.';

  @override
  String get homeQuizNewStart => 'Javob berish';

  @override
  String get homeQuizNewLater => 'Keyinroq';

  @override
  String get error_consent_health_required =>
      'Bu javoblar uchun sogʻliq roziligi kerak.';

  @override
  String get privacyTitle => 'Maxfiylik markazi';

  @override
  String get privacyIntro =>
      'Sening maʼlumoting — sening tanloving. Har bir huquqing bir teginish masofasida.';

  @override
  String get profileAccountTitle => 'Hisobing';

  @override
  String get profileAccountNote => 'Ism soʻramaymiz · faqat e-pochta';

  @override
  String get profileEmailLabel => 'E-pochta';

  @override
  String get profileAgeLabel => 'Yosh';

  @override
  String get profileCountryLabel => 'Mamlakat';

  @override
  String get profileLanguageLabel => 'Til';

  @override
  String get privacyConsentsTitle => 'Roziliklar';

  @override
  String get privacyHealthWithdrawTitle =>
      'Sogʻliq roziligini qaytarib olasanmi?';

  @override
  String get privacyHealthWithdrawBody =>
      'Sogʻliq javoblaring va oʻz tartiblaringning serverdagi nusxasi darhol oʻchiriladi, tartib ehtiyotkorroq tuziladi. Oʻz tartiblaring shu telefonda qoladi. Rozilikni keyinroq yana berishing mumkin.';

  @override
  String get privacyWithdraw => 'Qaytarib olish va oʻchirish';

  @override
  String get privacyCancel => 'Bekor qilish';

  @override
  String get privacyExportTitle => 'Maʼlumotlarimni yuklab olish';

  @override
  String get privacyExportBody =>
      'Parla sen haqingda saqlaydigan hamma narsa, shuningdek, shu telefondagi odat yozuvlari, oʻz tartiblaring va kundaliging — bitta faylda. Fayl hozir yaratiladi va serverlarimizda saqlanmaydi.';

  @override
  String get privacyExportButton => 'Fayl yaratish';

  @override
  String get privacyLegalTitle => 'Huquqiy hujjatlar';

  @override
  String get privacySignOut => 'Chiqish';

  @override
  String get privacyDeleteTitle => 'Hisobni oʻchirish';

  @override
  String get deleteTitle => 'Hisobing oʻchirilsinmi?';

  @override
  String get deleteWhatGoes =>
      'Darhol oʻchiriladi: profiling, test va sogʻliq javoblaring, serverda saqlangan oʻz tartiblaring, xarid roʻyxating, sport va likopcha yozuvlaring (shifr kaliti bilan birga), yordam xizmati bilan yozishmalaring va kirish hisobing. Shu telefondagi odat yozuvlari, kundalik va saqlangan retseptlar ham oʻchiriladi.';

  @override
  String get deleteWhatStays =>
      'Elektron pochtang va hisobingga bogʻlanmagan holda qoladi: rozilik tarixi (3 yil) va xavfsizlik yozuvlari (1 yil) dalil sifatida, buyurtmalaring (agar boʻlsa) esa buxgalteriya hisobi uchun.';

  @override
  String get deleteExportFirst => 'Avval maʼlumotlarimni yuklab olish';

  @override
  String deleteConfirmLabel(String word) {
    return 'Tasdiqlash uchun $word deb yoz';
  }

  @override
  String get deleteConfirmWord => 'OʻCHIRISH';

  @override
  String get deleteButton => 'Hisobimni oʻchirish';

  @override
  String get deletedTitle => 'Hisobing oʻchirildi';

  @override
  String get deletedBody =>
      'Biz bilan boʻlganing uchun rahmat. Istalgan vaqtda qaytishing mumkin.';

  @override
  String get legalTitle => 'Huquqiy hujjatlar';

  @override
  String get legalMedicalTitle => 'Tibbiy maslahat emas';

  @override
  String get legalMedicalBody =>
      'Parla — parvarish qoʻllanmasi. U tashxis qoʻymaydi, davolamaydi va shifokor oʻrnini bosmaydi. Teri kasalliklari yoki bezovta qiluvchi alomatlar boʻyicha dermatologga murojaat qil.';

  @override
  String get legalPolicyTitle => 'Maxfiylik siyosati va foydalanish shartlari';

  @override
  String get legalPolicyBody =>
      'Bu hujjatlar yurist bilan tayyorlanmoqda va ishga tushirishdan oldin shu yerda paydo boʻladi.';

  @override
  String get legalPrivacyPolicy => 'Maxfiylik siyosati';

  @override
  String get legalTerms => 'Foydalanish shartlari';

  @override
  String get legalConsentsTitle => 'Rozilik matnlari';

  @override
  String get habitEdit => 'Oʻzgartirish';

  @override
  String get habitSleepSheetTitle => 'Oʻtgan kecha qancha uxlading?';

  @override
  String get habitMoveSheetTitle => 'Bugun qancha harakat qilding?';

  @override
  String habitSleepHours(String hours) {
    return '$hours soat';
  }

  @override
  String habitMoveMinutes(int minutes) {
    return '$minutes daq';
  }

  @override
  String get habitLess => 'Kamaytirish';

  @override
  String get habitMore => 'Koʻpaytirish';

  @override
  String get habitSave => 'Saqlash';

  @override
  String get habitClearEntry => 'Yozuvni oʻchirish';

  @override
  String get habitsScreenTitle => 'Tartib';

  @override
  String get habitsScreenIntro => 'Kichik qadamlar, oʻz surʼatingda.';

  @override
  String get habitsToday => 'Bugun';

  @override
  String get habitsWeekTitle => 'Soʻnggi 7 kun';

  @override
  String get habitsWeekCare => 'Tartibga vaqt ajratgan kunlaring';

  @override
  String habitsWeekCareValue(int days) {
    return '7 kundan $days';
  }

  @override
  String get habitsWeekNone => 'Hali yozuv yoʻq';

  @override
  String habitsWeekWaterValue(String glasses) {
    return 'Kuniga oʻrtacha $glasses stakan';
  }

  @override
  String habitsWeekSleepValue(String hours, int nights) {
    return 'Oʻrtacha $hours soat, $nights kecha belgilangan';
  }

  @override
  String habitsWeekMoveValue(int minutes, int days) {
    return 'Jami $minutes daq, $days kun';
  }

  @override
  String get habitsPrivacyNote =>
      'Odat yozuvlaring faqat shu telefonda saqlanadi va serverga yuborilmaydi. 90 kundan eski yozuvlar avtomatik oʻchiriladi.';

  @override
  String get privacyHabitsTitle => 'Shu telefondagi odat yozuvlari';

  @override
  String get privacyHabitsBody =>
      'Suv, uyqu, harakat va tartib yozuvlari faqat shu telefonda saqlanadi. Ularni istalgan vaqtda oʻchirishing mumkin.';

  @override
  String get privacyHabitsDelete => 'Yozuvlarni oʻchirish';

  @override
  String get privacyHabitsDeleteTitle => 'Odat yozuvlari oʻchirilsinmi?';

  @override
  String get privacyHabitsDeleteBody =>
      'Shu telefondagi barcha suv, uyqu, harakat va tartib yozuvlaring oʻchiriladi. Buni qaytarib boʻlmaydi.';

  @override
  String get privacyHabitsDeleted => 'Odat yozuvlari oʻchirildi.';

  @override
  String get remindersTitle => 'Eslatmalar';

  @override
  String get remindersIntro =>
      'Bildirishnomalarni telefoningning oʻzi koʻrsatadi, serverga hech narsa yuborilmaydi. Istalgan vaqtda oʻchirib qoʻyishing mumkin.';

  @override
  String get remindersOpen => 'Sozlash';

  @override
  String get remindersSummaryOff => 'Hammasi oʻchirilgan';

  @override
  String remindersSummaryOn(int count) {
    return 'Faol: $count';
  }

  @override
  String get reminderMorningTitle => 'Ertalabki tartib';

  @override
  String get reminderEveningTitle => 'Kechki tartib';

  @override
  String get reminderSleepTitle => 'Uyqu yozuvi';

  @override
  String get reminderMorningBody => 'Ertalabki tartib vaqti keldi.';

  @override
  String get reminderEveningBody => 'Kechki tartib vaqti keldi.';

  @override
  String get reminderSleepBody => 'Oʻtgan kechani belgilab qoʻymoqchimisan?';

  @override
  String reminderAt(String time) {
    return 'Soat $time';
  }

  @override
  String get reminderChangeTime => 'Vaqtni oʻzgartirish';

  @override
  String get reminderTimeSheetTitle => 'Qachon eslataylik?';

  @override
  String get reminderPermissionDenied =>
      'Bildirishnomalarga ruxsat berilmagan. Uni telefon sozlamalarida yoqishing mumkin.';

  @override
  String get remindersNote =>
      'Matnlar neytral va qulflangan ekranda sogʻliq haqidagi maʼlumotni koʻrsatmaydi. Bildirishnoma bir necha daqiqa kechikib kelishi mumkin.';

  @override
  String get productsTitle => 'Mahsulotni tekshirish';

  @override
  String get productsIntro =>
      'Mahsulot nomi yoki brendini yoz va tarkibini koʻr.';

  @override
  String get productsSearchLabel => 'Mahsulot nomi yoki brend';

  @override
  String get productsSearchButton => 'Qidirish';

  @override
  String get productsQueryTooShort => 'Kamida 2 ta harf yoz.';

  @override
  String get productsNotFoundTitle => 'Hech narsa topilmadi';

  @override
  String get productsNotFoundBody =>
      'Boshqacha yozib yoki brend nomi bilan qidirib koʻr. Bazada hali hamma mahsulot yoʻq.';

  @override
  String get productsSourceObf => 'Open Beauty Facts';

  @override
  String get productsSourceParla => 'Parla katalogi';

  @override
  String get error_product_query_invalid =>
      'Qidiruv 2–80 belgidan iborat boʻlishi kerak.';

  @override
  String get error_product_source_unavailable =>
      'Mahsulotlar bazasi hozir javob bermayapti. Birozdan soʻng qayta urinib koʻr.';

  @override
  String get productIngredientsTitle => 'Tarkib';

  @override
  String get productNoIngredients =>
      'Bu mahsulot uchun tarkib roʻyxati yoʻq. Qadoqdagi roʻyxatga qara.';

  @override
  String productIngredientCount(int count) {
    return '$count ta tarkibiy qism';
  }

  @override
  String productListedCount(int count) {
    return '$count ta modda uchun YeI yozuvi bor';
  }

  @override
  String get productStatusesMissing =>
      'Tarkib maqomlari hali yuklanmagan. Hozircha faqat tarkib roʻyxati koʻrsatiladi.';

  @override
  String get productDataNotice =>
      'Tarkib roʻyxati hamjamiyat bazasidan olinadi va unda xatolar boʻlishi mumkin. Qadoqdagi roʻyxat bilan solishtir.';

  @override
  String productLegalNotice(String date) {
    return 'Maqomlar YeIning 1223/2009-sonli Reglamenti ilovalariga asoslanadi (CosIng, $date). Nomlar avtomatik moslashtiriladi. Bu Ozarbayjon qoidasi emas va mahsulot xavfsizligi boʻyicha baho emas.';
  }

  @override
  String get productAttribution =>
      'Mahsulot maʼlumotlari: Open Beauty Facts, ODbL litsenziyasi asosida.';

  @override
  String get annexIIShort => 'YeI: taqiqlangan moddalar roʻyxatida';

  @override
  String get annexIIIShort => 'YeI: cheklovlar bilan ruxsat etilgan';

  @override
  String get annexIVShort => 'YeI: ruxsat etilgan rang beruvchi modda';

  @override
  String get annexVShort => 'YeI: ruxsat etilgan konservant';

  @override
  String get annexVIShort => 'YeI: ruxsat etilgan UV filtr';

  @override
  String annexEntry(String annex, String reference) {
    return 'Ilova $annex, tartib № $reference';
  }

  @override
  String get annexConditionsLabel =>
      'Rasmiy shartlar (CosIng manbasidagidek, ingliz tilida)';

  @override
  String get ingredientNoEntry => 'YeI ilovalarida alohida yozuv topilmadi';

  @override
  String ingredientSheetSource(String date) {
    return 'Manba: CosIng, $date';
  }

  @override
  String get ingredientDetailsHint => 'Batafsil';

  @override
  String get navRoutine => 'Tartib';

  @override
  String get navCheck => 'Tekshirish';

  @override
  String get navSport => 'Sport';

  @override
  String get navDiscover => 'Kashf et';

  @override
  String get navProfile => 'Profil';

  @override
  String get sportTitle => 'Sport';

  @override
  String get discoverTitle => 'Kashf et';

  @override
  String get discoverBlogs => 'Bloglar';

  @override
  String get discoverBlogsHint => 'Parvarish, goʻzallik, moda';

  @override
  String get discoverExperts => 'Mutaxassislar';

  @override
  String get discoverExpertsHint => 'Dermatolog, kosmetolog';

  @override
  String get discoverNutrition => 'Ovqatlanish';

  @override
  String get discoverNutritionHint => 'Kundalik likopcha va retseptlar';

  @override
  String get discoverShopping => 'Xarid roʻyxati';

  @override
  String get discoverShoppingHint => 'Keraklilarni yozib qoʻy';

  @override
  String get discoverShop => 'Doʻkon';

  @override
  String get discoverShopHint => 'Tartibingdagi mahsulotlar';

  @override
  String get soonBadge => 'Tez orada';

  @override
  String get onboardingStepAbout => 'Tanishuv';

  @override
  String get onboardingStepAccount => 'Hisob';

  @override
  String get onboardingStepCountry => 'Mamlakat';

  @override
  String get onboardingStepPrivacy => 'Maxfiylik';

  @override
  String get routineAreaFace => 'Yuz';

  @override
  String get routineAreaHair => 'Soch';

  @override
  String get routineAreaBody => 'Tana';

  @override
  String get routineSlotMorning => 'Ertalab';

  @override
  String get routineSlotEvening => 'Kechqurun';

  @override
  String get routineSlotWeekly => 'Haftalik';

  @override
  String get routineWeeklyHint =>
      'Haftada bir marta. Belgilar dushanba kuni yangilanadi.';

  @override
  String get routineSlotEmpty => 'Bu vaqt uchun qadam yoʻq.';

  @override
  String get routineOwnButton => 'Oʻz tartibing';

  @override
  String get routineOwnSection => 'Oʻz tartiblaring';

  @override
  String get routineOwnEmpty =>
      'Oʻz tartibingni yaratib, shu yerda kuzatib borishing mumkin.';

  @override
  String get routineOwnEveryDay => 'Har kuni';

  @override
  String routineOwnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qadam',
      one: '1 qadam',
    );
    return '$_temp0';
  }

  @override
  String routineOwnEdit(String name) {
    return 'Oʻzgartirish: $name';
  }

  @override
  String get routineDayHabits => 'Kun davomida';

  @override
  String get builderTitleNew => 'Oʻz tartibingni yarat';

  @override
  String get builderTitleEdit => 'Tartibni oʻzgartirish';

  @override
  String get builderName => 'Nomi';

  @override
  String get builderNameHint => 'Mas. Yakshanba spa';

  @override
  String get builderArea => 'Boʻlim';

  @override
  String get builderWhen => 'Qachon';

  @override
  String get builderEveryDay => 'Har kuni';

  @override
  String get builderOnceWeek => 'Haftada bir marta';

  @override
  String get builderSteps => 'Qadamlar';

  @override
  String get builderStepHint => 'Yangi qadam';

  @override
  String get builderAddStep => 'Qoʻshish';

  @override
  String get builderSuggestions => 'Tayyor qadamlardan tanla';

  @override
  String builderMoveUp(String step) {
    return 'Yuqoriga: $step';
  }

  @override
  String builderMoveDown(String step) {
    return 'Pastga: $step';
  }

  @override
  String builderRemoveStep(String step) {
    return 'Oʻchirish: $step';
  }

  @override
  String get builderSave => 'Saqlash';

  @override
  String get builderDelete => 'Tartibni oʻchirish';

  @override
  String get builderDeleteConfirm => 'Bu tartib oʻchirilsinmi?';

  @override
  String get builderDeleteYes => 'Oʻchirish';

  @override
  String get builderCancel => 'Bekor qilish';

  @override
  String get builderNeedName => 'Tartibga nom ber.';

  @override
  String get builderNeedStep => 'Kamida bitta qadam qoʻsh.';

  @override
  String builderLimit(int count) {
    return 'Koʻpi bilan $count ta qadam.';
  }

  @override
  String get todayRoutinesTitle => 'Bugungi tartiblar';

  @override
  String get todayRoutinesAll => 'Hammasi';

  @override
  String get todayRoutinesNone => 'Bugun uchun boshqa tartib yoʻq.';

  @override
  String get builderPrivacySynced =>
      'Oʻz tartiblaring serverda shifrlangan holda saqlanadi, shu telefonda esa oflayn foydalanish uchun nusxasi qoladi.';

  @override
  String get builderPrivacyDevice =>
      'Oʻz tartiblaring hozircha faqat shu telefonda saqlanadi. Yangilangan sogʻliq roziligi bilan serverda shifrlangan holda saqlanadi.';

  @override
  String get checkPrefsTitle => 'Sening tanlovlaring';

  @override
  String get checkPrefsEdit => 'Oʻzgartirish';

  @override
  String get checkPrefsEmpty =>
      'Sen uchun muhim narsani tanla, tarkibni tanlovlaring bilan solishtiramiz.';

  @override
  String get checkPrefsAdd => 'Tanlov qoʻshish';

  @override
  String get checkPrefsSheetTitle => 'Sen uchun nima muhim?';

  @override
  String get checkPrefsSave => 'Saqlash';

  @override
  String get checkBarcodeSoon => 'Shtrix-kod skaneri · tez orada';

  @override
  String get checkRecentTitle => 'Oxirgi tekshirilganlar';

  @override
  String get checkRecentClear => 'Tozalash';

  @override
  String get resultPrefsTitle => 'Tanlovlaring boʻyicha';

  @override
  String resultPrefsSummary(int fits, int count) {
    return 'Tanlovlaringdan $fits / $count mos keladi';
  }

  @override
  String get resultPrefFits => 'Mos keladi';

  @override
  String resultPrefContains(String names) {
    return 'Tarkibida bor: $names';
  }

  @override
  String get resultPrefVeganFits => 'Maʼlum hayvon manbali modda topilmadi';

  @override
  String get resultPrefUnknown =>
      'Tarkib roʻyxati yoʻqligi sababli tekshirib boʻlmaydi';

  @override
  String get resultPrefsNone =>
      'Tarkibni solishtirishimiz uchun tanlovlaringni qoʻsh.';

  @override
  String get resultPrefsNote =>
      'Parla mahsulotlarga baho bermaydi va ball qoʻymaydi. Moslik faqat sening tanlovlaring va tarkib roʻyxatiga asoslanadi.';

  @override
  String get resultAddToList => 'Xarid roʻyxatiga';

  @override
  String get resultInList => 'Roʻyxatda';

  @override
  String get resultAdded => 'Xarid roʻyxatiga qoʻshildi.';

  @override
  String shoppingCount(int bought, int total) {
    return '$bought / $total olindi';
  }

  @override
  String get shoppingNewHint => 'Yangi mahsulot';

  @override
  String get shoppingAdd => 'Qoʻshish';

  @override
  String get shoppingEmpty =>
      'Roʻyxat boʻsh. Keraklilarni shu yerga yozib qoʻy.';

  @override
  String get shoppingAreaOther => 'Boshqa';

  @override
  String get shoppingFromCheck => 'Tekshirish boʻlimidan';

  @override
  String shoppingRemove(String title) {
    return 'Oʻchirish: $title';
  }

  @override
  String get shoppingRemoveBought => 'Olinganlarni oʻchirish';

  @override
  String shoppingFull(int count) {
    return 'Roʻyxatda koʻpi bilan $count ta mahsulot boʻlishi mumkin.';
  }

  @override
  String get careListSynced =>
      'Tanlovlaring va xarid roʻyxating serverda shifrlangan holda saqlanadi, shu telefonda esa oflayn foydalanish uchun nusxasi qoladi.';

  @override
  String get careListDevice =>
      'Tanlovlaring va xarid roʻyxating hozircha faqat shu telefonda saqlanadi. Yangilangan sogʻliq roziligi bilan serverda shifrlangan holda saqlanadi.';

  @override
  String get shopTitle => 'Parla Doʻkon';

  @override
  String get shopBody =>
      'Tartibingdagi mahsulotlar — bir teginishda. Xarid roʻyxatingni toʻgʻridan-toʻgʻri buyurtma qila, tanlovlaringga mos mahsulotlarni topa olasan.';

  @override
  String get shopSoonCard => 'Parla Doʻkon';

  @override
  String get shopSoonCardBody => 'Hamkorlar mahsulotlarini koʻr';

  @override
  String get shopOpenList => 'Xarid roʻyxatimni koʻrish';

  @override
  String get shopIntro =>
      'Hamkorlar mahsulotlari. Xarid hamkor saytida amalga oshadi; Parla sen haqingda hech narsa uzatmaydi.';

  @override
  String get shopAll => 'Hammasi';

  @override
  String get shopCategoryFace => 'Yuz';

  @override
  String get shopCategoryHair => 'Soch';

  @override
  String get shopCategoryBody => 'Tana';

  @override
  String get shopCategoryMakeup => 'Makiyaj';

  @override
  String get shopCategoryOther => 'Boshqa';

  @override
  String shopPrice(String price) {
    return '$price ₼';
  }

  @override
  String get shopVisitPartner => 'Hamkor saytiga oʻtish';

  @override
  String get shopPriceNote =>
      'Narx va mavjudlik hamkor saytida oʻzgarishi mumkin. Xarid qilishdan oldin tarkibini tekshir; terida muammo boʻlsa, shifokor bilan maslahatlash.';

  @override
  String get shopEmpty => 'Hali mahsulot yoʻq. Tez orada shu yerda boʻladi.';

  @override
  String get shopMyOrders => 'Buyurtmalarim';

  @override
  String get shopBuy => 'Sotib olish';

  @override
  String get shopBuyTitle => 'Buyurtmani tasdiqlash';

  @override
  String shopBuyBody(String product, String price, String seller) {
    return '$product: $price. $seller Toʻlov Epoint sahifasida amalga oshadi; karta maʼlumotlaring Parlaga kelmaydi.';
  }

  @override
  String get shopSellerParla => 'Sotuvchi: Parla.';

  @override
  String shopSellerBrand(String brand) {
    return 'Sotuvchi: $brand, toʻlovni Parla qabul qiladi.';
  }

  @override
  String get shopBuyGo => 'Toʻlovga oʻtish';

  @override
  String get shopBuyError =>
      'Toʻlov sahifasi ochilmadi. Birozdan soʻng qayta urinib koʻr.';

  @override
  String get shopTooMany =>
      'Soʻnggi bir soatda juda koʻp buyurtma boshlading. Birozdan soʻng qayta urinib koʻr.';

  @override
  String get shopOrdersEmpty => 'Hali buyurtmang yoʻq.';

  @override
  String shopOrderMeta(String number, String date, int quantity) {
    return '$number · $date · $quantity dona';
  }

  @override
  String get shopOrderCreated => 'Toʻlov kutilmoqda';

  @override
  String get shopOrderPaid => 'Toʻlangan';

  @override
  String get shopOrderFailed => 'Toʻlov amalga oshmadi';

  @override
  String get shopOrderShipped => 'Joʻnatilgan';

  @override
  String get shopOrderDelivered => 'Yetkazilgan';

  @override
  String get shopOrderCancelled => 'Bekor qilingan';

  @override
  String get shopOrderRefunded => 'Pul qaytarilgan';

  @override
  String get sportIntroTitle => 'Senga mos sport rejasi';

  @override
  String get sportIntroBody =>
      'Bir nechta savol: maqsad, sohalar, yoqtirgan mashgʻulotlaring. Keyin haftalik reja, setlar va takrorlar soni, taymer. Musiqa oʻz ilovangdan chaladi.';

  @override
  String get sportStart => 'Boshlash';

  @override
  String get sportNext => 'Davom';

  @override
  String get sportNeedOne => 'Kamida bittasini tanla.';

  @override
  String get sportQGoals => 'Maqsading nima?';

  @override
  String get sportQGoalsHint => '2 tagacha tanla';

  @override
  String get sportGoalTone => 'Tonus va taranglik';

  @override
  String get sportGoalMuscle => 'Mushak massasini oshirish';

  @override
  String get sportGoalFlexibility => 'Egiluvchanlik';

  @override
  String get sportGoalPosture => 'Qad-qomat';

  @override
  String get sportGoalEndurance => 'Chidamlilik';

  @override
  String get sportGoalRelax => 'Stressdan xalos boʻlish';

  @override
  String get sportQAreas => 'Qaysi sohalarga eʼtibor qaratamiz?';

  @override
  String get sportAreasNote =>
      'Bir joydan yogʻ yoqib boʻlmaydi. Bu harakatlar oʻsha mushaklarni kuchaytiradi va tonus beradi.';

  @override
  String get sportAreaArms => 'Qoʻllar';

  @override
  String get sportAreaLegs => 'Oyoqlar';

  @override
  String get sportAreaCore => 'Qorin va kor';

  @override
  String get sportAreaGlutes => 'Dumba';

  @override
  String get sportAreaBack => 'Orqa';

  @override
  String get sportAreaFull => 'Butun tana';

  @override
  String get sportQTypes => 'Qanday mashgʻulotlarni xohlaysan?';

  @override
  String get sportTypeFitness => 'Fitnes';

  @override
  String get sportTypePilates => 'Pilates';

  @override
  String get sportTypeWallPilates => 'Devor pilatesi';

  @override
  String get sportTypeStretching => 'Stretching';

  @override
  String get sportTypeCardio => 'Yengil kardio';

  @override
  String get sportTypeFaceYoga => 'Yuz yogasi';

  @override
  String get sportTypeYoga => 'Yoga';

  @override
  String get sportYogaMorning => 'Ertalabki oqim';

  @override
  String get sportYogaEvening => 'Kechki osoyishtalik';

  @override
  String get sportYogaStretch => 'Choʻzilish va boʻshashish';

  @override
  String sportSessionCardBody(int count, int minutes) {
    return '$count ta harakat · taxminan $minutes daq';
  }

  @override
  String get sportYogaSafetyTitle => 'Boshlashdan oldin';

  @override
  String get sportYogaSafetyBody =>
      'Sekin harakat qil, nafasingni ushlab turma, ogʻriq boʻlsa, toʻxta. Homiladorlikda, yuqori qon bosimida, bel, tizza yoki bilak jarohatida avval shifokorga murojaat qil. Soʻrovnomada jarohat yoki homiladorlikni belgilagan boʻlsang, senga mos kelmaydigan holatlar seansdan olib tashlanadi.';

  @override
  String sportFaceYogaCardBody(int minutes) {
    return '12 ta harakat · taxminan $minutes daq. Koʻzgu oldida, istalgan vaqtda.';
  }

  @override
  String get sportFaceYogaSafetyTitle => 'Boshlashdan oldin';

  @override
  String get sportFaceYogaSafetyBody =>
      'Qoʻllaringni yuv, teriga faqat yengil teg, terini tortma. Ogʻriq yoki noqulaylik boʻlsa, toʻxta. Yaqinda kosmetik muolaja (botoks, filler) olgan boʻlsang, jagʻ boʻgʻimida yoki terida muammo boʻlsa, avval shifokorga murojaat qil.';

  @override
  String get sportQLevel => 'Darajang qanday?';

  @override
  String get sportLevelBeginner => 'Endi boshlayapman';

  @override
  String get sportLevelIntermediate => 'Oʻrta';

  @override
  String get sportLevelAdvanced => 'Tajribali';

  @override
  String get sportQSchedule => 'Qancha vaqting bor?';

  @override
  String get sportDaysLabel => 'Haftada necha kun';

  @override
  String get sportMinutesLabel => 'Bitta mashgʻulot';

  @override
  String sportDays(int count) {
    return '$count kun';
  }

  @override
  String sportMinutes(int count) {
    return '$count daq';
  }

  @override
  String get sportDumbbells => 'Uyda gantelim bor';

  @override
  String get sportQSafety => 'Xavfsizlik uchun';

  @override
  String get sportSafetyIntro =>
      'Bu javoblar faqat senga mos kelmaydigan harakatlarni rejadan olib tashlash uchun.';

  @override
  String get sportPregnancyLabel => 'Homiladorlik';

  @override
  String get sportPregNo => 'Yoʻq';

  @override
  String get sportPregPregnant => 'Homiladorman';

  @override
  String get sportPregPostpartum => 'Soʻnggi 6 oyda tugʻganman';

  @override
  String get sportInjuriesLabel => 'Ogʻriq yoki jarohat';

  @override
  String get sportInjKnee => 'Tizza';

  @override
  String get sportInjBack => 'Bel';

  @override
  String get sportInjShoulder => 'Yelka';

  @override
  String get sportInjWrist => 'Bilak';

  @override
  String get sportDoctorLimit =>
      'Shifokor sportni cheklagan yoki avval maslahatlashishni aytgan';

  @override
  String get sportBuildPlan => 'Rejani tuzish';

  @override
  String get sportWeekTitle => 'Bu hafta';

  @override
  String sportWeekProgress(int done, int total) {
    return '$done / $total mashgʻulot';
  }

  @override
  String sportWorkoutTitle(int number) {
    return 'Mashgʻulot $number';
  }

  @override
  String get sportWorkoutName_w6 => 'Yengil choʻzilish';

  @override
  String get sportWorkoutName_w7 => 'Hafta finali';

  @override
  String get sportWorkoutName_p6 => 'Yumshoq oqim';

  @override
  String get sportWorkoutName_p7 => 'Markaz finali';

  @override
  String get sportWorkoutName_v6 => 'Devorda boʻshashish';

  @override
  String get sportWorkoutName_v7 => 'Devor finali';

  @override
  String get sportEveryDay => 'Har kuni';

  @override
  String get sportWeekdaysLabel => 'Qaysi kunlar?';

  @override
  String sportWeekdaysHint(int count) {
    return '$count kun tanla. Oradagi kunlar — dam olish.';
  }

  @override
  String get sportEveryDayNote =>
      'Har kuni: mushaklar tiklanishi uchun haftada ikki kun yengil choʻzilish boʻladi.';

  @override
  String sportWeekday(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '1': 'Du',
        '2': 'Se',
        '3': 'Ch',
        '4': 'Pa',
        '5': 'Ju',
        '6': 'Sh',
        'other': 'Ya',
      },
    );
    return '$_temp0';
  }

  @override
  String sportPickWeekdays(int count) {
    return 'Aynan $count kun tanla.';
  }

  @override
  String get sportMonthTitle => 'Oylik reja';

  @override
  String sportMonthProgress(int day, int week) {
    return 'Kun $day / 28 · Hafta $week';
  }

  @override
  String get sportLegendDone => 'bajarildi';

  @override
  String get sportLegendWorkout => 'mashgʻulot';

  @override
  String get sportLegendRest => 'dam olish';

  @override
  String get sportToday => 'Bugun';

  @override
  String get sportRestToday => 'Bugun dam olish kuni';

  @override
  String sportNextOn(String when) {
    return 'Keyingi mashgʻulot: $when';
  }

  @override
  String sportWeekBadge(int week) {
    return 'Hafta $week';
  }

  @override
  String get sportRecoveryWeek => 'Tiklanish haftasi';

  @override
  String sportCardMeta(int minutes, int moves) {
    return '$minutes daq · $moves ta harakat';
  }

  @override
  String get sportMonthDoneTitle => 'Oy yakunlandi';

  @override
  String sportMonthDoneBody(int done) {
    return '$done ta mashgʻulot bajarildi. Keyingi oydan oldin javoblaring va darajangni tekshirib olaylik.';
  }

  @override
  String get sportNewMonth => 'Keyingi oy';

  @override
  String sportMonthCalendar(int done, int left) {
    return 'Oy taqvimi: $done ta mashgʻulot bajarildi, $left ta qoldi';
  }

  @override
  String get sportWorkoutName_w1 => 'Kuchli start';

  @override
  String get sportWorkoutName_w2 => 'Oyoq kuni';

  @override
  String get sportWorkoutName_w3 => 'Butun tana';

  @override
  String get sportWorkoutName_w4 => 'Energiya toʻlqini';

  @override
  String get sportWorkoutName_w5 => 'Kuch va muvozanat';

  @override
  String get sportWorkoutName_p1 => 'Markaz uygʻonishi';

  @override
  String get sportWorkoutName_p2 => 'Yumshoq oqim';

  @override
  String get sportWorkoutName_p3 => 'Qad-qomat va nafas';

  @override
  String get sportWorkoutName_p4 => 'Uzun chiziqlar';

  @override
  String get sportWorkoutName_p5 => 'Osoyishta kuch';

  @override
  String get sportWorkoutName_v1 => 'Devor bilan tanishuv';

  @override
  String get sportWorkoutName_v2 => 'Devor tayanchi';

  @override
  String get sportWorkoutName_v3 => 'Devorda oqim';

  @override
  String get sportWorkoutName_v4 => 'Devor ritmi';

  @override
  String get sportWorkoutName_v5 => 'Devor muvozanati';

  @override
  String sportWorkoutMeta(String type, int minutes) {
    return '$type · ~$minutes daq';
  }

  @override
  String get sportDone => 'Bajarildi';

  @override
  String get sportNextLabel => 'Keyingi';

  @override
  String get sportEditAnswers => 'Soʻrovnomani yangilash';

  @override
  String get sportBlockedTitle => 'Avval shifokoring bilan gaplash';

  @override
  String get sportBlockedBody =>
      'Shifokor sportni cheklagan boʻlsa, reja tuzmaymiz. Ruxsat olganingda soʻrovnomani yangila.';

  @override
  String get sportGentleNote =>
      'Homiladorlik va tugʻruqdan keyingi davr uchun yengil reja. Boshlashdan oldin shifokoringdan soʻra.';

  @override
  String get sportDraftNote =>
      'Harakatlar va sonlar hali murabbiy tomonidan tekshirilmagan. Ogʻriq sezsang, toʻxta.';

  @override
  String get sportAllDone => 'Bu haftaning barcha mashgʻulotlari bajarildi.';

  @override
  String sportSetsReps(int sets, int reps) {
    return '$sets × $reps takror';
  }

  @override
  String sportSetsSeconds(int sets, int seconds) {
    return '$sets × $seconds son';
  }

  @override
  String sportRestSeconds(int seconds) {
    return 'Dam olish $seconds son';
  }

  @override
  String get sportStartWorkout => 'Mashgʻulotni boshlash';

  @override
  String get sportMusicNote =>
      'Videolarning oʻz musiqasi bor, uni tugma bilan oʻchirib qoʻyishing mumkin. Parla signal ham beradi.';

  @override
  String get sportVideoSoundOn => 'Video ovozi yoqilgan';

  @override
  String get sportVideoSoundOff => 'Video ovozi oʻchirilgan';

  @override
  String get sportSoundOn => 'Signal ovozi yoqilgan';

  @override
  String get sportSoundOff => 'Signal ovozi oʻchirilgan, faqat tebranish';

  @override
  String sportSetOf(int set, int sets) {
    return 'Set $set / $sets';
  }

  @override
  String sportRepsNow(int reps) {
    return '$reps takror';
  }

  @override
  String get sportPause => 'Pauza';

  @override
  String get sportResume => 'Davom';

  @override
  String get sportResting => 'Dam olish';

  @override
  String sportNextUp(String name) {
    return 'Keyin: $name';
  }

  @override
  String sportExerciseOf(int index, int total) {
    return 'Harakat $index / $total';
  }

  @override
  String get sportFinishedTitle => 'Mashgʻulot tugadi';

  @override
  String sportFinishedBody(int minutes) {
    return '$minutes daqiqalik harakat bugungi yozuvga qoʻshildi.';
  }

  @override
  String get sportBackToPlan => 'Rejaga qaytish';

  @override
  String get sportQuit => 'Mashgʻulotni toʻxtatish';

  @override
  String get sportGetReady => 'Tayyorlan';

  @override
  String get sportPrevious => 'Oldingi harakat';

  @override
  String get sportNextMove => 'Keyingi';

  @override
  String get sportStopTitle => 'Mashgʻulotni toʻxtatamizmi?';

  @override
  String get sportStopBody => 'Bu mashgʻulot bajarilgan deb belgilanmaydi.';

  @override
  String get sportStopConfirm => 'Toʻxtatish';

  @override
  String get sportKeepGoing => 'Davom etish';

  @override
  String sportRepPace(int seconds) {
    return 'Har bir takror taxminan $seconds son. Tezroq tugatsang, “Keyingi”ni bos.';
  }

  @override
  String get sportPrivacySynced =>
      'Sport javoblaring serverda shifrlangan holda saqlanadi, shu telefonda esa oflayn foydalanish uchun nusxasi qoladi.';

  @override
  String get sportPrivacyDevice =>
      'Sport javoblaring hozircha faqat shu telefonda saqlanadi. Yangilangan sogʻliq roziligi bilan serverda shifrlangan holda saqlanadi.';

  @override
  String get discoverLatest => 'Yangi maqolalar';

  @override
  String get discoverAll => 'Hammasi';

  @override
  String get expertSample => 'Namuna';

  @override
  String get expertSampleNote =>
      'Bu namuna profil, aloqa maʼlumotlari ishlamaydi.';

  @override
  String get discoverJournal => 'Kundalik';

  @override
  String get discoverJournalHint => 'Faqat sen uchun, shu telefonda';

  @override
  String get journalIntro =>
      'Kuning haqida yoz. Yozuvlar faqat shu telefonda, shifrlangan holda saqlanadi; Parla jamoasi ularni koʻrmaydi. Telefonni almashtirganingda yoki ilovani oʻchirganingda yoʻqoladi. Saqlab qolish uchun: Profil → Maʼlumotlarimni yuklab olish.';

  @override
  String get journalNew => 'Yangi yozuv';

  @override
  String get journalEmpty => 'Hali yozuv yoʻq.';

  @override
  String get journalHint => 'Bugun qanday oʻtdi?';

  @override
  String get journalEntryTitle => 'Yozuv';

  @override
  String get journalSave => 'Saqlash';

  @override
  String get journalDelete => 'Oʻchirish';

  @override
  String get journalDeleteTitle => 'Bu yozuv oʻchirilsinmi?';

  @override
  String get journalDeleteBody => 'Uni qaytarib boʻlmaydi.';

  @override
  String get journalFull =>
      'Kundalik toʻldi. Yangi yozuv uchun eskilaridan birini oʻchir.';

  @override
  String get discoverSportHint => 'Haftalik rejang';

  @override
  String discoverArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta maqola',
    );
    return '$_temp0';
  }

  @override
  String discoverRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ta retsept',
    );
    return '$_temp0';
  }

  @override
  String get contentEmpty => 'Hali maqola yoʻq. Tez orada shu yerda boʻladi.';

  @override
  String get contentOffline =>
      'Internet yoʻq, oxirgi yuklangan nusxa koʻrsatilmoqda.';

  @override
  String blogMeta(String category, int minutes) {
    return '$category · $minutes daq';
  }

  @override
  String blogReviewed(String date) {
    return 'Mutaxassis tekshirgan · $date';
  }

  @override
  String get blogTips => 'Qisqa qadamlar';

  @override
  String get catCare => 'Parvarish';

  @override
  String get catBeauty => 'Goʻzallik';

  @override
  String get catFashion => 'Moda';

  @override
  String get catHair => 'Soch';

  @override
  String get specDermatologist => 'Dermatolog';

  @override
  String get specCosmetologist => 'Kosmetolog';

  @override
  String get specTrainer => 'Murabbiy';

  @override
  String get specDietitian => 'Dietolog';

  @override
  String get specTrichologist => 'Trixolog';

  @override
  String get specColorist => 'Kolorist';

  @override
  String expertYears(int years) {
    return '$years yillik tajriba';
  }

  @override
  String get expertCall => 'Qoʻngʻiroq qilish';

  @override
  String get expertWhatsapp => 'WhatsApp';

  @override
  String get expertInstagram => 'Instagram';

  @override
  String get expertsNote =>
      'Parla mutaxassislar bilan faqat tanishtiradi, ularning xizmatlari uchun javobgar emas. Aloqa ilovadan tashqarida, bevosita mutaxassis bilan oʻrnatiladi; Parla suhbatni koʻrmaydi.';

  @override
  String get nutritionHero => 'Goʻzallik likopchadan boshlanadi';

  @override
  String get nutritionPlate => 'Bugungi likopcha';

  @override
  String nutritionPlateCount(int count, int total) {
    return '$count / $total guruh';
  }

  @override
  String get groupVegetables => 'Sabzavot';

  @override
  String get groupFruit => 'Meva';

  @override
  String get groupProtein => 'Oqsil';

  @override
  String get groupWholeGrain => 'Butun don';

  @override
  String get groupHealthyFat => 'Sogʻlom yogʻ';

  @override
  String get groupDairy => 'Sut mahsuloti';

  @override
  String nutritionWater(int count, int goal) {
    return 'Suv: $count / $goal stakan';
  }

  @override
  String get nutritionNoCalories =>
      'Likopchada kaloriya sanamaymiz. Faqat xilma-xillik: har kuni rang-barang likopcha.';

  @override
  String get nutritionTip => 'Kun maslahati';

  @override
  String get nutritionRecipes => 'Goʻzallik retseptlari';

  @override
  String get nutritionDisclaimer =>
      'Bu umumiy maʼlumot, parhez yoki tibbiy tavsiya emas. Maxsus ovqatlanish ehtiyojing boʻlsa, dietolog bilan maslahatlash.';

  @override
  String get nutritionPrivacySynced =>
      'Likopcha yozuvlaring serverda shifrlangan holda saqlanadi, shu telefonda esa oflayn foydalanish uchun nusxasi qoladi.';

  @override
  String get nutritionPrivacyDevice =>
      'Likopcha yozuvlaring hozircha faqat shu telefonda saqlanadi. Yangilangan sogʻliq roziligi bilan serverda shifrlangan holda saqlanadi.';

  @override
  String get mealBreakfast => 'Nonushta';

  @override
  String get mealLunch => 'Tushlik';

  @override
  String get mealDinner => 'Kechki ovqat';

  @override
  String get mealSnack => 'Tamaddi';

  @override
  String recipeMeta(String meal, int minutes, int servings) {
    return '$meal · $minutes daq · $servings kishilik';
  }

  @override
  String get recipeIngredients => 'Masalliqlar';

  @override
  String get recipeSteps => 'Tayyorlanishi';

  @override
  String get recipeAddAll => 'Masalliqlarni xarid roʻyxatiga qoʻshish';

  @override
  String get recipeSave => 'Retseptni saqlash';

  @override
  String get recipeUnsave => 'Saqlanganlardan olib tashlash';

  @override
  String get nutritionDailyRecipe => 'Bugungi tavsiya';

  @override
  String get nutritionPlateIdeas => 'Likopchangni toʻldir';

  @override
  String get nutritionPlateIdeasNote =>
      'Bugun hali tanlamagan guruhlaring uchun retseptlar.';

  @override
  String get nutritionSaved => 'Saqlaganlaring';

  @override
  String recipeKcal(int kcal) {
    return '≈ $kcal kkal · 1 porsiya (taxminiy)';
  }

  @override
  String recipeAdded(int count) {
    return '$count ta mahsulot xarid roʻyxatiga qoʻshildi.';
  }

  @override
  String get skinCardTitle => 'Teri tahlili';

  @override
  String get skinCardBody =>
      'Savollarga javob berib, teringni qayta tahlil qil.';

  @override
  String get catBody => 'Tana';

  @override
  String get blogSources => 'Manbalar';

  @override
  String get blogRelated => 'Oʻxshash maqolalar';

  @override
  String recipeAllergens(String list) {
    return 'Tarkibida: $list';
  }

  @override
  String get recipeNoAllergens => '14 ta asosiy allergendan hech biri yoʻq.';

  @override
  String get allergenGluten => 'glyuten';

  @override
  String get allergenCrustaceans => 'qisqichbaqasimonlar';

  @override
  String get allergenEgg => 'tuxum';

  @override
  String get allergenFish => 'baliq';

  @override
  String get allergenPeanuts => 'yeryongʻoq';

  @override
  String get allergenSoy => 'soya';

  @override
  String get allergenMilk => 'sut';

  @override
  String get allergenNuts => 'yongʻoqlar';

  @override
  String get allergenCelery => 'selderey';

  @override
  String get allergenMustard => 'xantal';

  @override
  String get allergenSesame => 'kunjut';

  @override
  String get allergenSulphites => 'sulfitlar';

  @override
  String get allergenLupin => 'lyupin';

  @override
  String get allergenMolluscs => 'mollyuskalar';

  @override
  String bannerAd(String brand) {
    return 'Reklama · $brand';
  }

  @override
  String get bannerLeaveTitle => 'Boshqa saytga oʻtyapsan';

  @override
  String bannerLeaveBody(String host) {
    return '$host sayti brauzerda ochiladi. Parla bu saytga sen haqingda hech qanday maʼlumot yubormaydi; saytning oʻz maxfiylik qoidalari bor.';
  }

  @override
  String get bannerLeaveGo => 'Saytga oʻtish';

  @override
  String get bannerLeaveCancel => 'Bekor qilish';

  @override
  String get messagesTitle => 'Xabarlar';

  @override
  String get messagesButton => 'Xabarlar';

  @override
  String get messagesButtonUnread => 'Xabarlar, yangi javob bor';

  @override
  String get messagesFromParla => 'Parladan';

  @override
  String get messagesNone => 'Hali eʼlon yoʻq.';

  @override
  String get supportTitle => 'Yordam';

  @override
  String get supportIntro =>
      'Savolingni yoz, Parla jamoasi javob beradi. Xabarlar shifrlangan holda saqlanadi va oxirgi xabardan 12 oy oʻtgach oʻchiriladi. Biz tibbiy maslahat bermaymiz: shoshilinch yoki jiddiy holatda shifokorga murojaat qil.';

  @override
  String get supportHint => 'Xabaring';

  @override
  String get supportSend => 'Yuborish';

  @override
  String get supportYou => 'Sen';

  @override
  String get supportTeam => 'Parla jamoasi';

  @override
  String get supportSent => 'Yuborildi.';

  @override
  String get pushTitle => 'Bildirishnomalar';

  @override
  String get pushBody =>
      'Yordam xizmati javob berganda xabar olasan. Marketing roziligini bersang, Parlaning yangiliklari ham keladi. Istalgan vaqtda oʻchirib qoʻyishing mumkin.';

  @override
  String get pushDenied =>
      'Bildirishnomalarga ruxsat berilmadi. Telefon sozlamalarida yoqishing mumkin.';

  @override
  String get checkSuggestTitle => 'Testingga koʻra taklif';

  @override
  String get checkSuggestBody =>
      'Test javoblaringga koʻra bu tanlovlar senga mos kelishi mumkin. Qoʻshish-qoʻshmaslik — sening qaroring.';

  @override
  String checkSuggestAdd(String name) {
    return '$name qoʻshish';
  }

  @override
  String get consentRefreshCardTitle => 'Rozilik matni yangilandi';

  @override
  String get consentRefreshCardBody =>
      'Sogʻliq maʼlumotlari roziligining yangi versiyasi bor. Oʻqib rozi boʻlsang, tartiblaring, roʻyxatlaring, sport va ovqatlanish yozuvlaring shifrlangan serverda ham saqlanadi. Rozi boʻlmasang, ular faqat shu telefonda qoladi.';

  @override
  String get consentRefreshOpen => 'Oʻqish';

  @override
  String get consentRefreshTitle => 'Sogʻliq maʼlumotlari roziligi';

  @override
  String get consentRefreshIntro =>
      'Bu avval rozi boʻlgan matningning yangi versiyasi. Rozi boʻlish ixtiyoriy; istalgan vaqtda Maxfiylik boʻlimida qaytarib olishing mumkin.';

  @override
  String get consentRefreshAgree => 'Roziman';

  @override
  String get consentRefreshLater => 'Hozir emas';

  @override
  String get consentRefreshDone => 'Rozilik yangilandi.';

  @override
  String get appearanceTitle => 'Koʻrinish';

  @override
  String get appearanceSystem => 'Tizim';

  @override
  String get appearanceLight => 'Yorugʻ';

  @override
  String get appearanceDark => 'Qorongʻi';

  @override
  String get consentAiTitle => 'AI bilan shaxsiylashtirish';

  @override
  String get aiConsentAgree => 'Roziman';

  @override
  String get aiConsentLater => 'Hozir emas';

  @override
  String get aiHealthNeeded =>
      'Buning uchun avval sog‘liq ma’lumotlariga rozilik kerak. Uni Maxfiylik bo‘limida berishing mumkin.';

  @override
  String get aiOpenPrivacy => 'Maxfiylikka o‘tish';

  @override
  String get aiBadge => 'AI yordamida tayyorlangan';

  @override
  String get aiDisclaimer =>
      'Bu umumiy maslahat, shifokor yoki mutaxassis fikrini almashtirmaydi. Og‘riq, qizarish yoki noqulaylik bo‘lsa, to‘xta va shifokorga murojaat qil.';

  @override
  String get aiWorking => 'Tayyorlanmoqda, 20–30 soniya olishi mumkin…';

  @override
  String get aiWorkingShort => 'Tayyorlanmoqda, 10–15 soniya olishi mumkin…';

  @override
  String get aiChooseAll => 'Har bir savolga javob tanla.';

  @override
  String get error_ai_consent_required =>
      'Buning uchun sog‘liq ma’lumotlari va AI bilan shaxsiylashtirishga rozilik kerak.';

  @override
  String get error_ai_limit =>
      'Bugungi chegaraga yetding. Ertaga qayta urinib ko‘r.';

  @override
  String get error_ai_unavailable =>
      'AI hozir javob bermayapti. Birozdan keyin qayta urinib ko‘r.';

  @override
  String get error_auth_invalid_credentials => 'Pochta yoki parol noto‘g‘ri.';

  @override
  String get error_auth_too_many_attempts =>
      'Juda ko‘p urinish bo‘ldi. Bir necha daqiqadan keyin qayta urinib ko‘r.';

  @override
  String get error_auth_code_invalid => 'Kod noto‘g‘ri yoki muddati o‘tgan.';

  @override
  String get error_auth_password_weak =>
      'Parol kamida 8 ta belgidan iborat bo‘lishi kerak.';

  @override
  String get error_auth_password_mismatch => 'Parollar bir xil emas.';

  @override
  String get error_auth_email_invalid => 'To‘g‘ri pochta manzilini yoz.';

  @override
  String get error_ai_not_allowed =>
      'Shifokor cheklovi, homiladorlik yoki tug‘ruqdan keyingi davrda AI rejasini tuzmaymiz. Oddiy reja javoblaringga mos qoladi; mashg‘ulotlarni shifokoring bilan kelishib ol.';

  @override
  String get coachRowTitle => 'AI murabbiy: senga mos dastur';

  @override
  String get coachRowActive => 'AI rejasi ishlatilmoqda';

  @override
  String get coachTitle => 'AI murabbiy';

  @override
  String get coachIntro =>
      'Sport javoblaringga bir nechta savol qo‘shamiz, AI esa Parla mashqlaridan 4 haftalik dastur tuzadi. Boshlashdan oldin ko‘rasan.';

  @override
  String get coachNeedsQuiz =>
      'Avval sport savollariga javob ber, keyin AI murabbiy dastur tuzadi.';

  @override
  String get coachExperience => 'Qachondan beri muntazam shug‘ullanasan?';

  @override
  String get coachExpNone => 'Hali boshlamaganman';

  @override
  String get coachExpUnder6m => '6 oydan kam';

  @override
  String get coachExp6to24m => '6 oy – 2 yil';

  @override
  String get coachExpOver2y => '2 yildan ko‘p';

  @override
  String get coachActivity => 'Kun davomida qanchalik harakat qilasan?';

  @override
  String get coachActLow => 'Kam: ko‘pincha o‘tiraman';

  @override
  String get coachActSome => 'O‘rtacha: har kuni biroz yuraman';

  @override
  String get coachActActive => 'Ko‘p: tik turib ishlayman yoki ko‘p yuraman';

  @override
  String get coachEquipment => 'Uyda nima bor?';

  @override
  String get coachEqMat => 'Gilamcha yoki mat';

  @override
  String get coachEqChair => 'Mustahkam stul';

  @override
  String get coachEqWall => 'Bo‘sh devor';

  @override
  String get coachEqDumbbells => 'Yengil gantellar';

  @override
  String get coachBuild => 'Dasturni tuzish';

  @override
  String get coachPreviewTitle => 'Sening AI dasturing';

  @override
  String coachWeek(int week) {
    return '$week-hafta';
  }

  @override
  String get coachNotes => 'Murabbiy izohlari';

  @override
  String get coachStart => 'Dasturni boshlash';

  @override
  String get coachUseRules => 'Tayyor rejaga o‘tish';

  @override
  String get forYouTitle => 'Faqat sen uchun';

  @override
  String get forYouHint =>
      'Yuz, makiyaj, tana, qo‘l-oyoq va soch bo‘yicha savollarga javob ber, senga mos mahsulot turlari va brendlarni taklif qilamiz.';

  @override
  String get forYouFace => 'Yuz parvarishi';

  @override
  String get forYouMakeup => 'Makiyaj';

  @override
  String get forYouBody => 'Tana';

  @override
  String get forYouHandsFeet => 'Qo‘l va oyoq';

  @override
  String get forYouHair => 'Soch';

  @override
  String get forYouGet => 'Takliflarimni olish';

  @override
  String get forYouAgain => 'Qayta javob berish';

  @override
  String get forYouSteps => 'Sening parvarishing';

  @override
  String get forYouMorning => 'Ertalab';

  @override
  String get forYouEvening => 'Kechqurun';

  @override
  String get forYouBoth => 'Ertalab va kechqurun';

  @override
  String get forYouWeekly => 'Haftasiga 1–2 marta';

  @override
  String get forYouAsNeeded => 'Kerak bo‘lganda';

  @override
  String get forYouAreaPrep => 'Tayyorlov';

  @override
  String get forYouAreaBase => 'Ton';

  @override
  String get forYouAreaConceal => 'Konsiler';

  @override
  String get forYouAreaBrows => 'Qoshlar';

  @override
  String get forYouAreaEyes => 'Ko‘zlar';

  @override
  String get forYouAreaCheeks => 'Yonoqlar';

  @override
  String get forYouAreaLips => 'Lablar';

  @override
  String get forYouAreaSet => 'Fiksatsiya';

  @override
  String get forYouAvoid => 'Hozircha chetga qo‘y';

  @override
  String get forYouTips => 'Foydali maslahatlar';

  @override
  String get forYouCatalog => 'Parla’dagi mahsulotlar';

  @override
  String get forYouExamples => 'Brend namunalari';

  @override
  String get forYouExampleNote =>
      'AI misol sifatida aytgan mahsulotlar, reklama emas. Sotib olishdan oldin tarkibini tekshir.';

  @override
  String get forYouCheck => 'Tarkibini tekshirish';

  @override
  String get forYouOpenShop => 'Do\'konda ko\'rish';

  @override
  String get forYouDoctorTitle => 'Avval shifokorga ko‘rin';

  @override
  String get forYouDoctorBody =>
      'Tanlagan belgilaring sababli mahsulot taklif qilmaymiz. Sababini dermatolog yoki shifokor tekshirsin, keyin qaytib kel.';

  @override
  String get forYouSponsored => 'Reklama';

  @override
  String get forYouPrivacy =>
      'AI’ga faqat tanlagan javoblaring, yosh oralig‘ing va til yuboriladi; isming, pochtang va hisob raqaming yuborilmaydi. Natijalar faqat shu telefonda saqlanadi.';

  @override
  String get aiShort => 'AI';

  @override
  String get coachUseMine => 'AI rejamni ishlatish';

  @override
  String get coachMyPlan => 'AI rejam';

  @override
  String get sportReadyPlan => 'Tayyor reja';

  @override
  String get coachBodyTitle => 'Boying va vazning (ixtiyoriy)';

  @override
  String get coachBodyIntro =>
      'Bu raqamlar faqat telefoningda qoladi: ularni na server, na AI oladi. AI faqat sen tanlagan maqsadni biladi.';

  @override
  String get coachHeight => 'Boy (sm)';

  @override
  String get coachWeight => 'Vazn (kg)';

  @override
  String get coachTarget => 'Maqsad vazn (kg, ixtiyoriy)';

  @override
  String coachBodyFat(String percent) {
    return 'Taxminiy tana yogʻi: $percent%';
  }

  @override
  String get coachBodyFatNote =>
      'Boying, vazning va yoshing asosidagi taxminiy hisob (BMI formulasi). U mushak massasini hisobga olmaydi va tibbiy oʻlchov emas.';

  @override
  String get coachHeightInvalid => '140 dan 210 sm gacha boʻlgan boyni kirit.';

  @override
  String get coachWeightInvalid => '35 dan 200 kg gacha vazn kirit.';

  @override
  String coachTargetLow(String min) {
    return 'Bu maqsad sogʻlom vazndan past. Kamida $min kg tanla.';
  }

  @override
  String get coachUnderweight =>
      'Vazning sogʻlom oraliqning quyi chegarasida, shuning uchun vazn tashlash maqsadini taklif qilmaymiz. Biror narsa xavotirga solsa, shifokor bilan gaplash.';

  @override
  String get coachBodySkip => 'Oʻtkazib yuborish';

  @override
  String get coachBodyDelete => 'Raqamlarimni oʻchirish';

  @override
  String get coachBodyDeleted => 'Raqamlaring oʻchirildi.';

  @override
  String get coachAim => 'Asosiy maqsading nima?';

  @override
  String get coachAimFatLoss => 'Yogʻ yoqish, yengillashish';

  @override
  String get coachAimMaintain => 'Shaklimni saqlash';

  @override
  String get coachAimMuscle => 'Mushak va kuch';

  @override
  String get coachAimTone => 'Tonus va tiklik';

  @override
  String get coachAimSuggested =>
      'Raqamlaring asosida tanladik, xohlasang oʻzgartir.';

  @override
  String get coachAimNote =>
      'Yogʻni faqat bitta joydan (qollar, bel) yoqib boʻlmaydi. Dastur butun tanangni mustahkamlaydi va sen tanlagan sohalar uchun tonus mashqlarini qoʻshadi.';

  @override
  String get coachPlace => 'Qayerda mashq qilasan?';

  @override
  String get coachPlaceHome => 'Uyda';

  @override
  String get coachPlaceGym => 'Sport zalida';

  @override
  String get coachPlaceOutdoor => 'Ochiq havoda';

  @override
  String get coachPlaceNote =>
      'Hozircha dastur uy mashqlaridan tuziladi. Zal mashqlari keyinroq qoʻshiladi.';

  @override
  String get coachEqBand => 'Rezina lenta';

  @override
  String get coachEqKettlebell => 'Girya';

  @override
  String get coachEqGym => 'Zal trenajyorlari';

  @override
  String get coachAvoid => 'Nimadan qochishni xohlaysan?';

  @override
  String get coachAvoidJumping => 'Sakrash va shovqin (tizzalar, qoʻshnilar)';

  @override
  String get coachAvoidFloor => 'Polda yotish va tizzalab turish';

  @override
  String get coachAvoidNone => 'Farqi yoʻq';

  @override
  String get coachFeel => 'Tanangda nimani his qilishni xohlaysan?';

  @override
  String get coachFeelStrong => 'Kuch';

  @override
  String get coachFeelLight => 'Yengillik';

  @override
  String get coachFeelEnergetic => 'Energiya';

  @override
  String get coachFeelCalm => 'Xotirjamlik';

  @override
  String get coachEvent => 'Oldinda maxsus kun bormi?';

  @override
  String get coachEventWedding => 'Toʻy';

  @override
  String get coachEventHoliday => 'Taʼtil';

  @override
  String get coachEventOther => 'Boshqa kun';

  @override
  String get coachEventNone => 'Yoʻq';

  @override
  String get coachEnergy => 'Shu kunlarda energiyang qanday?';

  @override
  String get coachEnergyLow => 'Kam';

  @override
  String get coachEnergyMedium => 'Oʻrtacha';

  @override
  String get coachEnergyHigh => 'Koʻp';

  @override
  String get skinProfileTitle => 'Teri profiling';

  @override
  String get skinProfileSkinType => 'Teri turi';

  @override
  String get skinProfileUndertone => 'Ost ton (taxminiy)';

  @override
  String get skinProfileSensitivity => 'Sezgirlik';

  @override
  String get skinProfileSun => 'Quyosh';

  @override
  String get skinProfileTextures => 'Senga mos teksturalar';

  @override
  String get skinProfileIngredients => 'Qidirsa bo\'ladigan tarkibiy qismlar';

  @override
  String get skinProfileIngredientsNote =>
      'Bular umumiy misollar. Yangi mahsulotni avval kichik joyda sinab ko\'r.';

  @override
  String get skinProfileNote =>
      'Bu javoblaringga asoslangan yo\'riqnoma, tibbiy ko\'rik emas. Teringdan xavotiring bo\'lsa, dermatologga murojaat qil.';

  @override
  String get skinProfileEmpty =>
      'Teri profilingni ko\'rish uchun avval teri testiga javob ber.';

  @override
  String get skinProfileRetake => 'Testni qayta topshirish';

  @override
  String get authContinueGoogle => 'Google orqali davom etish';

  @override
  String get authContinueApple => 'Apple orqali davom etish';

  @override
  String get authOrEmail => 'yoki email orqali';

  @override
  String get error_auth_social_unavailable =>
      'Bu kirish usuli hali ishlamaydi. Email orqali kir.';

  @override
  String get error_auth_social_email_unverified =>
      'Bu hisobning emaili tasdiqlanmagan. Boshqa hisobni tanla yoki email orqali kir.';

  @override
  String get error_auth_staff_use_password =>
      'Jamoa a’zolari faqat email va parol bilan kiradi.';

  @override
  String get error_auth_blocked =>
      'Bu hisobga kirish yopilgan. Qo‘llab-quvvatlash xizmatiga yoz.';
}
