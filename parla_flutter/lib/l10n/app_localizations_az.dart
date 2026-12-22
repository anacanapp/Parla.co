// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Parla';

  @override
  String get languageTitle => 'Dili seç';

  @override
  String get languageName_az => 'Azərbaycanca';

  @override
  String get languageName_ru => 'Русский';

  @override
  String get languageName_en => 'English';

  @override
  String get continueButton => 'Davam et';

  @override
  String get welcomeTitle => 'Fərdi qulluq bələdçin';

  @override
  String get welcomeBody1 =>
      'Dərin, saçın və bədənin üçün ekspertlərin yoxladığı rutinlər.';

  @override
  String get welcomeBody2 =>
      'Məhsulu skan et və hər tərkib maddəsinin nə etdiyini rəsmi mənbələrlə gör.';

  @override
  String get welcomeBody3 => 'Yuxu, su və hərəkət: kiçik vərdişlər bir yerdə.';

  @override
  String get welcomeStart => 'Başla';

  @override
  String get welcomeBrowse => 'Hesabsız bax';

  @override
  String get welcomeSignIn => 'Artıq hesabım var';

  @override
  String get ageTitle => 'Hansı ildə doğulmusan?';

  @override
  String get ageWhy =>
      'Parla 18 yaş və yuxarı üçündür. Biz yalnız ili saxlayırıq, tam tarixi yox.';

  @override
  String get ageYearLabel => 'Doğum ili';

  @override
  String get ageInvalid => '1900 ilə bu il arasında bir il daxil et.';

  @override
  String get ageBirthdayQuestion => 'Bu il ad günün artıq keçib?';

  @override
  String get yes => 'Bəli';

  @override
  String get no => 'Xeyr';

  @override
  String get underageTitle => 'Parla böyüklər üçündür';

  @override
  String get underageBody =>
      'Parla yalnız 18 yaş və yuxarı şəxslər üçün əlçatandır. Daxil etdiyin heç bir məlumat saxlanılmayıb.';

  @override
  String get close => 'Bağla';

  @override
  String get signInTitle => 'Daxil ol';

  @override
  String get signInBody => 'E-poçtun və parolunla daxil ol.';

  @override
  String get signInFailed => 'Giriş alınmadı. Yenidən cəhd et.';

  @override
  String get signInLegalNote =>
      'Hesab yaratmaqla İstifadə şərtlərini qəbul etmiş olursan. Məlumatlarının necə emal olunduğu Məxfilik siyasətində təsvir olunur.';

  @override
  String get authRegisterTitle => 'Hesab yarat';

  @override
  String get authRegisterBody =>
      'E-poçtunu yaz. Təsdiq üçün kod göndərəcəyik, sonra parol seçəcəksən.';

  @override
  String get authResetTitle => 'Parolu bərpa et';

  @override
  String get authResetBody =>
      'Hesabının e-poçtunu yaz. Kod göndərəcəyik, sonra yeni parol seçəcəksən.';

  @override
  String get authEmail => 'E-poçt';

  @override
  String get authPassword => 'Parol';

  @override
  String get authNewPassword => 'Yeni parol';

  @override
  String get authPasswordRepeat => 'Parolu təkrar yaz';

  @override
  String get authPasswordRule => 'Ən azı 8 simvol';

  @override
  String get authShowPassword => 'Parolu göstər';

  @override
  String get authHidePassword => 'Parolu gizlət';

  @override
  String get authSignIn => 'Daxil ol';

  @override
  String get authForgot => 'Parolu unutmusan?';

  @override
  String get authToRegister => 'Yenisən? Hesab yarat';

  @override
  String get authToLogin => 'Hesabın var? Daxil ol';

  @override
  String get authOldUser =>
      'Əvvəllər kodla daxil olurdun? Parol təyin etmək üçün bir dəfə “Parolu unutmusan?” düyməsinə toxun.';

  @override
  String get authSendCode => 'Kodu göndər';

  @override
  String get authCode => '6 rəqəmli kod';

  @override
  String authCodeSent(String email) {
    return '$email ünvanına kod göndərdik. Kod 15 dəqiqə etibarlıdır.';
  }

  @override
  String get authCodeMissing =>
      'Kod gəlmədi? Spam qovluğuna bax. Bu e-poçtla artıq hesab varsa, daxil ol və ya parolu bərpa et.';

  @override
  String get authCheckCode => 'Davam et';

  @override
  String get authChangeEmail => 'E-poçtu dəyiş';

  @override
  String get authCreateAccount => 'Hesabı yarat';

  @override
  String get authSavePassword => 'Parolu saxla';

  @override
  String get authPasswordSaved => 'Parol saxlanıldı. İndi onunla daxil ol.';

  @override
  String get countryTitle => 'Harada yaşayırsan?';

  @override
  String get countryWhy =>
      'Məlumatların ölkənin regionunda saxlanılır. Parla əvvəlcə Azərbaycanda açılır.';

  @override
  String get countryComingSoon => 'Tezliklə';

  @override
  String get countryName_AZ => 'Azərbaycan';

  @override
  String get countryName_TR => 'Türkiyə';

  @override
  String get countryName_KZ => 'Qazaxıstan';

  @override
  String get countryName_UZ => 'Özbəkistan';

  @override
  String get consentTitle => 'Seçimlərin';

  @override
  String get consentIntro =>
      'Hər razılıq ayrıdır və default olaraq söndürülüb. Tətbiq onlarsız da işləyir. Onları istənilən vaxt Parametrlər → Məxfilik bölməsində dəyişə bilərsən.';

  @override
  String get consentHealthTitle => 'Sağlamlıqla bağlı cavablar';

  @override
  String get consentHealthHint =>
      'Yalnız dəri vəziyyətləri, allergiya, hamiləlik və dərmanlar haqqında könüllü suallar üçün lazımdır.';

  @override
  String get consentAnalyticsTitle => 'İstifadə statistikası';

  @override
  String get consentMarketingTitle => 'E-poçtla yeniliklər və məsləhətlər';

  @override
  String consentVersion(String version) {
    return 'Mətn versiyası: $version';
  }

  @override
  String get guestTitle => 'Məhsul axtarışı';

  @override
  String get guestPlaceholder =>
      'Məhsul axtarışı və skan növbəti versiyada əlavə olunur.';

  @override
  String get errorGeneric => 'Xəta baş verdi. Yenidən cəhd et.';

  @override
  String get error_age_minor =>
      'Parla yalnız 18 yaş və yuxarı şəxslər üçün əlçatandır.';

  @override
  String get error_age_needs_confirmation => 'Ad günü sualına cavab ver.';

  @override
  String get error_age_invalid => 'Düzgün doğum ili daxil et.';

  @override
  String get error_country_closed => 'Parla bu ölkədə hələ açılmayıb.';

  @override
  String get error_language_unsupported => 'Bu dil hələ dəstəklənmir.';

  @override
  String get error_profile_exists => 'Profilin artıq mövcuddur.';

  @override
  String get error_consent_outdated_version =>
      'Razılıq mətni dəyişib. Zəhmət olmasa, yenidən bax.';

  @override
  String get homeGreetingMorning => 'Günaydın!';

  @override
  String get homeGreetingAfternoon => 'Xeyirli gün!';

  @override
  String get homeGreetingEvening => 'Axşamın xeyir!';

  @override
  String get homeTagline => 'Hər gün bir az daha sən.';

  @override
  String get homeProfileButton => 'Profil və məxfilik';

  @override
  String get routineSwitchLabel => 'Rutin seçimi';

  @override
  String get routineMorning => 'Səhər';

  @override
  String get routineEvening => 'Axşam';

  @override
  String get routineMorningTitle => 'Səhər rutini';

  @override
  String get routineEveningTitle => 'Axşam rutini';

  @override
  String get stepStatusDone => 'Tamamdır';

  @override
  String stepMarkDone(String step) {
    return '$step: tamamla';
  }

  @override
  String stepMarkUndone(String step) {
    return '$step: tamamlandı, geri qaytar';
  }

  @override
  String routineDoneHeader(String routine) {
    return '$routine hazırdır';
  }

  @override
  String get routineDoneTitle => 'Bu gün də parladın.';

  @override
  String get routineDoneBody =>
      'Bütün addımlar tamamdır. Növbəti rutində görüşərik.';

  @override
  String get routineRestart => 'Yenidən başla';

  @override
  String get habitsTitle => 'Bu günün vərdişləri';

  @override
  String get habitWater => 'Su';

  @override
  String habitWaterCount(int count, int goal) {
    return '$count / $goal stəkan';
  }

  @override
  String get habitWaterAdd => 'Bir stəkan əlavə et';

  @override
  String get habitWaterRemove => 'Bir stəkan çıx';

  @override
  String get habitSleep => 'Yuxu';

  @override
  String get habitMove => 'Hərəkət';

  @override
  String get habitNoEntry => 'Hələ qeyd yoxdur';

  @override
  String get habitLog => 'Qeyd et';

  @override
  String get navMenuLabel => 'Əsas menyu';

  @override
  String get navToday => 'Bu gün';

  @override
  String get comingSoon => 'Bu bölmə növbəti versiyada əlavə olunur.';

  @override
  String get routineMorningEyebrow => 'SƏHƏR RUTİNİ';

  @override
  String get routineEveningEyebrow => 'AXŞAM RUTİNİ';

  @override
  String get routineStatusStart => 'Başlayaq';

  @override
  String routineStatusLeft(int left) {
    return '$left addım qalıb';
  }

  @override
  String get routineStatusDone => 'Hamısı hazırdır';

  @override
  String routineMinutesLeft(int minutes) {
    return 'Təxminən $minutes dəqiqə';
  }

  @override
  String routineProgressLabel(String routine, int done, int total) {
    return '$routine: $done / $total addım tamamdır';
  }

  @override
  String get quizIntroTitle => 'Gəl tanış olaq.';

  @override
  String get quizIntroBody =>
      'Dərin, saçın və gündəlik ritmin haqqında bir neçə sual. Təxminən 3 dəqiqə çəkir.';

  @override
  String get quizStart => 'Başlayaq';

  @override
  String get quizLater => 'Sonra';

  @override
  String quizProgress(int current, int total) {
    return 'Sual $current / $total';
  }

  @override
  String get quizMultipleHint => 'Bir neçəsini seçə bilərsən';

  @override
  String quizMaxHint(int count) {
    return 'Ən çox $count seç';
  }

  @override
  String get quizNext => 'Növbəti';

  @override
  String get quizBack => 'Geri';

  @override
  String get quizDecline => 'Cavab vermək istəmirəm';

  @override
  String get quizFinish => 'Bitir';

  @override
  String get healthGateTitle => 'Bir neçə həssas sual';

  @override
  String get healthGateBody =>
      'Növbəti suallar dəri diaqnozları, allergiya, hamiləlik və dərmanlar haqqındadır. Onlar rutini təhlükəsiz etməyə kömək edir. Cavabların şifrələnir və yalnız razılığınla saxlanılır.';

  @override
  String get healthGateAgree => 'Razıyam, davam et';

  @override
  String get healthGateSkip => 'Bu bölməni keç';

  @override
  String get healthGateSkipNote => 'Keçsən, rutin daha ehtiyatlı qurulacaq.';

  @override
  String get redFlagTitle => 'Bunu həkimə göstər';

  @override
  String get redFlagBody =>
      'Qeyd etdiyin əlamət həkim müayinəsi tələb edə bilər. Parla diaqnoz qoymur və həkimi əvəz etmir. Dermatoloqa müraciət etməyi tövsiyə edirik.';

  @override
  String get redFlagOk => 'Başa düşdüm';

  @override
  String get redFlagSwelling =>
      'Nəfəs almaq çətinləşirsə və ya şişkinlik sürətlə artırsa, dərhal təcili yardıma zəng et.';

  @override
  String get resultTitle => 'Rutinin hazırdır';

  @override
  String get resultSkin => 'Dəri';

  @override
  String get resultHair => 'Saç';

  @override
  String get resultGoals => 'Narahatlıqlar';

  @override
  String get resultSeeRoutine => 'Rutinimi göstər';

  @override
  String get recheckTitle => 'Cavabın hələ də belədir?';

  @override
  String recheckSkinBody(String answer, int months) {
    return 'Testdə hamiləlik barədə cavabın: «$answer». Bunu $months ay əvvəl qeyd etmişdin; rutinin buna görə qurulur.';
  }

  @override
  String recheckSportBody(String answer, int months) {
    return 'İdman sorğusunda cavabın: «$answer». Bunu $months ay əvvəl qeyd etmişdin; plan buna görə yumşaqdır.';
  }

  @override
  String get recheckYes => 'Bəli, belədir';

  @override
  String get recheckChange => 'Dəyişdi';

  @override
  String get recheckRemove => 'Cavabı sil';

  @override
  String get recheckChooseTitle => 'İndi necədir?';

  @override
  String get recheckSaved => 'Yadda saxlandı.';

  @override
  String get recheckPrivacy =>
      'Cavab şifrəli saxlanılır və yalnız rutinin və planın üçün istifadə olunur. Cavabı silsən, rutin ehtiyatlı qalır.';

  @override
  String get homeFocusTitle => 'Günün fokusu';

  @override
  String get homeFocusSub => 'Rutinin əsasında';

  @override
  String get homeFocusDone =>
      'Bu günün rutini tamamdır. Özünə bir az vaxt ayır.';

  @override
  String get homeFocusOpen => 'Rutini aç';

  @override
  String homeFocusSteps(int done, int total) {
    return '$done / $total addım';
  }

  @override
  String get homePulse => 'Qısa nəbz';

  @override
  String get homeLater => 'Davamı';

  @override
  String get homeQuizTitle => 'Rutinini fərdiləşdirək';

  @override
  String get homeQuizBody => '3 dəqiqəlik test — və rutin sənə uyğunlaşır.';

  @override
  String get homeQuizStart => 'Testə başla';

  @override
  String get homeQuizNewTitle => 'Testə 4 yeni sual əlavə olundu';

  @override
  String get homeQuizNewBody =>
      'Qızarma, ləkə meyli və günəşə reaksiya haqqında. 1 dəqiqə çəkir və rutinini dəqiqləşdirir.';

  @override
  String get homeQuizNewStart => 'Cavabla';

  @override
  String get homeQuizNewLater => 'Sonra';

  @override
  String get error_consent_health_required =>
      'Bu cavablar üçün sağlamlıq razılığı lazımdır.';

  @override
  String get privacyTitle => 'Məxfilik mərkəzi';

  @override
  String get privacyIntro =>
      'Sənin datan, sənin seçimin. Hər hüququn bir toxunuş uzaqlığındadır.';

  @override
  String get profileAccountTitle => 'Hesabın';

  @override
  String get profileAccountNote => 'Ad soruşmuruq · yalnız e-poçt';

  @override
  String get profileEmailLabel => 'E-poçt';

  @override
  String get profileAgeLabel => 'Yaş';

  @override
  String get profileCountryLabel => 'Ölkə';

  @override
  String get profileLanguageLabel => 'Dil';

  @override
  String get privacyConsentsTitle => 'Razılıqlar';

  @override
  String get privacyHealthWithdrawTitle =>
      'Sağlamlıq razılığını geri götürürsən?';

  @override
  String get privacyHealthWithdrawBody =>
      'Sağlamlıq cavabların və öz rutinlərinin serverdəki nüsxəsi dərhal silinəcək, rutin daha ehtiyatlı qurulacaq. Öz rutinlərin bu telefonda qalır. Razılığı sonra yenidən verə bilərsən.';

  @override
  String get privacyWithdraw => 'Geri götür və sil';

  @override
  String get privacyCancel => 'Ləğv et';

  @override
  String get privacyExportTitle => 'Datamı yüklə';

  @override
  String get privacyExportBody =>
      'Parla-nın sənin haqqında saxladığı hər şey, üstəlik bu telefondakı vərdiş qeydləri, öz rutinlərin və gündəliyin, bir faylda. Fayl indi yaradılır və serverlərimizdə saxlanılmır.';

  @override
  String get privacyExportButton => 'Fayl yarat';

  @override
  String get privacyLegalTitle => 'Hüquqi sənədlər';

  @override
  String get privacySignOut => 'Çıxış';

  @override
  String get privacyDeleteTitle => 'Hesabı sil';

  @override
  String get deleteTitle => 'Hesabın silinsin?';

  @override
  String get deleteWhatGoes =>
      'Dərhal silinir: profilin, test və sağlamlıq cavabların, serverdə saxlanan öz rutinlərin, alış siyahın, idman və boşqab qeydlərin (şifrə açarı ilə birlikdə), dəstək yazışmaların və giriş hesabın. Bu telefondakı vərdiş qeydləri, gündəlik və saxlanılan reseptlər də silinir.';

  @override
  String get deleteWhatStays =>
      'E-poçtun və hesabınla əlaqəsi olmadan qalır: razılıq tarixçəsi (3 il) və təhlükəsizlik qeydləri (1 il) sübut kimi, sifarişlərin (varsa) isə mühasibat üçün.';

  @override
  String get deleteExportFirst => 'Əvvəlcə datamı yüklə';

  @override
  String deleteConfirmLabel(String word) {
    return 'Təsdiq üçün $word yaz';
  }

  @override
  String get deleteConfirmWord => 'SİL';

  @override
  String get deleteButton => 'Hesabımı sil';

  @override
  String get deletedTitle => 'Hesabın silindi';

  @override
  String get deletedBody =>
      'Bizimlə olduğun üçün təşəkkür edirik. Hər zaman geri qayıda bilərsən.';

  @override
  String get legalTitle => 'Hüquqi sənədlər';

  @override
  String get legalMedicalTitle => 'Tibbi məsləhət deyil';

  @override
  String get legalMedicalBody =>
      'Parla qulluq bələdçisidir. Diaqnoz qoymur, müalicə etmir və həkimi əvəz etmir. Dəri xəstəlikləri və ya narahatedici əlamətlər üçün dermatoloqa müraciət et.';

  @override
  String get legalPolicyTitle => 'Məxfilik siyasəti və istifadə şərtləri';

  @override
  String get legalPolicyBody =>
      'Bu sənədlər hüquqşünasla hazırlanır və launch-dan əvvəl burada görünəcək.';

  @override
  String get legalPrivacyPolicy => 'Məxfilik siyasəti';

  @override
  String get legalTerms => 'İstifadə şərtləri';

  @override
  String get legalConsentsTitle => 'Razılıq mətnləri';

  @override
  String get habitEdit => 'Dəyiş';

  @override
  String get habitSleepSheetTitle => 'Ötən gecə nə qədər yatdın?';

  @override
  String get habitMoveSheetTitle => 'Bu gün nə qədər hərəkət etdin?';

  @override
  String habitSleepHours(String hours) {
    return '$hours saat';
  }

  @override
  String habitMoveMinutes(int minutes) {
    return '$minutes dəq';
  }

  @override
  String get habitLess => 'Azalt';

  @override
  String get habitMore => 'Artır';

  @override
  String get habitSave => 'Yadda saxla';

  @override
  String get habitClearEntry => 'Qeydi sil';

  @override
  String get habitsScreenTitle => 'Rutin';

  @override
  String get habitsScreenIntro => 'Kiçik addımlar, öz tempinlə.';

  @override
  String get habitsToday => 'Bu gün';

  @override
  String get habitsWeekTitle => 'Son 7 gün';

  @override
  String get habitsWeekCare => 'Rutinə vaxt ayırdığın günlər';

  @override
  String habitsWeekCareValue(int days) {
    return '7 gündən $days';
  }

  @override
  String get habitsWeekNone => 'Hələ qeyd yoxdur';

  @override
  String habitsWeekWaterValue(String glasses) {
    return 'Gündə orta hesabla $glasses stəkan';
  }

  @override
  String habitsWeekSleepValue(String hours, int nights) {
    return 'Orta hesabla $hours saat, $nights gecə qeyd olunub';
  }

  @override
  String habitsWeekMoveValue(int minutes, int days) {
    return 'Cəmi $minutes dəq, $days gün';
  }

  @override
  String get habitsPrivacyNote =>
      'Vərdiş qeydlərin yalnız bu telefonda saxlanılır və serverə göndərilmir. 90 gündən köhnə qeydlər avtomatik silinir.';

  @override
  String get privacyHabitsTitle => 'Bu telefondakı vərdiş qeydləri';

  @override
  String get privacyHabitsBody =>
      'Su, yuxu, hərəkət və rutin qeydləri yalnız bu telefonda saxlanılır. Onları istənilən vaxt silə bilərsən.';

  @override
  String get privacyHabitsDelete => 'Qeydləri sil';

  @override
  String get privacyHabitsDeleteTitle => 'Vərdiş qeydləri silinsin?';

  @override
  String get privacyHabitsDeleteBody =>
      'Bu telefondakı bütün su, yuxu, hərəkət və rutin qeydlərin silinəcək. Bunu geri qaytarmaq olmur.';

  @override
  String get privacyHabitsDeleted => 'Vərdiş qeydləri silindi.';

  @override
  String get remindersTitle => 'Xatırlatmalar';

  @override
  String get remindersIntro =>
      'Bildirişləri telefonun özü göstərir, heç nə serverə göndərilmir. İstədiyin vaxt söndürə bilərsən.';

  @override
  String get remindersOpen => 'Ayarla';

  @override
  String get remindersSummaryOff => 'Hamısı söndürülüb';

  @override
  String remindersSummaryOn(int count) {
    return 'Aktiv: $count';
  }

  @override
  String get reminderMorningTitle => 'Səhər rutini';

  @override
  String get reminderEveningTitle => 'Axşam rutini';

  @override
  String get reminderSleepTitle => 'Yuxu qeydi';

  @override
  String get reminderMorningBody => 'Səhər rutini vaxtıdır.';

  @override
  String get reminderEveningBody => 'Axşam rutini vaxtıdır.';

  @override
  String get reminderSleepBody => 'Keçən gecəni qeyd etmək istəyirsən?';

  @override
  String reminderAt(String time) {
    return 'Saat $time';
  }

  @override
  String get reminderChangeTime => 'Vaxtı dəyiş';

  @override
  String get reminderTimeSheetTitle => 'Nə vaxt xatırladaq?';

  @override
  String get reminderPermissionDenied =>
      'Bildiriş icazəsi verilməyib. Onu telefonun ayarlarında aça bilərsən.';

  @override
  String get remindersNote =>
      'Mətnlər neytraldır və kilid ekranında sağlamlıq məlumatı göstərmir. Bildiriş bir neçə dəqiqə gec gələ bilər.';

  @override
  String get productsTitle => 'Məhsul yoxla';

  @override
  String get productsIntro =>
      'Məhsulun adını və ya brendini yaz və tərkibinə bax.';

  @override
  String get productsSearchLabel => 'Məhsul adı və ya brend';

  @override
  String get productsSearchButton => 'Axtar';

  @override
  String get productsQueryTooShort => 'Ən azı 2 hərf yaz.';

  @override
  String get productsNotFoundTitle => 'Heç nə tapılmadı';

  @override
  String get productsNotFoundBody =>
      'Başqa yazılışla və ya brend adı ilə yoxla. Bazada hələ hər məhsul yoxdur.';

  @override
  String get productsSourceObf => 'Open Beauty Facts';

  @override
  String get productsSourceParla => 'Parla kataloqu';

  @override
  String get error_product_query_invalid => 'Axtarış 2–80 simvol olmalıdır.';

  @override
  String get error_product_source_unavailable =>
      'Məhsul bazası hazırda cavab vermir. Bir az sonra yenidən cəhd et.';

  @override
  String get productIngredientsTitle => 'Tərkib';

  @override
  String get productNoIngredients =>
      'Bu məhsul üçün tərkib siyahısı yoxdur. Qutudakı siyahıya bax.';

  @override
  String productIngredientCount(int count) {
    return '$count tərkib maddəsi';
  }

  @override
  String productListedCount(int count) {
    return '$count maddə üçün AB qeydi var';
  }

  @override
  String get productStatusesMissing =>
      'Tərkib statusları hələ yüklənməyib. Hazırda yalnız tərkib siyahısı göstərilir.';

  @override
  String get productDataNotice =>
      'Tərkib siyahısı icma bazasından gəlir və səhvlər ola bilər. Qutudakı siyahı ilə müqayisə et.';

  @override
  String productLegalNotice(String date) {
    return 'Statuslar AB-nin 1223/2009 saylı Reqlamentinin əlavələrinə əsaslanır (CosIng, $date). Adlar avtomatik uyğunlaşdırılır. Bu, Azərbaycan qaydası deyil və məhsulun təhlükəsizliyi barədə qiymətləndirmə deyil.';
  }

  @override
  String get productAttribution =>
      'Məhsul datası: Open Beauty Facts, ODbL lisenziyası ilə.';

  @override
  String get annexIIShort => 'AB: qadağan olunmuş maddələr siyahısında';

  @override
  String get annexIIIShort => 'AB: məhdudiyyətlərlə icazəlidir';

  @override
  String get annexIVShort => 'AB: icazəli rəngləndirici';

  @override
  String get annexVShort => 'AB: icazəli konservant';

  @override
  String get annexVIShort => 'AB: icazəli UV filtr';

  @override
  String annexEntry(String annex, String reference) {
    return 'Əlavə $annex, sıra № $reference';
  }

  @override
  String get annexConditionsLabel =>
      'Rəsmi şərtlər (CosIng-dən olduğu kimi, ingiliscə)';

  @override
  String get ingredientNoEntry => 'AB əlavələrində ayrıca qeyd tapılmadı';

  @override
  String ingredientSheetSource(String date) {
    return 'Mənbə: CosIng, $date';
  }

  @override
  String get ingredientDetailsHint => 'Ətraflı';

  @override
  String get navRoutine => 'Rutin';

  @override
  String get navCheck => 'Yoxla';

  @override
  String get navSport => 'İdman';

  @override
  String get navDiscover => 'Kəşf et';

  @override
  String get navProfile => 'Profil';

  @override
  String get sportTitle => 'İdman';

  @override
  String get discoverTitle => 'Kəşf et';

  @override
  String get discoverBlogs => 'Bloqlar';

  @override
  String get discoverBlogsHint => 'Qulluq, gözəllik, moda';

  @override
  String get discoverExperts => 'Mütəxəssislər';

  @override
  String get discoverExpertsHint => 'Dermatoloq, kosmetoloq';

  @override
  String get discoverNutrition => 'Qidalanma';

  @override
  String get discoverNutritionHint => 'Gündəlik boşqab və reseptlər';

  @override
  String get discoverShopping => 'Alış siyahısı';

  @override
  String get discoverShoppingHint => 'Lazım olanları qeyd et';

  @override
  String get discoverShop => 'Mağaza';

  @override
  String get discoverShopHint => 'Rutinindəki məhsullar';

  @override
  String get soonBadge => 'Tezliklə';

  @override
  String get onboardingStepAbout => 'Tanışlıq';

  @override
  String get onboardingStepAccount => 'Hesab';

  @override
  String get onboardingStepCountry => 'Ölkə';

  @override
  String get onboardingStepPrivacy => 'Məxfilik';

  @override
  String get routineAreaFace => 'Üz';

  @override
  String get routineAreaHair => 'Saç';

  @override
  String get routineAreaBody => 'Bədən';

  @override
  String get routineSlotMorning => 'Səhər';

  @override
  String get routineSlotEvening => 'Axşam';

  @override
  String get routineSlotWeekly => 'Həftəlik';

  @override
  String get routineWeeklyHint =>
      'Həftədə bir dəfə. İşarələr bazar ertəsi yenilənir.';

  @override
  String get routineSlotEmpty => 'Bu vaxt üçün addım yoxdur.';

  @override
  String get routineOwnButton => 'Öz rutinin';

  @override
  String get routineOwnSection => 'Öz rutinlərin';

  @override
  String get routineOwnEmpty => 'Öz rutinini yaradıb burada izləyə bilərsən.';

  @override
  String get routineOwnEveryDay => 'Hər gün';

  @override
  String routineOwnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count addım',
      one: '1 addım',
    );
    return '$_temp0';
  }

  @override
  String routineOwnEdit(String name) {
    return 'Dəyiş: $name';
  }

  @override
  String get routineDayHabits => 'Gün ərzində';

  @override
  String get builderTitleNew => 'Öz rutinini yarat';

  @override
  String get builderTitleEdit => 'Rutini dəyiş';

  @override
  String get builderName => 'Adı';

  @override
  String get builderNameHint => 'Məs. Bazar günü spa';

  @override
  String get builderArea => 'Bölmə';

  @override
  String get builderWhen => 'Nə vaxt';

  @override
  String get builderEveryDay => 'Hər gün';

  @override
  String get builderOnceWeek => 'Həftədə bir dəfə';

  @override
  String get builderSteps => 'Addımlar';

  @override
  String get builderStepHint => 'Yeni addım';

  @override
  String get builderAddStep => 'Əlavə et';

  @override
  String get builderSuggestions => 'Hazır addımlardan seç';

  @override
  String builderMoveUp(String step) {
    return 'Yuxarı: $step';
  }

  @override
  String builderMoveDown(String step) {
    return 'Aşağı: $step';
  }

  @override
  String builderRemoveStep(String step) {
    return 'Sil: $step';
  }

  @override
  String get builderSave => 'Yadda saxla';

  @override
  String get builderDelete => 'Rutini sil';

  @override
  String get builderDeleteConfirm => 'Bu rutin silinsin?';

  @override
  String get builderDeleteYes => 'Sil';

  @override
  String get builderCancel => 'Ləğv et';

  @override
  String get builderNeedName => 'Rutinə ad ver.';

  @override
  String get builderNeedStep => 'Ən azı bir addım əlavə et.';

  @override
  String builderLimit(int count) {
    return 'Ən çox $count addım.';
  }

  @override
  String get todayRoutinesTitle => 'Bu günün rutinləri';

  @override
  String get todayRoutinesAll => 'Hamısı';

  @override
  String get todayRoutinesNone => 'Bu gün üçün başqa rutin yoxdur.';

  @override
  String get builderPrivacySynced =>
      'Öz rutinlərin serverdə şifrəli saxlanılır, bu telefonda isə oflayn üçün nüsxəsi qalır.';

  @override
  String get builderPrivacyDevice =>
      'Öz rutinlərin hələlik yalnız bu telefonda saxlanılır. Yenilənmiş sağlamlıq razılığı ilə serverdə şifrəli saxlanılacaq.';

  @override
  String get checkPrefsTitle => 'Sənin seçimlərin';

  @override
  String get checkPrefsEdit => 'Dəyiş';

  @override
  String get checkPrefsEmpty =>
      'Sənin üçün vacib olanı seç, tərkibi seçimlərinlə tutuşduraq.';

  @override
  String get checkPrefsAdd => 'Seçim əlavə et';

  @override
  String get checkPrefsSheetTitle => 'Sənin üçün nə vacibdir?';

  @override
  String get checkPrefsSave => 'Yadda saxla';

  @override
  String get checkBarcodeSoon => 'Barkod skaneri · tezliklə';

  @override
  String get checkRecentTitle => 'Son yoxlanılanlar';

  @override
  String get checkRecentClear => 'Təmizlə';

  @override
  String get resultPrefsTitle => 'Sənin seçimlərinlə';

  @override
  String resultPrefsSummary(int fits, int count) {
    return 'Seçimlərindən $fits / $count uyğundur';
  }

  @override
  String get resultPrefFits => 'Uyğundur';

  @override
  String resultPrefContains(String names) {
    return 'Tərkibdə var: $names';
  }

  @override
  String get resultPrefVeganFits => 'Tanınan heyvan mənşəli maddə tapılmadı';

  @override
  String get resultPrefUnknown =>
      'Tərkib siyahısı olmadığı üçün yoxlamaq olmur';

  @override
  String get resultPrefsNone =>
      'Seçimlərini əlavə et ki, tərkibi onlarla tutuşduraq.';

  @override
  String get resultPrefsNote =>
      'Parla məhsulları qiymətləndirmir və bal vermir. Uyğunluq yalnız sənin seçimlərinə və tərkib siyahısına əsaslanır.';

  @override
  String get resultAddToList => 'Alış siyahısına';

  @override
  String get resultInList => 'Siyahıdadır';

  @override
  String get resultAdded => 'Alış siyahısına əlavə olundu.';

  @override
  String shoppingCount(int bought, int total) {
    return '$bought / $total alındı';
  }

  @override
  String get shoppingNewHint => 'Yeni məhsul';

  @override
  String get shoppingAdd => 'Əlavə et';

  @override
  String get shoppingEmpty => 'Siyahı boşdur. Lazım olanları burada qeyd et.';

  @override
  String get shoppingAreaOther => 'Digər';

  @override
  String get shoppingFromCheck => 'Yoxla bölməsindən';

  @override
  String shoppingRemove(String title) {
    return 'Sil: $title';
  }

  @override
  String get shoppingRemoveBought => 'Alınanları sil';

  @override
  String shoppingFull(int count) {
    return 'Siyahıda ən çox $count məhsul ola bilər.';
  }

  @override
  String get careListSynced =>
      'Seçimlərin və alış siyahın serverdə şifrəli saxlanılır, bu telefonda isə oflayn üçün nüsxəsi qalır.';

  @override
  String get careListDevice =>
      'Seçimlərin və alış siyahın hələlik yalnız bu telefonda saxlanılır. Yenilənmiş sağlamlıq razılığı ilə serverdə şifrəli saxlanılacaq.';

  @override
  String get shopTitle => 'Parla Mağaza';

  @override
  String get shopBody =>
      'Rutinindəki məhsullar, bir toxunuşla. Alış siyahını birbaşa sifariş edə, seçimlərinə uyğun məhsulları tapa biləcəksən.';

  @override
  String get shopSoonCard => 'Parla Mağaza';

  @override
  String get shopSoonCardBody => 'Partnyorların məhsullarına bax';

  @override
  String get shopOpenList => 'Alış siyahıma bax';

  @override
  String get shopIntro =>
      'Partnyorların məhsulları. Alış partnyorun saytında olur; Parla sənin haqqında heç nə ötürmür.';

  @override
  String get shopAll => 'Hamısı';

  @override
  String get shopCategoryFace => 'Üz';

  @override
  String get shopCategoryHair => 'Saç';

  @override
  String get shopCategoryBody => 'Bədən';

  @override
  String get shopCategoryMakeup => 'Makiyaj';

  @override
  String get shopCategoryOther => 'Digər';

  @override
  String shopPrice(String price) {
    return '$price ₼';
  }

  @override
  String get shopVisitPartner => 'Partnyorun saytına keç';

  @override
  String get shopPriceNote =>
      'Qiymət və mövcudluq partnyorun saytında dəyişə bilər. Almazdan əvvəl tərkibi yoxla; dəridə problem varsa, həkimlə məsləhətləş.';

  @override
  String get shopEmpty => 'Hələ məhsul yoxdur. Tezliklə burada olacaq.';

  @override
  String get shopMyOrders => 'Sifarişlərim';

  @override
  String get shopBuy => 'Al';

  @override
  String get shopBuyTitle => 'Sifarişi təsdiqlə';

  @override
  String shopBuyBody(String product, String price, String seller) {
    return '$product: $price. $seller Ödəniş Epoint səhifəsində olur; kart məlumatın Parla-ya gəlmir.';
  }

  @override
  String get shopSellerParla => 'Satıcı: Parla.';

  @override
  String shopSellerBrand(String brand) {
    return 'Satıcı: $brand, ödənişi Parla qəbul edir.';
  }

  @override
  String get shopBuyGo => 'Ödənişə keç';

  @override
  String get shopBuyError =>
      'Ödəniş səhifəsi açılmadı. Bir az sonra yenidən cəhd et.';

  @override
  String get shopTooMany =>
      'Son bir saatda çox sifariş başladın. Bir az sonra yenidən cəhd et.';

  @override
  String get shopOrdersEmpty => 'Hələ sifarişin yoxdur.';

  @override
  String shopOrderMeta(String number, String date, int quantity) {
    return '$number · $date · $quantity əd.';
  }

  @override
  String get shopOrderCreated => 'Ödəniş gözlənilir';

  @override
  String get shopOrderPaid => 'Ödənilib';

  @override
  String get shopOrderFailed => 'Ödəniş alınmadı';

  @override
  String get shopOrderShipped => 'Göndərilib';

  @override
  String get shopOrderDelivered => 'Çatdırılıb';

  @override
  String get shopOrderCancelled => 'Ləğv edilib';

  @override
  String get shopOrderRefunded => 'Pul qaytarılıb';

  @override
  String get sportIntroTitle => 'Sənə uyğun idman planı';

  @override
  String get sportIntroBody =>
      'Bir neçə sual: məqsəd, bölgələr, sevdiyin məşqlər. Sonra həftəlik plan, set və təkrar sayı, taymer. Musiqi öz tətbiqindən çalır.';

  @override
  String get sportStart => 'Başla';

  @override
  String get sportNext => 'Davam';

  @override
  String get sportNeedOne => 'Ən azı birini seç.';

  @override
  String get sportQGoals => 'Məqsədin nədir?';

  @override
  String get sportQGoalsHint => '2-yə qədər seç';

  @override
  String get sportGoalTone => 'Tonus və sıxlıq';

  @override
  String get sportGoalMuscle => 'Əzələ kütləsi artırmaq';

  @override
  String get sportGoalFlexibility => 'Elastiklik';

  @override
  String get sportGoalPosture => 'Duruş';

  @override
  String get sportGoalEndurance => 'Dözümlülük';

  @override
  String get sportGoalRelax => 'Stresdən rahatlama';

  @override
  String get sportQAreas => 'Hansı bölgələrə fokuslanaq?';

  @override
  String get sportAreasNote =>
      'Bir bölgədən yağ yandırmaq mümkün deyil. Bu hərəkətlər həmin əzələləri gücləndirir və tonus verir.';

  @override
  String get sportAreaArms => 'Qollar';

  @override
  String get sportAreaLegs => 'Ayaqlar';

  @override
  String get sportAreaCore => 'Qarın və kor';

  @override
  String get sportAreaGlutes => 'Omba';

  @override
  String get sportAreaBack => 'Kürək';

  @override
  String get sportAreaFull => 'Bütün bədən';

  @override
  String get sportQTypes => 'Hansı məşqləri istəyirsən?';

  @override
  String get sportTypeFitness => 'Fitnes';

  @override
  String get sportTypePilates => 'Pilates';

  @override
  String get sportTypeWallPilates => 'Divar pilatesi';

  @override
  String get sportTypeStretching => 'Stretching';

  @override
  String get sportTypeCardio => 'Yüngül kardio';

  @override
  String get sportTypeFaceYoga => 'Üz yoqası';

  @override
  String get sportTypeYoga => 'Yoqa';

  @override
  String get sportYogaMorning => 'Səhər axını';

  @override
  String get sportYogaEvening => 'Axşam sakitliyi';

  @override
  String get sportYogaStretch => 'Dartma və rahatlama';

  @override
  String sportSessionCardBody(int count, int minutes) {
    return '$count hərəkət · təxminən $minutes dəq';
  }

  @override
  String get sportYogaSafetyTitle => 'Başlamazdan əvvəl';

  @override
  String get sportYogaSafetyBody =>
      'Yavaş hərəkət et, nəfəsini saxlama, ağrı olarsa dayan. Hamiləlikdə, yüksək qan təzyiqində, bel, diz və ya bilək zədəsində əvvəlcə həkimə müraciət et. Sorğuda zədə və ya hamiləlik qeyd etmisənsə, sənə uyğun olmayan duruşlar seansdan çıxarılır.';

  @override
  String sportFaceYogaCardBody(int minutes) {
    return '12 hərəkət · təxminən $minutes dəq. Güzgü önündə, istənilən vaxt.';
  }

  @override
  String get sportFaceYogaSafetyTitle => 'Başlamazdan əvvəl';

  @override
  String get sportFaceYogaSafetyBody =>
      'Əllərini yu, dəriyə yalnız yüngül toxun, dərini dartma. Ağrı və ya narahatlıq olarsa, dayandır. Yaxın vaxtlarda kosmetik prosedura (botoks, filler) keçmisənsə, çənə oynağında və ya dəridə problem varsa, əvvəlcə həkimə müraciət et.';

  @override
  String get sportQLevel => 'Səviyyən necədir?';

  @override
  String get sportLevelBeginner => 'Yeni başlayıram';

  @override
  String get sportLevelIntermediate => 'Orta';

  @override
  String get sportLevelAdvanced => 'Təcrübəli';

  @override
  String get sportQSchedule => 'Nə qədər vaxtın var?';

  @override
  String get sportDaysLabel => 'Həftədə neçə gün';

  @override
  String get sportMinutesLabel => 'Bir məşq';

  @override
  String sportDays(int count) {
    return '$count gün';
  }

  @override
  String sportMinutes(int count) {
    return '$count dəq';
  }

  @override
  String get sportDumbbells => 'Evdə hantelim var';

  @override
  String get sportQSafety => 'Təhlükəsizlik üçün';

  @override
  String get sportSafetyIntro =>
      'Bu cavablar yalnız sənə uyğun olmayan hərəkətləri plandan çıxarmaq üçündür.';

  @override
  String get sportPregnancyLabel => 'Hamiləlik';

  @override
  String get sportPregNo => 'Yox';

  @override
  String get sportPregPregnant => 'Hamiləyəm';

  @override
  String get sportPregPostpartum => 'Son 6 ayda doğmuşam';

  @override
  String get sportInjuriesLabel => 'Ağrı və ya zədə';

  @override
  String get sportInjKnee => 'Diz';

  @override
  String get sportInjBack => 'Bel';

  @override
  String get sportInjShoulder => 'Çiyin';

  @override
  String get sportInjWrist => 'Bilək';

  @override
  String get sportDoctorLimit =>
      'Həkim idmanı məhdudlaşdırıb və ya əvvəlcə soruşmağı deyib';

  @override
  String get sportBuildPlan => 'Planı qur';

  @override
  String get sportWeekTitle => 'Bu həftə';

  @override
  String sportWeekProgress(int done, int total) {
    return '$done / $total məşq';
  }

  @override
  String sportWorkoutTitle(int number) {
    return 'Məşq $number';
  }

  @override
  String get sportWorkoutName_w6 => 'Yüngül dartınma';

  @override
  String get sportWorkoutName_w7 => 'Həftənin finalı';

  @override
  String get sportWorkoutName_p6 => 'Yumşaq axın';

  @override
  String get sportWorkoutName_p7 => 'Mərkəz finalı';

  @override
  String get sportWorkoutName_v6 => 'Divarda rahatlıq';

  @override
  String get sportWorkoutName_v7 => 'Divar finalı';

  @override
  String get sportEveryDay => 'Hər gün';

  @override
  String get sportWeekdaysLabel => 'Hansı günlər?';

  @override
  String sportWeekdaysHint(int count) {
    return '$count gün seç. Aradakı günlər istirahətdir.';
  }

  @override
  String get sportEveryDayNote =>
      'Hər gün: həftədə iki gün yüngül dartınma olur ki, əzələlər bərpa olunsun.';

  @override
  String sportWeekday(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '1': 'B.e',
        '2': 'Ç.a',
        '3': 'Ç',
        '4': 'C.a',
        '5': 'C',
        '6': 'Ş',
        'other': 'B',
      },
    );
    return '$_temp0';
  }

  @override
  String sportPickWeekdays(int count) {
    return 'Düz $count gün seç.';
  }

  @override
  String get sportMonthTitle => 'Aylıq plan';

  @override
  String sportMonthProgress(int day, int week) {
    return 'Gün $day / 28 · Həftə $week';
  }

  @override
  String get sportLegendDone => 'edildi';

  @override
  String get sportLegendWorkout => 'məşq';

  @override
  String get sportLegendRest => 'istirahət';

  @override
  String get sportToday => 'Bu gün';

  @override
  String get sportRestToday => 'Bu gün istirahət günüdür';

  @override
  String sportNextOn(String when) {
    return 'Növbəti məşq: $when';
  }

  @override
  String sportWeekBadge(int week) {
    return 'Həftə $week';
  }

  @override
  String get sportRecoveryWeek => 'Bərpa həftəsi';

  @override
  String sportCardMeta(int minutes, int moves) {
    return '$minutes dəq · $moves hərəkət';
  }

  @override
  String get sportMonthDoneTitle => 'Ay tamamlandı';

  @override
  String sportMonthDoneBody(int done) {
    return '$done məşq edildi. Növbəti aydan əvvəl cavablarını və səviyyəni yoxlayaq.';
  }

  @override
  String get sportNewMonth => 'Növbəti ay';

  @override
  String sportMonthCalendar(int done, int left) {
    return 'Ay təqvimi: $done məşq edildi, $left qaldı';
  }

  @override
  String get sportWorkoutName_w1 => 'Güclü start';

  @override
  String get sportWorkoutName_w2 => 'Ayaq günü';

  @override
  String get sportWorkoutName_w3 => 'Tam bədən';

  @override
  String get sportWorkoutName_w4 => 'Enerji dalğası';

  @override
  String get sportWorkoutName_w5 => 'Güc və tarazlıq';

  @override
  String get sportWorkoutName_p1 => 'Mərkəz oyanışı';

  @override
  String get sportWorkoutName_p2 => 'Yumşaq axın';

  @override
  String get sportWorkoutName_p3 => 'Duruş və nəfəs';

  @override
  String get sportWorkoutName_p4 => 'Uzun xətlər';

  @override
  String get sportWorkoutName_p5 => 'Sakit güc';

  @override
  String get sportWorkoutName_v1 => 'Divarla tanışlıq';

  @override
  String get sportWorkoutName_v2 => 'Divar dəstəyi';

  @override
  String get sportWorkoutName_v3 => 'Divarda axın';

  @override
  String get sportWorkoutName_v4 => 'Divar ritmi';

  @override
  String get sportWorkoutName_v5 => 'Divar balansı';

  @override
  String sportWorkoutMeta(String type, int minutes) {
    return '$type · ~$minutes dəq';
  }

  @override
  String get sportDone => 'Edildi';

  @override
  String get sportNextLabel => 'Növbəti';

  @override
  String get sportEditAnswers => 'Sorğunu yenilə';

  @override
  String get sportBlockedTitle => 'Əvvəlcə həkiminlə danış';

  @override
  String get sportBlockedBody =>
      'Həkim idmanı məhdudlaşdırıbsa, plan qurmuruq. İcazə alanda sorğunu yenilə.';

  @override
  String get sportGentleNote =>
      'Hamiləlik və doğuşdan sonrakı dövr üçün yüngül plan. Başlamazdan əvvəl həkimindən soruş.';

  @override
  String get sportDraftNote =>
      'Hərəkətlər və saylar hələ məşqçi tərəfindən yoxlanılmayıb. Ağrı hiss etsən, dayan.';

  @override
  String get sportAllDone => 'Bu həftənin bütün məşqləri edildi.';

  @override
  String sportSetsReps(int sets, int reps) {
    return '$sets × $reps təkrar';
  }

  @override
  String sportSetsSeconds(int sets, int seconds) {
    return '$sets × $seconds san';
  }

  @override
  String sportRestSeconds(int seconds) {
    return 'İstirahət $seconds san';
  }

  @override
  String get sportStartWorkout => 'Məşqə başla';

  @override
  String get sportMusicNote =>
      'Videoların öz musiqisi var, onu düymə ilə bağlaya bilərsən. Parla siqnal da verir.';

  @override
  String get sportVideoSoundOn => 'Video səsi açıqdır';

  @override
  String get sportVideoSoundOff => 'Video səsi bağlıdır';

  @override
  String get sportSoundOn => 'Siqnal səsi açıqdır';

  @override
  String get sportSoundOff => 'Siqnal səsi bağlıdır, yalnız vibrasiya';

  @override
  String sportSetOf(int set, int sets) {
    return 'Set $set / $sets';
  }

  @override
  String sportRepsNow(int reps) {
    return '$reps təkrar';
  }

  @override
  String get sportPause => 'Fasilə';

  @override
  String get sportResume => 'Davam';

  @override
  String get sportResting => 'İstirahət';

  @override
  String sportNextUp(String name) {
    return 'Sonra: $name';
  }

  @override
  String sportExerciseOf(int index, int total) {
    return 'Hərəkət $index / $total';
  }

  @override
  String get sportFinishedTitle => 'Məşq bitdi';

  @override
  String sportFinishedBody(int minutes) {
    return '$minutes dəqiqə hərəkət bu günün qeydinə əlavə olundu.';
  }

  @override
  String get sportBackToPlan => 'Plana qayıt';

  @override
  String get sportQuit => 'Məşqi dayandır';

  @override
  String get sportGetReady => 'Hazır ol';

  @override
  String get sportPrevious => 'Əvvəlki hərəkət';

  @override
  String get sportNextMove => 'Növbəti';

  @override
  String get sportStopTitle => 'Məşqi dayandıraq?';

  @override
  String get sportStopBody => 'Bu məşq edilmiş kimi qeyd olunmayacaq.';

  @override
  String get sportStopConfirm => 'Dayandır';

  @override
  String get sportKeepGoing => 'Davam et';

  @override
  String sportRepPace(int seconds) {
    return 'Hər təkrar təxminən $seconds san. Tez bitirsən, “Növbəti”ni bas.';
  }

  @override
  String get sportPrivacySynced =>
      'İdman cavabların serverdə şifrəli saxlanılır, bu telefonda isə oflayn üçün nüsxəsi qalır.';

  @override
  String get sportPrivacyDevice =>
      'İdman cavabların hələlik yalnız bu telefonda saxlanılır. Yenilənmiş sağlamlıq razılığı ilə serverdə şifrəli saxlanılacaq.';

  @override
  String get discoverLatest => 'Yeni yazılar';

  @override
  String get discoverAll => 'Hamısı';

  @override
  String get expertSample => 'Nümunə';

  @override
  String get expertSampleNote =>
      'Bu nümunə profildir, əlaqə məlumatları işləmir.';

  @override
  String get discoverJournal => 'Gündəlik';

  @override
  String get discoverJournalHint => 'Yalnız sənin üçün, bu telefonda';

  @override
  String get journalIntro =>
      'Günün haqqında yaz. Yazılar yalnız bu telefonda, şifrəli saxlanılır; Parla komandası onları görmür. Telefonu dəyişəndə və ya tətbiqi siləndə itir. Saxlamaq üçün: Profil → Datamı yüklə.';

  @override
  String get journalNew => 'Yeni yazı';

  @override
  String get journalEmpty => 'Hələ yazı yoxdur.';

  @override
  String get journalHint => 'Bu gün necə keçdi?';

  @override
  String get journalEntryTitle => 'Yazı';

  @override
  String get journalSave => 'Yadda saxla';

  @override
  String get journalDelete => 'Sil';

  @override
  String get journalDeleteTitle => 'Bu yazı silinsin?';

  @override
  String get journalDeleteBody => 'Geri qaytarmaq olmayacaq.';

  @override
  String get journalFull =>
      'Gündəlik doludur. Yeni yazı üçün köhnələrdən birini sil.';

  @override
  String get discoverSportHint => 'Həftəlik planın';

  @override
  String discoverArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yazı',
    );
    return '$_temp0';
  }

  @override
  String discoverRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resept',
    );
    return '$_temp0';
  }

  @override
  String get contentEmpty => 'Hələ yazı yoxdur. Tezliklə burada olacaq.';

  @override
  String get contentOffline =>
      'İnternet yoxdur, son yüklənmiş nüsxə göstərilir.';

  @override
  String blogMeta(String category, int minutes) {
    return '$category · $minutes dəq';
  }

  @override
  String blogReviewed(String date) {
    return 'Mütəxəssis yoxlayıb · $date';
  }

  @override
  String get blogTips => 'Qısa addımlar';

  @override
  String get catCare => 'Qulluq';

  @override
  String get catBeauty => 'Gözəllik';

  @override
  String get catFashion => 'Moda';

  @override
  String get catHair => 'Saç';

  @override
  String get specDermatologist => 'Dermatoloq';

  @override
  String get specCosmetologist => 'Kosmetoloq';

  @override
  String get specTrainer => 'Məşqçi';

  @override
  String get specDietitian => 'Dietoloq';

  @override
  String get specTrichologist => 'Trixoloq';

  @override
  String get specColorist => 'Kolorist';

  @override
  String expertYears(int years) {
    return '$years il təcrübə';
  }

  @override
  String get expertCall => 'Zəng et';

  @override
  String get expertWhatsapp => 'WhatsApp';

  @override
  String get expertInstagram => 'Instagram';

  @override
  String get expertsNote =>
      'Parla mütəxəssisləri yalnız tanış edir, onların xidmətlərinə görə məsuliyyət daşımır. Əlaqə tətbiqdən kənarda, birbaşa mütəxəssislə qurulur; Parla söhbəti görmür.';

  @override
  String get nutritionHero => 'Gözəllik boşqabdan başlayır';

  @override
  String get nutritionPlate => 'Bu günün boşqabı';

  @override
  String nutritionPlateCount(int count, int total) {
    return '$count / $total qrup';
  }

  @override
  String get groupVegetables => 'Tərəvəz';

  @override
  String get groupFruit => 'Meyvə';

  @override
  String get groupProtein => 'Protein';

  @override
  String get groupWholeGrain => 'Tam taxıl';

  @override
  String get groupHealthyFat => 'Sağlam yağ';

  @override
  String get groupDairy => 'Süd məhsulu';

  @override
  String nutritionWater(int count, int goal) {
    return 'Su: $count / $goal stəkan';
  }

  @override
  String get nutritionNoCalories =>
      'Boşqabda kalori saymırıq. Sadəcə müxtəliflik: hər gün rəngli boşqab.';

  @override
  String get nutritionTip => 'Günün məsləhəti';

  @override
  String get nutritionRecipes => 'Gözəllik reseptləri';

  @override
  String get nutritionDisclaimer =>
      'Ümumi məlumatdır, pəhriz və ya tibbi tövsiyə deyil. Xüsusi qidalanma ehtiyacın varsa, dietoloqla məsləhətləş.';

  @override
  String get nutritionPrivacySynced =>
      'Boşqab qeydlərin serverdə şifrəli saxlanılır, bu telefonda isə oflayn üçün nüsxəsi qalır.';

  @override
  String get nutritionPrivacyDevice =>
      'Boşqab qeydlərin hələlik yalnız bu telefonda saxlanılır. Yenilənmiş sağlamlıq razılığı ilə serverdə şifrəli saxlanılacaq.';

  @override
  String get mealBreakfast => 'Səhər yeməyi';

  @override
  String get mealLunch => 'Nahar';

  @override
  String get mealDinner => 'Şam yeməyi';

  @override
  String get mealSnack => 'Qəlyanaltı';

  @override
  String recipeMeta(String meal, int minutes, int servings) {
    return '$meal · $minutes dəq · $servings nəfər';
  }

  @override
  String get recipeIngredients => 'Tərkib';

  @override
  String get recipeSteps => 'Hazırlanması';

  @override
  String get recipeAddAll => 'Tərkibi alış siyahısına əlavə et';

  @override
  String get recipeSave => 'Resepti saxla';

  @override
  String get recipeUnsave => 'Saxlanılanlardan çıxar';

  @override
  String get nutritionDailyRecipe => 'Bu günün tövsiyəsi';

  @override
  String get nutritionPlateIdeas => 'Boşqabını tamamla';

  @override
  String get nutritionPlateIdeasNote =>
      'Bu gün hələ seçmədiyin qruplar üçün reseptlər.';

  @override
  String get nutritionSaved => 'Saxladıqların';

  @override
  String recipeKcal(int kcal) {
    return '≈ $kcal kkal · 1 porsiya (təxmini)';
  }

  @override
  String recipeAdded(int count) {
    return '$count məhsul alış siyahısına əlavə olundu.';
  }

  @override
  String get skinCardTitle => 'Dəri analizi';

  @override
  String get skinCardBody => 'Suallara cavab verərək dərini yenidən təhlil et.';

  @override
  String get catBody => 'Bədən';

  @override
  String get blogSources => 'Mənbələr';

  @override
  String get blogRelated => 'Oxşar yazılar';

  @override
  String recipeAllergens(String list) {
    return 'Tərkibində: $list';
  }

  @override
  String get recipeNoAllergens => '14 əsas allergendən heç biri yoxdur.';

  @override
  String get allergenGluten => 'qlüten';

  @override
  String get allergenCrustaceans => 'xərçəngkimilər';

  @override
  String get allergenEgg => 'yumurta';

  @override
  String get allergenFish => 'balıq';

  @override
  String get allergenPeanuts => 'yer fındığı';

  @override
  String get allergenSoy => 'soya';

  @override
  String get allergenMilk => 'süd';

  @override
  String get allergenNuts => 'qoz-fındıq';

  @override
  String get allergenCelery => 'kərəviz';

  @override
  String get allergenMustard => 'xardal';

  @override
  String get allergenSesame => 'küncüt';

  @override
  String get allergenSulphites => 'sulfitlər';

  @override
  String get allergenLupin => 'lüpin';

  @override
  String get allergenMolluscs => 'molyusklar';

  @override
  String bannerAd(String brand) {
    return 'Reklam · $brand';
  }

  @override
  String get bannerLeaveTitle => 'Başqa sayta keçirsən';

  @override
  String bannerLeaveBody(String host) {
    return '$host saytı brauzerdə açılacaq. Parla bu sayta sənin haqqında heç bir məlumat göndərmir; saytın öz məxfilik qaydaları var.';
  }

  @override
  String get bannerLeaveGo => 'Sayta keç';

  @override
  String get bannerLeaveCancel => 'Ləğv et';

  @override
  String get messagesTitle => 'Mesajlar';

  @override
  String get messagesButton => 'Mesajlar';

  @override
  String get messagesButtonUnread => 'Mesajlar, yeni cavab var';

  @override
  String get messagesFromParla => 'Parla-dan';

  @override
  String get messagesNone => 'Hələ elan yoxdur.';

  @override
  String get supportTitle => 'Dəstək';

  @override
  String get supportIntro =>
      'Sualını yaz, Parla komandası cavab verəcək. Mesajlar şifrələnmiş saxlanır və son mesajdan 12 ay sonra silinir. Biz tibbi məsləhət vermirik: təcili və ya ciddi halda həkimə müraciət et.';

  @override
  String get supportHint => 'Mesajın';

  @override
  String get supportSend => 'Göndər';

  @override
  String get supportYou => 'Sən';

  @override
  String get supportTeam => 'Parla komandası';

  @override
  String get supportSent => 'Göndərildi.';

  @override
  String get pushTitle => 'Bildirişlər';

  @override
  String get pushBody =>
      'Dəstək cavab verəndə xəbər alırsan. Marketinq razılığı versən, Parla-nın yenilikləri də gəlir. İstənilən vaxt söndürə bilərsən.';

  @override
  String get pushDenied =>
      'Bildirişlərə icazə verilmədi. Telefonun ayarlarından aça bilərsən.';

  @override
  String get checkSuggestTitle => 'Testinə görə təklif';

  @override
  String get checkSuggestBody =>
      'Test cavablarına görə bu seçimlər sənə uyğun ola bilər. Əlavə edib-etməmək sənin qərarındır.';

  @override
  String checkSuggestAdd(String name) {
    return '$name əlavə et';
  }

  @override
  String get consentRefreshCardTitle => 'Razılıq mətni yeniləndi';

  @override
  String get consentRefreshCardBody =>
      'Sağlamlıq məlumatı razılığının yeni versiyası var. Oxuyub razılaşsan, rutinlərin, siyahıların, idman və qidalanma qeydlərin şifrələnmiş serverə də saxlanacaq. Razılaşmasan, onlar yalnız bu telefonda qalır.';

  @override
  String get consentRefreshOpen => 'Oxu';

  @override
  String get consentRefreshTitle => 'Sağlamlıq məlumatı razılığı';

  @override
  String get consentRefreshIntro =>
      'Əvvəl razılaşdığın mətnin yeni versiyasıdır. Razılaşmaq könüllüdür; istənilən vaxt Məxfilik bölməsində geri götürə bilərsən.';

  @override
  String get consentRefreshAgree => 'Razıyam';

  @override
  String get consentRefreshLater => 'İndi yox';

  @override
  String get consentRefreshDone => 'Razılıq yeniləndi.';

  @override
  String get appearanceTitle => 'Görünüş';

  @override
  String get appearanceSystem => 'Sistem';

  @override
  String get appearanceLight => 'Açıq';

  @override
  String get appearanceDark => 'Tünd';

  @override
  String get consentAiTitle => 'AI ilə fərdiləşdirmə';

  @override
  String get aiConsentAgree => 'Razıyam';

  @override
  String get aiConsentLater => 'İndi yox';

  @override
  String get aiHealthNeeded =>
      'Bunun üçün əvvəlcə sağlamlıq məlumatlarına razılıq lazımdır. Onu Məxfilik bölməsində verə bilərsən.';

  @override
  String get aiOpenPrivacy => 'Məxfiliyə keç';

  @override
  String get aiBadge => 'AI ilə hazırlanıb';

  @override
  String get aiDisclaimer =>
      'Bu, ümumi məsləhətdir, həkim və ya mütəxəssis rəyini əvəz etmir. Ağrı, qızartı və ya narahatlıq olsa, dayan və həkimə müraciət et.';

  @override
  String get aiWorking => 'Hazırlanır, 20–30 saniyə çəkə bilər…';

  @override
  String get aiWorkingShort => 'Hazırlanır, 10–15 saniyə çəkə bilər…';

  @override
  String get aiChooseAll => 'Hər suala cavab seç.';

  @override
  String get error_ai_consent_required =>
      'Bunun üçün sağlamlıq məlumatlarına və AI ilə fərdiləşdirməyə razılıq lazımdır.';

  @override
  String get error_ai_limit => 'Bu günlük limit doldu. Sabah yenidən yoxla.';

  @override
  String get error_ai_unavailable =>
      'AI hazırda cavab vermir. Bir az sonra yenidən yoxla.';

  @override
  String get error_auth_invalid_credentials => 'E-poçt və ya parol yanlışdır.';

  @override
  String get error_auth_too_many_attempts =>
      'Çox cəhd oldu. Bir neçə dəqiqədən sonra yenidən yoxla.';

  @override
  String get error_auth_code_invalid => 'Kod yanlışdır və ya vaxtı keçib.';

  @override
  String get error_auth_password_weak => 'Parol ən azı 8 simvol olmalıdır.';

  @override
  String get error_auth_password_mismatch => 'Parollar eyni deyil.';

  @override
  String get error_auth_email_invalid => 'Düzgün e-poçt ünvanı yaz.';

  @override
  String get error_ai_not_allowed =>
      'Həkim məhdudiyyəti, hamiləlik və ya doğuşdan sonrakı dövrdə AI proqramı qurmuruq. Standart plan sənin cavablarına uyğun qalır; məşqləri həkiminlə razılaşdır.';

  @override
  String get coachRowTitle => 'AI məşqçi: sənə özəl proqram';

  @override
  String get coachRowActive => 'AI planı istifadədədir';

  @override
  String get coachTitle => 'AI məşqçi';

  @override
  String get coachIntro =>
      'İdman cavablarına bir neçə sual əlavə edirik, AI isə Parla hərəkətlərindən 4 həftəlik proqram qurur. Proqramı başlatmazdan əvvəl görəcəksən.';

  @override
  String get coachNeedsQuiz =>
      'Əvvəlcə İdman suallarına cavab ver, sonra AI məşqçi proqram qursun.';

  @override
  String get coachExperience => 'Nə vaxtdan müntəzəm məşq edirsən?';

  @override
  String get coachExpNone => 'Hələ başlamamışam';

  @override
  String get coachExpUnder6m => '6 aydan az';

  @override
  String get coachExp6to24m => '6 ay – 2 il';

  @override
  String get coachExpOver2y => '2 ildən çox';

  @override
  String get coachActivity => 'Gün ərzində nə qədər hərəkət edirsən?';

  @override
  String get coachActLow => 'Az: çox vaxt otururam';

  @override
  String get coachActSome => 'Orta: gündə bir az gəzirəm';

  @override
  String get coachActActive => 'Çox: ayaq üstə işləyirəm və ya çox gəzirəm';

  @override
  String get coachEquipment => 'Evdə nə var?';

  @override
  String get coachEqMat => 'Xalça və ya mat';

  @override
  String get coachEqChair => 'Möhkəm stul';

  @override
  String get coachEqWall => 'Boş divar';

  @override
  String get coachEqDumbbells => 'Yüngül hantellər';

  @override
  String get coachBuild => 'Proqramı qur';

  @override
  String get coachPreviewTitle => 'Sənin AI proqramın';

  @override
  String coachWeek(int week) {
    return '$week-ci həftə';
  }

  @override
  String get coachNotes => 'Məşqçinin qeydləri';

  @override
  String get coachStart => 'Proqramı başlat';

  @override
  String get coachUseRules => 'Hazır plana keç';

  @override
  String get forYouTitle => 'Sənə özəl';

  @override
  String get forYouHint =>
      'Üz, makiyaj, bədən, əl-ayaq və saç üçün suallara cavab ver, sənə uyğun məhsul növləri və brendlər təklif edək.';

  @override
  String get forYouFace => 'Üz baxımı';

  @override
  String get forYouMakeup => 'Makiyaj';

  @override
  String get forYouBody => 'Bədən';

  @override
  String get forYouHandsFeet => 'Əl və ayaq';

  @override
  String get forYouHair => 'Saç';

  @override
  String get forYouGet => 'Mənə özəl təklif al';

  @override
  String get forYouAgain => 'Cavabları yenilə';

  @override
  String get forYouSteps => 'Sənin rutinin';

  @override
  String get forYouMorning => 'Səhər';

  @override
  String get forYouEvening => 'Axşam';

  @override
  String get forYouBoth => 'Səhər və axşam';

  @override
  String get forYouWeekly => 'Həftədə 1–2 dəfə';

  @override
  String get forYouAsNeeded => 'Lazım olanda';

  @override
  String get forYouAreaPrep => 'Hazırlıq';

  @override
  String get forYouAreaBase => 'Ton';

  @override
  String get forYouAreaConceal => 'Konsiler';

  @override
  String get forYouAreaBrows => 'Qaşlar';

  @override
  String get forYouAreaEyes => 'Gözlər';

  @override
  String get forYouAreaCheeks => 'Yanaqlar';

  @override
  String get forYouAreaLips => 'Dodaqlar';

  @override
  String get forYouAreaSet => 'Fiksasiya';

  @override
  String get forYouAvoid => 'Hələlik kənarda saxla';

  @override
  String get forYouTips => 'Faydalı məsləhətlər';

  @override
  String get forYouCatalog => 'Parla-da olan məhsullar';

  @override
  String get forYouExamples => 'Brend nümunələri';

  @override
  String get forYouExampleNote =>
      'AI-ın nümunə olaraq adını çəkdiyi məhsullardır, reklam deyil. Almazdan əvvəl tərkibini yoxla.';

  @override
  String get forYouCheck => 'Tərkibini yoxla';

  @override
  String get forYouOpenShop => 'Mağazada bax';

  @override
  String get forYouDoctorTitle => 'Əvvəlcə həkimə göstər';

  @override
  String get forYouDoctorBody =>
      'Seçdiyin əlamətlərə görə məhsul təklif etmirik. Dermatoloq və ya həkim səbəbi yoxlasın, sonra buraya qayıda bilərsən.';

  @override
  String get forYouSponsored => 'Reklam';

  @override
  String get forYouPrivacy =>
      'AI-a yalnız seçdiyin cavablar, yaş aralığın və dil gedir; adın, e-poçtun və hesab nömrən getmir. Nəticələr yalnız bu telefonda saxlanır.';

  @override
  String get aiShort => 'AI';

  @override
  String get coachUseMine => 'AI planımı istifadə et';

  @override
  String get coachMyPlan => 'AI planım';

  @override
  String get sportReadyPlan => 'Hazır plan';

  @override
  String get coachBodyTitle => 'Boy və çəkin (könüllü)';

  @override
  String get coachBodyIntro =>
      'Bu rəqəmlər yalnız telefonunda qalır: nə serverə, nə AI-a göndərilir. AI-a yalnız seçdiyin məqsəd gedir.';

  @override
  String get coachHeight => 'Boy (sm)';

  @override
  String get coachWeight => 'Çəki (kq)';

  @override
  String get coachTarget => 'Hədəf çəki (kq, könüllü)';

  @override
  String coachBodyFat(String percent) {
    return 'Təxmini bədən yağı: $percent%';
  }

  @override
  String get coachBodyFatNote =>
      'Boy, çəki və yaşa əsaslanan təxmini hesabdır (BMI düsturu). Əzələ kütləsini nəzərə almır və tibbi ölçü deyil.';

  @override
  String get coachHeightInvalid => 'Boyu 140–210 sm arasında yaz.';

  @override
  String get coachWeightInvalid => 'Çəkini 35–200 kq arasında yaz.';

  @override
  String coachTargetLow(String min) {
    return 'Bu hədəf sağlam çəki aralığından aşağıdır. Ən azı $min kq seç.';
  }

  @override
  String get coachUnderweight =>
      'Çəkin sağlam aralığın aşağı sərhədindədir, ona görə çəki itirmə hədəfi təklif etmirik. Narahatlığın varsa, həkimlə danış.';

  @override
  String get coachBodySkip => 'Keç';

  @override
  String get coachBodyDelete => 'Rəqəmlərimi sil';

  @override
  String get coachBodyDeleted => 'Rəqəmlərin silindi.';

  @override
  String get coachAim => 'Əsas məqsədin nədir?';

  @override
  String get coachAimFatLoss => 'Piy itirmək, yüngülləşmək';

  @override
  String get coachAimMaintain => 'Formamı qorumaq';

  @override
  String get coachAimMuscle => 'Əzələ və güc';

  @override
  String get coachAimTone => 'Tonus və sıxlıq';

  @override
  String get coachAimSuggested => 'Rəqəmlərinə görə seçdik, istəsən dəyiş.';

  @override
  String get coachAimNote =>
      'Yalnız bir bölgədən (qol, bel) yağ itirmək mümkün deyil. Proqram bütün bədəni gücləndirir, seçdiyin bölgələrə isə əlavə tonus hərəkətləri qoyur.';

  @override
  String get coachPlace => 'Harada məşq edirsən?';

  @override
  String get coachPlaceHome => 'Evdə';

  @override
  String get coachPlaceGym => 'İdman zalında';

  @override
  String get coachPlaceOutdoor => 'Açıq havada';

  @override
  String get coachPlaceNote =>
      'Hələlik proqram ev hərəkətlərindən qurulur. Zal hərəkətləri sonra əlavə olunacaq.';

  @override
  String get coachEqBand => 'Rezin lent';

  @override
  String get coachEqKettlebell => 'Kettlebell';

  @override
  String get coachEqGym => 'Zal avadanlığı';

  @override
  String get coachAvoid => 'Nədən qaçmaq istəyirsən?';

  @override
  String get coachAvoidJumping => 'Tullanma və səs-küy (dizlər, qonşular)';

  @override
  String get coachAvoidFloor => 'Yerə uzanmaq və diz çökmək';

  @override
  String get coachAvoidNone => 'Fərqi yoxdur';

  @override
  String get coachFeel => 'Bədənin nə hiss etsin istəyirsən?';

  @override
  String get coachFeelStrong => 'Güclü';

  @override
  String get coachFeelLight => 'Yüngül';

  @override
  String get coachFeelEnergetic => 'Enerjili';

  @override
  String get coachFeelCalm => 'Sakit';

  @override
  String get coachEvent => 'Qarşıda xüsusi bir gün var?';

  @override
  String get coachEventWedding => 'Toy';

  @override
  String get coachEventHoliday => 'Tətil';

  @override
  String get coachEventOther => 'Başqa bir gün';

  @override
  String get coachEventNone => 'Yoxdur';

  @override
  String get coachEnergy => 'Bu günlərdə enerjin necədir?';

  @override
  String get coachEnergyLow => 'Az';

  @override
  String get coachEnergyMedium => 'Orta';

  @override
  String get coachEnergyHigh => 'Çox';

  @override
  String get skinProfileTitle => 'Dəri profilin';

  @override
  String get skinProfileSkinType => 'Dəri tipi';

  @override
  String get skinProfileUndertone => 'Alt ton (ehtimal)';

  @override
  String get skinProfileSensitivity => 'Həssaslıq';

  @override
  String get skinProfileSun => 'Günəş';

  @override
  String get skinProfileTextures => 'Sənə uyğun teksturalar';

  @override
  String get skinProfileIngredients => 'Axtara biləcəyin tərkiblər';

  @override
  String get skinProfileIngredientsNote =>
      'Bunlar ümumi nümunələrdir. Yeni məhsulu əvvəlcə kiçik sahədə sına.';

  @override
  String get skinProfileNote =>
      'Bu, cavablarına əsaslanan bələdçidir, tibbi müayinə deyil. Dərinlə bağlı narahatlığın varsa, dermatoloqa müraciət et.';

  @override
  String get skinProfileEmpty =>
      'Dəri profilin üçün əvvəlcə dəri testinə cavab ver.';

  @override
  String get skinProfileRetake => 'Testi yenidən keç';

  @override
  String get authContinueGoogle => 'Google ilə davam et';

  @override
  String get authContinueApple => 'Apple ilə davam et';

  @override
  String get authOrEmail => 'və ya e-poçtla';

  @override
  String get error_auth_social_unavailable =>
      'Bu giriş üsulu hələ işləmir. E-poçtla daxil ol.';

  @override
  String get error_auth_social_email_unverified =>
      'Bu hesabın e-poçtu təsdiqlənməyib. Başqa hesab seç və ya e-poçtla daxil ol.';

  @override
  String get error_auth_staff_use_password =>
      'Komanda üzvləri yalnız e-poçt və parolla daxil olur.';

  @override
  String get error_auth_blocked =>
      'Bu hesabla giriş bağlanıb. Dəstək xidmətinə yaz.';
}
