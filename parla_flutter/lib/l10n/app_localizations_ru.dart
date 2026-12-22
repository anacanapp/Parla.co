// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Parla';

  @override
  String get languageTitle => 'Выбери язык';

  @override
  String get languageName_az => 'Azərbaycanca';

  @override
  String get languageName_ru => 'Русский';

  @override
  String get languageName_en => 'English';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get welcomeTitle => 'Твой персональный гид по уходу';

  @override
  String get welcomeBody1 =>
      'Уход за кожей, волосами и телом, проверенный экспертами.';

  @override
  String get welcomeBody2 =>
      'Отсканируй продукт и узнай, что делает каждый ингредиент, с официальными источниками.';

  @override
  String get welcomeBody3 =>
      'Сон, вода и движение: небольшие привычки в одном месте.';

  @override
  String get welcomeStart => 'Начать';

  @override
  String get welcomeBrowse => 'Смотреть без аккаунта';

  @override
  String get welcomeSignIn => 'У меня уже есть аккаунт';

  @override
  String get ageTitle => 'В каком году ты родилась?';

  @override
  String get ageWhy =>
      'Parla предназначена для людей от 18 лет. Мы храним только год, а не полную дату.';

  @override
  String get ageYearLabel => 'Год рождения';

  @override
  String get ageInvalid => 'Введи год от 1900 до текущего.';

  @override
  String get ageBirthdayQuestion => 'У тебя уже был день рождения в этом году?';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get underageTitle => 'Parla для взрослых';

  @override
  String get underageBody =>
      'Parla доступна только людям от 18 лет. Введённые тобой данные не сохранены.';

  @override
  String get close => 'Закрыть';

  @override
  String get signInTitle => 'Вход';

  @override
  String get signInBody => 'Войди с помощью почты и пароля.';

  @override
  String get signInFailed => 'Не удалось войти. Попробуй ещё раз.';

  @override
  String get signInLegalNote =>
      'Создавая аккаунт, ты принимаешь Условия использования. Как обрабатываются твои данные, описано в Политике конфиденциальности.';

  @override
  String get authRegisterTitle => 'Создать аккаунт';

  @override
  String get authRegisterBody =>
      'Введи почту. Мы отправим код для подтверждения, затем ты выберешь пароль.';

  @override
  String get authResetTitle => 'Восстановить пароль';

  @override
  String get authResetBody =>
      'Введи почту своего аккаунта. Мы отправим код, затем ты выберешь новый пароль.';

  @override
  String get authEmail => 'Эл. почта';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authNewPassword => 'Новый пароль';

  @override
  String get authPasswordRepeat => 'Повтори пароль';

  @override
  String get authPasswordRule => 'Не меньше 8 символов';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authSignIn => 'Войти';

  @override
  String get authForgot => 'Забыла пароль?';

  @override
  String get authToRegister => 'Впервые здесь? Создай аккаунт';

  @override
  String get authToLogin => 'Уже есть аккаунт? Войди';

  @override
  String get authOldUser =>
      'Раньше входила по коду? Нажми «Забыла пароль?» один раз, чтобы задать пароль.';

  @override
  String get authSendCode => 'Отправить код';

  @override
  String get authCode => 'Код из 6 цифр';

  @override
  String authCodeSent(String email) {
    return 'Мы отправили код на $email. Он действует 15 минут.';
  }

  @override
  String get authCodeMissing =>
      'Код не пришёл? Проверь папку «Спам». Если с этой почтой уже есть аккаунт, войди или восстанови пароль.';

  @override
  String get authCheckCode => 'Продолжить';

  @override
  String get authChangeEmail => 'Изменить почту';

  @override
  String get authCreateAccount => 'Создать аккаунт';

  @override
  String get authSavePassword => 'Сохранить пароль';

  @override
  String get authPasswordSaved => 'Пароль сохранён. Теперь войди с ним.';

  @override
  String get countryTitle => 'Где ты живёшь?';

  @override
  String get countryWhy =>
      'Твои данные хранятся в регионе твоей страны. Сначала Parla открывается в Азербайджане.';

  @override
  String get countryComingSoon => 'Скоро';

  @override
  String get countryName_AZ => 'Азербайджан';

  @override
  String get countryName_TR => 'Турция';

  @override
  String get countryName_KZ => 'Казахстан';

  @override
  String get countryName_UZ => 'Узбекистан';

  @override
  String get consentTitle => 'Твой выбор';

  @override
  String get consentIntro =>
      'Каждое согласие отдельное и по умолчанию выключено. Приложение работает и без них, а изменить их можно в любой момент в разделе Настройки → Конфиденциальность.';

  @override
  String get consentHealthTitle => 'Ответы, связанные со здоровьем';

  @override
  String get consentHealthHint =>
      'Нужно только для необязательных вопросов о состоянии кожи, аллергиях, беременности и лекарствах.';

  @override
  String get consentAnalyticsTitle => 'Статистика использования';

  @override
  String get consentMarketingTitle => 'Новости и советы по почте';

  @override
  String consentVersion(String version) {
    return 'Версия текста: $version';
  }

  @override
  String get guestTitle => 'Поиск продуктов';

  @override
  String get guestPlaceholder =>
      'Поиск и сканирование продуктов появятся в следующей версии.';

  @override
  String get errorGeneric => 'Что-то пошло не так. Попробуй ещё раз.';

  @override
  String get error_age_minor => 'Parla доступна только людям от 18 лет.';

  @override
  String get error_age_needs_confirmation =>
      'Ответь, пожалуйста, на вопрос о дне рождения.';

  @override
  String get error_age_invalid => 'Введи корректный год рождения.';

  @override
  String get error_country_closed => 'Parla пока не работает в этой стране.';

  @override
  String get error_language_unsupported => 'Этот язык пока не поддерживается.';

  @override
  String get error_profile_exists => 'Твой профиль уже существует.';

  @override
  String get error_consent_outdated_version =>
      'Текст согласия изменился. Пожалуйста, просмотри его ещё раз.';

  @override
  String get homeGreetingMorning => 'Доброе утро!';

  @override
  String get homeGreetingAfternoon => 'Добрый день!';

  @override
  String get homeGreetingEvening => 'Добрый вечер!';

  @override
  String get homeTagline => 'С каждым днём — немного больше себя.';

  @override
  String get homeProfileButton => 'Профиль и конфиденциальность';

  @override
  String get routineSwitchLabel => 'Выбор ухода';

  @override
  String get routineMorning => 'Утро';

  @override
  String get routineEvening => 'Вечер';

  @override
  String get routineMorningTitle => 'Утренний уход';

  @override
  String get routineEveningTitle => 'Вечерний уход';

  @override
  String get stepStatusDone => 'Готово';

  @override
  String stepMarkDone(String step) {
    return '$step: отметить';
  }

  @override
  String stepMarkUndone(String step) {
    return '$step: выполнено, отменить';
  }

  @override
  String routineDoneHeader(String routine) {
    return '$routine: готово';
  }

  @override
  String get routineDoneTitle => 'Сегодня ты снова сияешь.';

  @override
  String get routineDoneBody => 'Все шаги выполнены. До следующего ухода.';

  @override
  String get routineRestart => 'Начать заново';

  @override
  String get habitsTitle => 'Привычки на сегодня';

  @override
  String get habitWater => 'Вода';

  @override
  String habitWaterCount(int count, int goal) {
    return '$count из $goal стаканов';
  }

  @override
  String get habitWaterAdd => 'Добавить стакан';

  @override
  String get habitWaterRemove => 'Убрать стакан';

  @override
  String get habitSleep => 'Сон';

  @override
  String get habitMove => 'Движение';

  @override
  String get habitNoEntry => 'Пока нет записей';

  @override
  String get habitLog => 'Записать';

  @override
  String get navMenuLabel => 'Главное меню';

  @override
  String get navToday => 'Сегодня';

  @override
  String get comingSoon => 'Этот раздел появится в следующей версии.';

  @override
  String get routineMorningEyebrow => 'УТРЕННИЙ УХОД';

  @override
  String get routineEveningEyebrow => 'ВЕЧЕРНИЙ УХОД';

  @override
  String get routineStatusStart => 'Начнём';

  @override
  String routineStatusLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'Осталось $left шагов',
      few: 'Осталось $left шага',
      one: 'Остался 1 шаг',
    );
    return '$_temp0';
  }

  @override
  String get routineStatusDone => 'Всё готово';

  @override
  String routineMinutesLeft(int minutes) {
    return 'Примерно $minutes мин';
  }

  @override
  String routineProgressLabel(String routine, int done, int total) {
    return '$routine: выполнено $done из $total';
  }

  @override
  String get quizIntroTitle => 'Давай познакомимся.';

  @override
  String get quizIntroBody =>
      'Несколько вопросов о коже, волосах и твоём ритме дня. Это займёт около 3 минут.';

  @override
  String get quizStart => 'Начнём';

  @override
  String get quizLater => 'Позже';

  @override
  String quizProgress(int current, int total) {
    return 'Вопрос $current из $total';
  }

  @override
  String get quizMultipleHint => 'Можно выбрать несколько';

  @override
  String quizMaxHint(int count) {
    return 'Выбери не больше $count';
  }

  @override
  String get quizNext => 'Далее';

  @override
  String get quizBack => 'Назад';

  @override
  String get quizDecline => 'Предпочитаю не отвечать';

  @override
  String get quizFinish => 'Готово';

  @override
  String get healthGateTitle => 'Несколько деликатных вопросов';

  @override
  String get healthGateBody =>
      'Следующие вопросы — о диагнозах кожи, аллергиях, беременности и лекарствах. Они помогают сделать уход безопасным. Ответы шифруются и хранятся только с твоего согласия.';

  @override
  String get healthGateAgree => 'Даю согласие, продолжить';

  @override
  String get healthGateSkip => 'Пропустить раздел';

  @override
  String get healthGateSkipNote =>
      'Если пропустить, уход будет подобран осторожнее.';

  @override
  String get redFlagTitle => 'Покажи это врачу';

  @override
  String get redFlagBody =>
      'Отмеченный признак может требовать осмотра врача. Parla не ставит диагнозы и не заменяет врача. Рекомендуем обратиться к дерматологу.';

  @override
  String get redFlagOk => 'Понятно';

  @override
  String get redFlagSwelling =>
      'Если стало трудно дышать или отёк быстро нарастает, немедленно вызови скорую помощь.';

  @override
  String get resultTitle => 'Твой уход готов';

  @override
  String get resultSkin => 'Кожа';

  @override
  String get resultHair => 'Волосы';

  @override
  String get resultGoals => 'Что беспокоит';

  @override
  String get resultSeeRoutine => 'Показать мой уход';

  @override
  String get recheckTitle => 'Твой ответ всё ещё в силе?';

  @override
  String recheckSkinBody(String answer, int months) {
    return 'О беременности в тесте ты ответила: «$answer». Это было $months мес. назад; уход подобран с учётом этого.';
  }

  @override
  String recheckSportBody(String answer, int months) {
    return 'В спортивной анкете ты ответила: «$answer». Это было $months мес. назад; поэтому план щадящий.';
  }

  @override
  String get recheckYes => 'Да, всё так';

  @override
  String get recheckChange => 'Изменилось';

  @override
  String get recheckRemove => 'Удалить ответ';

  @override
  String get recheckChooseTitle => 'Как сейчас?';

  @override
  String get recheckSaved => 'Сохранено.';

  @override
  String get recheckPrivacy =>
      'Ответ хранится в зашифрованном виде и используется только для твоего ухода и плана. Если удалить ответ, уход останется осторожным.';

  @override
  String get homeFocusTitle => 'Фокус дня';

  @override
  String get homeFocusSub => 'По твоей рутине';

  @override
  String get homeFocusDone =>
      'Рутина на сегодня выполнена. Удели себе немного времени.';

  @override
  String get homeFocusOpen => 'Открыть рутину';

  @override
  String homeFocusSteps(int done, int total) {
    return '$done / $total шагов';
  }

  @override
  String get homePulse => 'Коротко';

  @override
  String get homeLater => 'Дальше';

  @override
  String get homeQuizTitle => 'Давай настроим уход под тебя';

  @override
  String get homeQuizBody => 'Тест на 3 минуты — и уход подстроится под тебя.';

  @override
  String get homeQuizStart => 'Начать тест';

  @override
  String get homeQuizNewTitle => 'В тест добавлено 4 новых вопроса';

  @override
  String get homeQuizNewBody =>
      'О покраснении, склонности к пятнам и реакции на солнце. Займёт 1 минуту и уточнит твой уход.';

  @override
  String get homeQuizNewStart => 'Ответить';

  @override
  String get homeQuizNewLater => 'Позже';

  @override
  String get error_consent_health_required =>
      'Для этих ответов нужно согласие на данные о здоровье.';

  @override
  String get privacyTitle => 'Центр конфиденциальности';

  @override
  String get privacyIntro =>
      'Твои данные — твой выбор. Каждое право — в одно касание.';

  @override
  String get profileAccountTitle => 'Твой аккаунт';

  @override
  String get profileAccountNote => 'Имя не спрашиваем · только e-mail';

  @override
  String get profileEmailLabel => 'E-mail';

  @override
  String get profileAgeLabel => 'Возраст';

  @override
  String get profileCountryLabel => 'Страна';

  @override
  String get profileLanguageLabel => 'Язык';

  @override
  String get privacyConsentsTitle => 'Согласия';

  @override
  String get privacyHealthWithdrawTitle =>
      'Отозвать согласие на данные о здоровье?';

  @override
  String get privacyHealthWithdrawBody =>
      'Твои ответы о здоровье и копия твоих рутин на сервере будут сразу удалены, а уход будет подобран осторожнее. Твои рутины останутся на этом телефоне. Согласие можно дать снова позже.';

  @override
  String get privacyWithdraw => 'Отозвать и удалить';

  @override
  String get privacyCancel => 'Отмена';

  @override
  String get privacyExportTitle => 'Скачать мои данные';

  @override
  String get privacyExportBody =>
      'Всё, что Parla хранит о тебе, а также записи о привычках, твои собственные рутины и дневник с этого телефона, в одном файле. Файл создаётся сейчас и не хранится на наших серверах.';

  @override
  String get privacyExportButton => 'Создать файл';

  @override
  String get privacyLegalTitle => 'Юридические документы';

  @override
  String get privacySignOut => 'Выйти';

  @override
  String get privacyDeleteTitle => 'Удалить аккаунт';

  @override
  String get deleteTitle => 'Удалить аккаунт?';

  @override
  String get deleteWhatGoes =>
      'Сразу удаляются: профиль, ответы теста и ответы о здоровье, твои рутины на сервере, список покупок, записи о тренировках и тарелке (вместе с ключом шифрования), переписка с поддержкой и аккаунт для входа. Записи о привычках, дневник и сохранённые рецепты на этом телефоне тоже удаляются.';

  @override
  String get deleteWhatStays =>
      'Остаются без твоей почты и без связи с аккаунтом: история согласий (3 года) и записи безопасности (1 год) как доказательство, а твои заказы (если были) — для бухгалтерии.';

  @override
  String get deleteExportFirst => 'Сначала скачать мои данные';

  @override
  String deleteConfirmLabel(String word) {
    return 'Введи $word для подтверждения';
  }

  @override
  String get deleteConfirmWord => 'УДАЛИТЬ';

  @override
  String get deleteButton => 'Удалить мой аккаунт';

  @override
  String get deletedTitle => 'Аккаунт удалён';

  @override
  String get deletedBody =>
      'Спасибо, что была с нами. Ты всегда можешь вернуться.';

  @override
  String get legalTitle => 'Юридические документы';

  @override
  String get legalMedicalTitle => 'Не медицинский совет';

  @override
  String get legalMedicalBody =>
      'Parla — гид по уходу. Она не ставит диагнозы, не лечит и не заменяет врача. При заболеваниях кожи или тревожных признаках обратись к дерматологу.';

  @override
  String get legalPolicyTitle => 'Политика конфиденциальности и условия';

  @override
  String get legalPolicyBody =>
      'Эти документы готовятся с юристом и появятся здесь до запуска.';

  @override
  String get legalPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get legalTerms => 'Условия использования';

  @override
  String get legalConsentsTitle => 'Тексты согласий';

  @override
  String get habitEdit => 'Изменить';

  @override
  String get habitSleepSheetTitle => 'Сколько ты спала прошлой ночью?';

  @override
  String get habitMoveSheetTitle => 'Сколько ты сегодня двигалась?';

  @override
  String habitSleepHours(String hours) {
    return '$hours ч';
  }

  @override
  String habitMoveMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get habitLess => 'Меньше';

  @override
  String get habitMore => 'Больше';

  @override
  String get habitSave => 'Сохранить';

  @override
  String get habitClearEntry => 'Удалить запись';

  @override
  String get habitsScreenTitle => 'Рутина';

  @override
  String get habitsScreenIntro => 'Маленькие шаги в твоём темпе.';

  @override
  String get habitsToday => 'Сегодня';

  @override
  String get habitsWeekTitle => 'Последние 7 дней';

  @override
  String get habitsWeekCare => 'Дни, когда ты уделила время уходу';

  @override
  String habitsWeekCareValue(int days) {
    return '$days из 7 дней';
  }

  @override
  String get habitsWeekNone => 'Пока нет записей';

  @override
  String habitsWeekWaterValue(String glasses) {
    return 'В среднем $glasses стак. в день';
  }

  @override
  String habitsWeekSleepValue(String hours, int nights) {
    return 'В среднем $hours ч, записано ночей: $nights';
  }

  @override
  String habitsWeekMoveValue(int minutes, int days) {
    return 'Всего $minutes мин, дней: $days';
  }

  @override
  String get habitsPrivacyNote =>
      'Записи о привычках хранятся только на этом телефоне и не отправляются на сервер. Записи старше 90 дней удаляются автоматически.';

  @override
  String get privacyHabitsTitle => 'Записи о привычках на этом телефоне';

  @override
  String get privacyHabitsBody =>
      'Записи о воде, сне, движении и уходе хранятся только на этом телефоне. Ты можешь удалить их в любой момент.';

  @override
  String get privacyHabitsDelete => 'Удалить записи';

  @override
  String get privacyHabitsDeleteTitle => 'Удалить записи о привычках?';

  @override
  String get privacyHabitsDeleteBody =>
      'Все записи о воде, сне, движении и уходе на этом телефоне будут удалены. Это нельзя отменить.';

  @override
  String get privacyHabitsDeleted => 'Записи о привычках удалены.';

  @override
  String get remindersTitle => 'Напоминания';

  @override
  String get remindersIntro =>
      'Уведомления показывает сам телефон, ничего не отправляется на сервер. Их можно выключить в любой момент.';

  @override
  String get remindersOpen => 'Настроить';

  @override
  String get remindersSummaryOff => 'Все выключены';

  @override
  String remindersSummaryOn(int count) {
    return 'Включено: $count';
  }

  @override
  String get reminderMorningTitle => 'Утренний уход';

  @override
  String get reminderEveningTitle => 'Вечерний уход';

  @override
  String get reminderSleepTitle => 'Запись сна';

  @override
  String get reminderMorningBody => 'Время утреннего ухода.';

  @override
  String get reminderEveningBody => 'Время вечернего ухода.';

  @override
  String get reminderSleepBody => 'Хочешь записать прошлую ночь?';

  @override
  String reminderAt(String time) {
    return 'В $time';
  }

  @override
  String get reminderChangeTime => 'Изменить время';

  @override
  String get reminderTimeSheetTitle => 'Когда напомнить?';

  @override
  String get reminderPermissionDenied =>
      'Разрешение на уведомления не дано. Его можно включить в настройках телефона.';

  @override
  String get remindersNote =>
      'Тексты нейтральные и не показывают на экране блокировки данные о здоровье. Уведомление может прийти на несколько минут позже.';

  @override
  String get productsTitle => 'Проверить продукт';

  @override
  String get productsIntro => 'Введи название или бренд и посмотри состав.';

  @override
  String get productsSearchLabel => 'Название или бренд';

  @override
  String get productsSearchButton => 'Найти';

  @override
  String get productsQueryTooShort => 'Введи хотя бы 2 буквы.';

  @override
  String get productsNotFoundTitle => 'Ничего не найдено';

  @override
  String get productsNotFoundBody =>
      'Попробуй другое написание или название бренда. В базе пока есть не все продукты.';

  @override
  String get productsSourceObf => 'Open Beauty Facts';

  @override
  String get productsSourceParla => 'Каталог Parla';

  @override
  String get error_product_query_invalid =>
      'Запрос должен быть от 2 до 80 символов.';

  @override
  String get error_product_source_unavailable =>
      'База продуктов сейчас не отвечает. Попробуй чуть позже.';

  @override
  String get productIngredientsTitle => 'Состав';

  @override
  String get productNoIngredients =>
      'Для этого продукта нет списка ингредиентов. Посмотри состав на упаковке.';

  @override
  String productIngredientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ингредиента',
      many: '$count ингредиентов',
      few: '$count ингредиента',
      one: '1 ингредиент',
    );
    return '$_temp0';
  }

  @override
  String productListedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Для $count ингредиентов есть записи ЕС',
      one: 'Для 1 ингредиента есть запись ЕС',
    );
    return '$_temp0';
  }

  @override
  String get productStatusesMissing =>
      'Статусы ингредиентов ещё не загружены. Пока показан только список ингредиентов.';

  @override
  String get productDataNotice =>
      'Список ингредиентов взят из открытой базы и может содержать ошибки. Сверь его с упаковкой.';

  @override
  String productLegalNotice(String date) {
    return 'Статусы основаны на приложениях к Регламенту ЕС 1223/2009 (CosIng, $date). Названия сопоставляются автоматически. Это не правила Азербайджана и не оценка безопасности продукта.';
  }

  @override
  String get productAttribution =>
      'Данные о продукте: Open Beauty Facts, лицензия ODbL.';

  @override
  String get annexIIShort => 'ЕС: в списке запрещённых веществ';

  @override
  String get annexIIIShort => 'ЕС: разрешено с ограничениями';

  @override
  String get annexIVShort => 'ЕС: разрешённый краситель';

  @override
  String get annexVShort => 'ЕС: разрешённый консервант';

  @override
  String get annexVIShort => 'ЕС: разрешённый УФ-фильтр';

  @override
  String annexEntry(String annex, String reference) {
    return 'Приложение $annex, № $reference';
  }

  @override
  String get annexConditionsLabel =>
      'Официальные условия (как в CosIng, на английском)';

  @override
  String get ingredientNoEntry =>
      'В приложениях ЕС отдельной записи не найдено';

  @override
  String ingredientSheetSource(String date) {
    return 'Источник: CosIng, $date';
  }

  @override
  String get ingredientDetailsHint => 'Подробнее';

  @override
  String get navRoutine => 'Рутина';

  @override
  String get navCheck => 'Проверка';

  @override
  String get navSport => 'Спорт';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get navProfile => 'Профиль';

  @override
  String get sportTitle => 'Спорт';

  @override
  String get discoverTitle => 'Обзор';

  @override
  String get discoverBlogs => 'Блоги';

  @override
  String get discoverBlogsHint => 'Уход, красота, мода';

  @override
  String get discoverExperts => 'Специалисты';

  @override
  String get discoverExpertsHint => 'Дерматолог, косметолог';

  @override
  String get discoverNutrition => 'Питание';

  @override
  String get discoverNutritionHint => 'Тарелка дня и рецепты';

  @override
  String get discoverShopping => 'Список покупок';

  @override
  String get discoverShoppingHint => 'Отмечай нужное';

  @override
  String get discoverShop => 'Магазин';

  @override
  String get discoverShopHint => 'Продукты из твоей рутины';

  @override
  String get soonBadge => 'Скоро';

  @override
  String get onboardingStepAbout => 'Знакомство';

  @override
  String get onboardingStepAccount => 'Аккаунт';

  @override
  String get onboardingStepCountry => 'Страна';

  @override
  String get onboardingStepPrivacy => 'Приватность';

  @override
  String get routineAreaFace => 'Лицо';

  @override
  String get routineAreaHair => 'Волосы';

  @override
  String get routineAreaBody => 'Тело';

  @override
  String get routineSlotMorning => 'Утро';

  @override
  String get routineSlotEvening => 'Вечер';

  @override
  String get routineSlotWeekly => 'Раз в неделю';

  @override
  String get routineWeeklyHint =>
      'Раз в неделю. Отметки обновляются в понедельник.';

  @override
  String get routineSlotEmpty => 'На это время шагов нет.';

  @override
  String get routineOwnButton => 'Своя рутина';

  @override
  String get routineOwnSection => 'Твои рутины';

  @override
  String get routineOwnEmpty => 'Создай свою рутину и отмечай её здесь.';

  @override
  String get routineOwnEveryDay => 'Каждый день';

  @override
  String routineOwnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шага',
      many: '$count шагов',
      few: '$count шага',
      one: '$count шаг',
    );
    return '$_temp0';
  }

  @override
  String routineOwnEdit(String name) {
    return 'Изменить: $name';
  }

  @override
  String get routineDayHabits => 'В течение дня';

  @override
  String get builderTitleNew => 'Своя рутина';

  @override
  String get builderTitleEdit => 'Изменить рутину';

  @override
  String get builderName => 'Название';

  @override
  String get builderNameHint => 'Например, СПА в воскресенье';

  @override
  String get builderArea => 'Раздел';

  @override
  String get builderWhen => 'Когда';

  @override
  String get builderEveryDay => 'Каждый день';

  @override
  String get builderOnceWeek => 'Раз в неделю';

  @override
  String get builderSteps => 'Шаги';

  @override
  String get builderStepHint => 'Новый шаг';

  @override
  String get builderAddStep => 'Добавить';

  @override
  String get builderSuggestions => 'Готовые шаги';

  @override
  String builderMoveUp(String step) {
    return 'Выше: $step';
  }

  @override
  String builderMoveDown(String step) {
    return 'Ниже: $step';
  }

  @override
  String builderRemoveStep(String step) {
    return 'Удалить: $step';
  }

  @override
  String get builderSave => 'Сохранить';

  @override
  String get builderDelete => 'Удалить рутину';

  @override
  String get builderDeleteConfirm => 'Удалить эту рутину?';

  @override
  String get builderDeleteYes => 'Удалить';

  @override
  String get builderCancel => 'Отмена';

  @override
  String get builderNeedName => 'Дай рутине название.';

  @override
  String get builderNeedStep => 'Добавь хотя бы один шаг.';

  @override
  String builderLimit(int count) {
    return 'Не больше $count шагов.';
  }

  @override
  String get todayRoutinesTitle => 'Рутины на сегодня';

  @override
  String get todayRoutinesAll => 'Все';

  @override
  String get todayRoutinesNone => 'На сегодня других рутин нет.';

  @override
  String get builderPrivacySynced =>
      'Твои рутины хранятся на сервере в зашифрованном виде, а на этом телефоне остаётся копия для работы без сети.';

  @override
  String get builderPrivacyDevice =>
      'Пока твои рутины хранятся только на этом телефоне. С обновлённым согласием на данные о здоровье они будут храниться на сервере в зашифрованном виде.';

  @override
  String get checkPrefsTitle => 'Твои предпочтения';

  @override
  String get checkPrefsEdit => 'Изменить';

  @override
  String get checkPrefsEmpty =>
      'Выбери, что для тебя важно, и мы сравним состав с твоими предпочтениями.';

  @override
  String get checkPrefsAdd => 'Добавить предпочтения';

  @override
  String get checkPrefsSheetTitle => 'Что для тебя важно?';

  @override
  String get checkPrefsSave => 'Сохранить';

  @override
  String get checkBarcodeSoon => 'Сканер штрихкода · скоро';

  @override
  String get checkRecentTitle => 'Недавно проверенные';

  @override
  String get checkRecentClear => 'Очистить';

  @override
  String get resultPrefsTitle => 'По твоим предпочтениям';

  @override
  String resultPrefsSummary(int fits, int count) {
    return 'Подходит $fits из $count предпочтений';
  }

  @override
  String get resultPrefFits => 'Подходит';

  @override
  String resultPrefContains(String names) {
    return 'В составе есть: $names';
  }

  @override
  String get resultPrefVeganFits =>
      'Известных компонентов животного происхождения не найдено';

  @override
  String get resultPrefUnknown => 'Нельзя проверить: нет списка состава';

  @override
  String get resultPrefsNone =>
      'Добавь свои предпочтения, и мы сравним с ними состав.';

  @override
  String get resultPrefsNote =>
      'Parla не оценивает продукты и не ставит баллы. Совпадение основано только на твоих предпочтениях и списке состава.';

  @override
  String get resultAddToList => 'В список покупок';

  @override
  String get resultInList => 'Уже в списке';

  @override
  String get resultAdded => 'Добавлено в список покупок.';

  @override
  String shoppingCount(int bought, int total) {
    return 'Куплено $bought из $total';
  }

  @override
  String get shoppingNewHint => 'Новый продукт';

  @override
  String get shoppingAdd => 'Добавить';

  @override
  String get shoppingEmpty =>
      'Список пуст. Отмечай здесь то, что нужно купить.';

  @override
  String get shoppingAreaOther => 'Другое';

  @override
  String get shoppingFromCheck => 'Из раздела «Проверка»';

  @override
  String shoppingRemove(String title) {
    return 'Удалить: $title';
  }

  @override
  String get shoppingRemoveBought => 'Удалить купленное';

  @override
  String shoppingFull(int count) {
    return 'В списке может быть не больше $count позиций.';
  }

  @override
  String get careListSynced =>
      'Твои предпочтения и список покупок хранятся на сервере в зашифрованном виде, а на этом телефоне остаётся копия для работы без сети.';

  @override
  String get careListDevice =>
      'Пока твои предпочтения и список покупок хранятся только на этом телефоне. С обновлённым согласием на данные о здоровье они будут храниться на сервере в зашифрованном виде.';

  @override
  String get shopTitle => 'Parla Магазин';

  @override
  String get shopBody =>
      'Продукты из твоей рутины в одно касание. Ты сможешь заказать список покупок напрямую и находить продукты по своим предпочтениям.';

  @override
  String get shopSoonCard => 'Parla Магазин';

  @override
  String get shopSoonCardBody => 'Товары наших партнёров';

  @override
  String get shopOpenList => 'Открыть мой список покупок';

  @override
  String get shopIntro =>
      'Товары партнёров. Покупка проходит на сайте партнёра; Parla ничего о тебе не передаёт.';

  @override
  String get shopAll => 'Все';

  @override
  String get shopCategoryFace => 'Лицо';

  @override
  String get shopCategoryHair => 'Волосы';

  @override
  String get shopCategoryBody => 'Тело';

  @override
  String get shopCategoryMakeup => 'Макияж';

  @override
  String get shopCategoryOther => 'Другое';

  @override
  String shopPrice(String price) {
    return '$price ₼';
  }

  @override
  String get shopVisitPartner => 'Перейти на сайт партнёра';

  @override
  String get shopPriceNote =>
      'Цена и наличие на сайте партнёра могут измениться. Перед покупкой проверь состав; при проблемах с кожей посоветуйся с врачом.';

  @override
  String get shopEmpty => 'Пока нет товаров. Скоро они появятся здесь.';

  @override
  String get shopMyOrders => 'Мои заказы';

  @override
  String get shopBuy => 'Купить';

  @override
  String get shopBuyTitle => 'Подтверди заказ';

  @override
  String shopBuyBody(String product, String price, String seller) {
    return '$product: $price. $seller Оплата проходит на странице Epoint; данные карты не попадают в Parla.';
  }

  @override
  String get shopSellerParla => 'Продавец: Parla.';

  @override
  String shopSellerBrand(String brand) {
    return 'Продавец: $brand, оплату принимает Parla.';
  }

  @override
  String get shopBuyGo => 'Перейти к оплате';

  @override
  String get shopBuyError =>
      'Страница оплаты не открылась. Попробуй чуть позже.';

  @override
  String get shopTooMany =>
      'За последний час начато слишком много заказов. Попробуй чуть позже.';

  @override
  String get shopOrdersEmpty => 'У тебя пока нет заказов.';

  @override
  String shopOrderMeta(String number, String date, int quantity) {
    return '$number · $date · $quantity шт.';
  }

  @override
  String get shopOrderCreated => 'Ожидает оплаты';

  @override
  String get shopOrderPaid => 'Оплачен';

  @override
  String get shopOrderFailed => 'Оплата не прошла';

  @override
  String get shopOrderShipped => 'Отправлен';

  @override
  String get shopOrderDelivered => 'Доставлен';

  @override
  String get shopOrderCancelled => 'Отменён';

  @override
  String get shopOrderRefunded => 'Деньги возвращены';

  @override
  String get sportIntroTitle => 'План тренировок для тебя';

  @override
  String get sportIntroBody =>
      'Несколько вопросов: цель, зоны, любимые тренировки. Затем план на неделю, подходы и повторы, таймер. Музыка играет из твоего приложения.';

  @override
  String get sportStart => 'Начать';

  @override
  String get sportNext => 'Далее';

  @override
  String get sportNeedOne => 'Выбери хотя бы один вариант.';

  @override
  String get sportQGoals => 'Какая у тебя цель?';

  @override
  String get sportQGoalsHint => 'Выбери до двух';

  @override
  String get sportGoalTone => 'Тонус и упругость';

  @override
  String get sportGoalMuscle => 'Набор мышечной массы';

  @override
  String get sportGoalFlexibility => 'Гибкость';

  @override
  String get sportGoalPosture => 'Осанка';

  @override
  String get sportGoalEndurance => 'Выносливость';

  @override
  String get sportGoalRelax => 'Снять стресс';

  @override
  String get sportQAreas => 'На какие зоны сделать акцент?';

  @override
  String get sportAreasNote =>
      'Сжечь жир в одной зоне невозможно. Эти упражнения укрепляют мышцы и придают им тонус.';

  @override
  String get sportAreaArms => 'Руки';

  @override
  String get sportAreaLegs => 'Ноги';

  @override
  String get sportAreaCore => 'Пресс и кор';

  @override
  String get sportAreaGlutes => 'Ягодицы';

  @override
  String get sportAreaBack => 'Спина';

  @override
  String get sportAreaFull => 'Всё тело';

  @override
  String get sportQTypes => 'Какие тренировки тебе по душе?';

  @override
  String get sportTypeFitness => 'Фитнес';

  @override
  String get sportTypePilates => 'Пилатес';

  @override
  String get sportTypeWallPilates => 'Пилатес у стены';

  @override
  String get sportTypeStretching => 'Растяжка';

  @override
  String get sportTypeCardio => 'Лёгкое кардио';

  @override
  String get sportTypeFaceYoga => 'Йога для лица';

  @override
  String get sportTypeYoga => 'Йога';

  @override
  String get sportYogaMorning => 'Утренний поток';

  @override
  String get sportYogaEvening => 'Вечернее спокойствие';

  @override
  String get sportYogaStretch => 'Растяжка и расслабление';

  @override
  String sportSessionCardBody(int count, int minutes) {
    return 'Упражнений: $count · около $minutes мин';
  }

  @override
  String get sportYogaSafetyTitle => 'Перед началом';

  @override
  String get sportYogaSafetyBody =>
      'Двигайся медленно, не задерживай дыхание, при боли остановись. При беременности, высоком давлении, травмах спины, колен или запястий сначала посоветуйся с врачом. Если в анкете ты отметила травму или беременность, неподходящие позы убраны из занятия.';

  @override
  String sportFaceYogaCardBody(int minutes) {
    return '12 упражнений · около $minutes мин. Перед зеркалом, в любое время.';
  }

  @override
  String get sportFaceYogaSafetyTitle => 'Перед началом';

  @override
  String get sportFaceYogaSafetyBody =>
      'Вымой руки, касайся кожи легко и не растягивай её. При боли или дискомфорте остановись. Если недавно были косметические процедуры (ботокс, филлеры) или есть проблемы с челюстным суставом или кожей, сначала посоветуйся с врачом.';

  @override
  String get sportQLevel => 'Какой у тебя уровень?';

  @override
  String get sportLevelBeginner => 'Только начинаю';

  @override
  String get sportLevelIntermediate => 'Средний';

  @override
  String get sportLevelAdvanced => 'Опытная';

  @override
  String get sportQSchedule => 'Сколько у тебя времени?';

  @override
  String get sportDaysLabel => 'Дней в неделю';

  @override
  String get sportMinutesLabel => 'Одна тренировка';

  @override
  String sportDays(int count) {
    return '$count дн.';
  }

  @override
  String sportMinutes(int count) {
    return '$count мин';
  }

  @override
  String get sportDumbbells => 'У меня есть гантели';

  @override
  String get sportQSafety => 'Для безопасности';

  @override
  String get sportSafetyIntro =>
      'Эти ответы нужны только для того, чтобы убрать из плана неподходящие упражнения.';

  @override
  String get sportPregnancyLabel => 'Беременность';

  @override
  String get sportPregNo => 'Нет';

  @override
  String get sportPregPregnant => 'Я беременна';

  @override
  String get sportPregPostpartum => 'Роды в последние 6 месяцев';

  @override
  String get sportInjuriesLabel => 'Боль или травма';

  @override
  String get sportInjKnee => 'Колено';

  @override
  String get sportInjBack => 'Поясница';

  @override
  String get sportInjShoulder => 'Плечо';

  @override
  String get sportInjWrist => 'Запястье';

  @override
  String get sportDoctorLimit =>
      'Врач ограничил нагрузки или просил сначала посоветоваться';

  @override
  String get sportBuildPlan => 'Составить план';

  @override
  String get sportWeekTitle => 'На этой неделе';

  @override
  String sportWeekProgress(int done, int total) {
    return '$done из $total тренировок';
  }

  @override
  String sportWorkoutTitle(int number) {
    return 'Тренировка $number';
  }

  @override
  String get sportWorkoutName_w6 => 'Лёгкая растяжка';

  @override
  String get sportWorkoutName_w7 => 'Финал недели';

  @override
  String get sportWorkoutName_p6 => 'Мягкий поток';

  @override
  String get sportWorkoutName_p7 => 'Финал для кора';

  @override
  String get sportWorkoutName_v6 => 'Спокойно у стены';

  @override
  String get sportWorkoutName_v7 => 'Финал у стены';

  @override
  String get sportEveryDay => 'Каждый день';

  @override
  String get sportWeekdaysLabel => 'В какие дни?';

  @override
  String sportWeekdaysHint(int count) {
    return 'Выбери дней: $count. Дни между ними — для отдыха.';
  }

  @override
  String get sportEveryDayNote =>
      'Каждый день: два дня в неделю — лёгкая растяжка, чтобы мышцы восстанавливались.';

  @override
  String sportWeekday(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '1': 'Пн',
        '2': 'Вт',
        '3': 'Ср',
        '4': 'Чт',
        '5': 'Пт',
        '6': 'Сб',
        'other': 'Вс',
      },
    );
    return '$_temp0';
  }

  @override
  String sportPickWeekdays(int count) {
    return 'Выбери дней: ровно $count.';
  }

  @override
  String get sportMonthTitle => 'План на месяц';

  @override
  String sportMonthProgress(int day, int week) {
    return 'День $day из 28 · Неделя $week';
  }

  @override
  String get sportLegendDone => 'сделано';

  @override
  String get sportLegendWorkout => 'тренировка';

  @override
  String get sportLegendRest => 'отдых';

  @override
  String get sportToday => 'Сегодня';

  @override
  String get sportRestToday => 'Сегодня день отдыха';

  @override
  String sportNextOn(String when) {
    return 'Следующая тренировка: $when';
  }

  @override
  String sportWeekBadge(int week) {
    return 'Неделя $week';
  }

  @override
  String get sportRecoveryWeek => 'Неделя восстановления';

  @override
  String sportCardMeta(int minutes, int moves) {
    return '$minutes мин · упражнений: $moves';
  }

  @override
  String get sportMonthDoneTitle => 'Месяц завершён';

  @override
  String sportMonthDoneBody(int done) {
    return 'Сделано тренировок: $done. Перед следующим месяцем проверим ответы и уровень.';
  }

  @override
  String get sportNewMonth => 'Следующий месяц';

  @override
  String sportMonthCalendar(int done, int left) {
    return 'Календарь месяца: сделано $done, осталось $left';
  }

  @override
  String get sportWorkoutName_w1 => 'Мощный старт';

  @override
  String get sportWorkoutName_w2 => 'День ног';

  @override
  String get sportWorkoutName_w3 => 'Всё тело';

  @override
  String get sportWorkoutName_w4 => 'Волна энергии';

  @override
  String get sportWorkoutName_w5 => 'Сила и баланс';

  @override
  String get sportWorkoutName_p1 => 'Пробуждение центра';

  @override
  String get sportWorkoutName_p2 => 'Мягкий поток';

  @override
  String get sportWorkoutName_p3 => 'Осанка и дыхание';

  @override
  String get sportWorkoutName_p4 => 'Длинные линии';

  @override
  String get sportWorkoutName_p5 => 'Спокойная сила';

  @override
  String get sportWorkoutName_v1 => 'Знакомство со стеной';

  @override
  String get sportWorkoutName_v2 => 'Опора стены';

  @override
  String get sportWorkoutName_v3 => 'Поток у стены';

  @override
  String get sportWorkoutName_v4 => 'Ритм у стены';

  @override
  String get sportWorkoutName_v5 => 'Баланс у стены';

  @override
  String sportWorkoutMeta(String type, int minutes) {
    return '$type · ~$minutes мин';
  }

  @override
  String get sportDone => 'Готово';

  @override
  String get sportNextLabel => 'Следующая';

  @override
  String get sportEditAnswers => 'Изменить ответы';

  @override
  String get sportBlockedTitle => 'Сначала поговори с врачом';

  @override
  String get sportBlockedBody =>
      'Если врач ограничил нагрузки, мы не составляем план. Когда получишь разрешение, обнови ответы.';

  @override
  String get sportGentleNote =>
      'Мягкий план для беременности и периода после родов. Перед началом посоветуйся с врачом.';

  @override
  String get sportDraftNote =>
      'Упражнения и цифры ещё не проверены тренером. Если чувствуешь боль, остановись.';

  @override
  String get sportAllDone => 'Все тренировки этой недели выполнены.';

  @override
  String sportSetsReps(int sets, int reps) {
    return '$sets × $reps повт.';
  }

  @override
  String sportSetsSeconds(int sets, int seconds) {
    return '$sets × $seconds сек';
  }

  @override
  String sportRestSeconds(int seconds) {
    return 'Отдых $seconds сек';
  }

  @override
  String get sportStartWorkout => 'Начать тренировку';

  @override
  String get sportMusicNote =>
      'У видео своя музыка, её можно выключить кнопкой. Parla также подаёт сигналы.';

  @override
  String get sportVideoSoundOn => 'Звук видео включён';

  @override
  String get sportVideoSoundOff => 'Звук видео выключен';

  @override
  String get sportSoundOn => 'Звуковые сигналы включены';

  @override
  String get sportSoundOff => 'Звук выключен, только вибрация';

  @override
  String sportSetOf(int set, int sets) {
    return 'Подход $set из $sets';
  }

  @override
  String sportRepsNow(int reps) {
    return '$reps повторений';
  }

  @override
  String get sportPause => 'Пауза';

  @override
  String get sportResume => 'Продолжить';

  @override
  String get sportResting => 'Отдых';

  @override
  String sportNextUp(String name) {
    return 'Далее: $name';
  }

  @override
  String sportExerciseOf(int index, int total) {
    return 'Упражнение $index из $total';
  }

  @override
  String get sportFinishedTitle => 'Тренировка завершена';

  @override
  String sportFinishedBody(int minutes) {
    return '$minutes минут движения добавлены в записи за сегодня.';
  }

  @override
  String get sportBackToPlan => 'Вернуться к плану';

  @override
  String get sportQuit => 'Остановить тренировку';

  @override
  String get sportGetReady => 'Приготовься';

  @override
  String get sportPrevious => 'Предыдущее упражнение';

  @override
  String get sportNextMove => 'Дальше';

  @override
  String get sportStopTitle => 'Остановить тренировку?';

  @override
  String get sportStopBody => 'Она не будет отмечена как выполненная.';

  @override
  String get sportStopConfirm => 'Остановить';

  @override
  String get sportKeepGoing => 'Продолжить';

  @override
  String sportRepPace(int seconds) {
    return 'Примерно $seconds сек на повтор. Закончила раньше — нажми «Дальше».';
  }

  @override
  String get sportPrivacySynced =>
      'Твои ответы о спорте хранятся на сервере в зашифрованном виде, а на этом телефоне остаётся копия для работы без сети.';

  @override
  String get sportPrivacyDevice =>
      'Пока твои ответы о спорте хранятся только на этом телефоне. С обновлённым согласием на данные о здоровье они будут храниться на сервере в зашифрованном виде.';

  @override
  String get discoverLatest => 'Новые статьи';

  @override
  String get discoverAll => 'Все';

  @override
  String get expertSample => 'Пример';

  @override
  String get expertSampleNote => 'Это пример профиля, контакты не работают.';

  @override
  String get discoverJournal => 'Дневник';

  @override
  String get discoverJournalHint => 'Только для тебя, на этом телефоне';

  @override
  String get journalIntro =>
      'Пиши о своём дне. Записи хранятся только на этом телефоне в зашифрованном виде; команда Parla их не видит. При смене телефона или удалении приложения они пропадут. Чтобы сохранить: Профиль → Скачать мои данные.';

  @override
  String get journalNew => 'Новая запись';

  @override
  String get journalEmpty => 'Пока нет записей.';

  @override
  String get journalHint => 'Как прошёл день?';

  @override
  String get journalEntryTitle => 'Запись';

  @override
  String get journalSave => 'Сохранить';

  @override
  String get journalDelete => 'Удалить';

  @override
  String get journalDeleteTitle => 'Удалить запись?';

  @override
  String get journalDeleteBody => 'Восстановить будет нельзя.';

  @override
  String get journalFull =>
      'Дневник заполнен. Удали старую запись, чтобы добавить новую.';

  @override
  String get discoverSportHint => 'Твой план на неделю';

  @override
  String discoverArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count статьи',
      many: '$count статей',
      few: '$count статьи',
      one: '$count статья',
    );
    return '$_temp0';
  }

  @override
  String discoverRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рецепта',
      many: '$count рецептов',
      few: '$count рецепта',
      one: '$count рецепт',
    );
    return '$_temp0';
  }

  @override
  String get contentEmpty => 'Пока ничего нет. Скоро здесь появится.';

  @override
  String get contentOffline =>
      'Нет интернета, показана последняя загруженная версия.';

  @override
  String blogMeta(String category, int minutes) {
    return '$category · $minutes мин';
  }

  @override
  String blogReviewed(String date) {
    return 'Проверено специалистом · $date';
  }

  @override
  String get blogTips => 'Короткие шаги';

  @override
  String get catCare => 'Уход';

  @override
  String get catBeauty => 'Красота';

  @override
  String get catFashion => 'Мода';

  @override
  String get catHair => 'Волосы';

  @override
  String get specDermatologist => 'Дерматолог';

  @override
  String get specCosmetologist => 'Косметолог';

  @override
  String get specTrainer => 'Тренер';

  @override
  String get specDietitian => 'Диетолог';

  @override
  String get specTrichologist => 'Трихолог';

  @override
  String get specColorist => 'Колорист';

  @override
  String expertYears(int years) {
    return 'Опыт $years лет';
  }

  @override
  String get expertCall => 'Позвонить';

  @override
  String get expertWhatsapp => 'WhatsApp';

  @override
  String get expertInstagram => 'Instagram';

  @override
  String get expertsNote =>
      'Parla только знакомит со специалистами и не отвечает за их услуги. Связь идёт вне приложения, напрямую со специалистом; Parla не видит переписку.';

  @override
  String get nutritionHero => 'Красота начинается с тарелки';

  @override
  String get nutritionPlate => 'Тарелка дня';

  @override
  String nutritionPlateCount(int count, int total) {
    return '$count из $total групп';
  }

  @override
  String get groupVegetables => 'Овощи';

  @override
  String get groupFruit => 'Фрукты';

  @override
  String get groupProtein => 'Белок';

  @override
  String get groupWholeGrain => 'Цельные злаки';

  @override
  String get groupHealthyFat => 'Полезные жиры';

  @override
  String get groupDairy => 'Молочное';

  @override
  String nutritionWater(int count, int goal) {
    return 'Вода: $count из $goal стаканов';
  }

  @override
  String get nutritionNoCalories =>
      'На тарелке мы не считаем калории. Просто разнообразие: каждый день яркая тарелка.';

  @override
  String get nutritionTip => 'Совет дня';

  @override
  String get nutritionRecipes => 'Бьюти-рецепты';

  @override
  String get nutritionDisclaimer =>
      'Это общая информация, а не диета или медицинская рекомендация. Если у тебя особые потребности в питании, посоветуйся с диетологом.';

  @override
  String get nutritionPrivacySynced =>
      'Твои записи о тарелке хранятся на сервере в зашифрованном виде, а на этом телефоне остаётся копия для работы без сети.';

  @override
  String get nutritionPrivacyDevice =>
      'Пока твои записи о тарелке хранятся только на этом телефоне. С обновлённым согласием на данные о здоровье они будут храниться на сервере в зашифрованном виде.';

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get mealSnack => 'Перекус';

  @override
  String recipeMeta(String meal, int minutes, int servings) {
    return '$meal · $minutes мин · $servings порц.';
  }

  @override
  String get recipeIngredients => 'Ингредиенты';

  @override
  String get recipeSteps => 'Приготовление';

  @override
  String get recipeAddAll => 'Добавить ингредиенты в список покупок';

  @override
  String get recipeSave => 'Сохранить рецепт';

  @override
  String get recipeUnsave => 'Убрать из сохранённых';

  @override
  String get nutritionDailyRecipe => 'Рецепт дня';

  @override
  String get nutritionPlateIdeas => 'Дополни тарелку';

  @override
  String get nutritionPlateIdeasNote =>
      'Рецепты для групп, которых сегодня ещё не было.';

  @override
  String get nutritionSaved => 'Сохранённые';

  @override
  String recipeKcal(int kcal) {
    return '≈ $kcal ккал · 1 порция (примерно)';
  }

  @override
  String recipeAdded(int count) {
    return 'В список покупок добавлено: $count.';
  }

  @override
  String get skinCardTitle => 'Анализ кожи';

  @override
  String get skinCardBody => 'Проанализируй кожу заново, ответив на вопросы.';

  @override
  String get catBody => 'Тело';

  @override
  String get blogSources => 'Источники';

  @override
  String get blogRelated => 'Похожие статьи';

  @override
  String recipeAllergens(String list) {
    return 'Содержит: $list';
  }

  @override
  String get recipeNoAllergens => 'Нет ни одного из 14 основных аллергенов.';

  @override
  String get allergenGluten => 'глютен';

  @override
  String get allergenCrustaceans => 'ракообразные';

  @override
  String get allergenEgg => 'яйца';

  @override
  String get allergenFish => 'рыба';

  @override
  String get allergenPeanuts => 'арахис';

  @override
  String get allergenSoy => 'соя';

  @override
  String get allergenMilk => 'молоко';

  @override
  String get allergenNuts => 'орехи';

  @override
  String get allergenCelery => 'сельдерей';

  @override
  String get allergenMustard => 'горчица';

  @override
  String get allergenSesame => 'кунжут';

  @override
  String get allergenSulphites => 'сульфиты';

  @override
  String get allergenLupin => 'люпин';

  @override
  String get allergenMolluscs => 'моллюски';

  @override
  String bannerAd(String brand) {
    return 'Реклама · $brand';
  }

  @override
  String get bannerLeaveTitle => 'Переход на другой сайт';

  @override
  String bannerLeaveBody(String host) {
    return 'Сайт $host откроется в браузере. Parla не передаёт этому сайту никаких данных о тебе; у сайта свои правила конфиденциальности.';
  }

  @override
  String get bannerLeaveGo => 'Перейти';

  @override
  String get bannerLeaveCancel => 'Отмена';

  @override
  String get messagesTitle => 'Сообщения';

  @override
  String get messagesButton => 'Сообщения';

  @override
  String get messagesButtonUnread => 'Сообщения, есть новый ответ';

  @override
  String get messagesFromParla => 'От Parla';

  @override
  String get messagesNone => 'Пока нет объявлений.';

  @override
  String get supportTitle => 'Поддержка';

  @override
  String get supportIntro =>
      'Напиши вопрос, команда Parla ответит. Сообщения хранятся в зашифрованном виде и удаляются через 12 месяцев после последнего. Мы не даём медицинских советов: в срочных или серьёзных случаях обратись к врачу.';

  @override
  String get supportHint => 'Твоё сообщение';

  @override
  String get supportSend => 'Отправить';

  @override
  String get supportYou => 'Ты';

  @override
  String get supportTeam => 'Команда Parla';

  @override
  String get supportSent => 'Отправлено.';

  @override
  String get pushTitle => 'Уведомления';

  @override
  String get pushBody =>
      'Узнаешь, когда поддержка ответит. С согласием на маркетинг придут и новости Parla. Можно выключить в любой момент.';

  @override
  String get pushDenied =>
      'Уведомления не разрешены. Их можно включить в настройках телефона.';

  @override
  String get checkSuggestTitle => 'По твоему тесту';

  @override
  String get checkSuggestBody =>
      'По ответам теста тебе могут подойти эти фильтры. Добавлять или нет — решаешь ты.';

  @override
  String checkSuggestAdd(String name) {
    return 'Добавить: $name';
  }

  @override
  String get consentRefreshCardTitle => 'Текст согласия обновлён';

  @override
  String get consentRefreshCardBody =>
      'Есть новая версия согласия на данные о здоровье. Если прочитаешь и согласишься, твои рутины, списки, спорт и питание будут храниться и на сервере в зашифрованном виде. Если нет, они остаются только на этом телефоне.';

  @override
  String get consentRefreshOpen => 'Прочитать';

  @override
  String get consentRefreshTitle => 'Согласие на данные о здоровье';

  @override
  String get consentRefreshIntro =>
      'Это новая версия текста, с которым ты соглашалась. Согласие добровольное; его можно отозвать в любой момент в разделе «Приватность».';

  @override
  String get consentRefreshAgree => 'Согласна';

  @override
  String get consentRefreshLater => 'Не сейчас';

  @override
  String get consentRefreshDone => 'Согласие обновлено.';

  @override
  String get appearanceTitle => 'Оформление';

  @override
  String get appearanceSystem => 'Как в системе';

  @override
  String get appearanceLight => 'Светлое';

  @override
  String get appearanceDark => 'Тёмное';

  @override
  String get consentAiTitle => 'Персонализация с ИИ';

  @override
  String get aiConsentAgree => 'Согласна';

  @override
  String get aiConsentLater => 'Не сейчас';

  @override
  String get aiHealthNeeded =>
      'Сначала нужно согласие на обработку данных о здоровье. Его можно дать в разделе «Конфиденциальность».';

  @override
  String get aiOpenPrivacy => 'Открыть «Конфиденциальность»';

  @override
  String get aiBadge => 'Создано с помощью ИИ';

  @override
  String get aiDisclaimer =>
      'Это общие советы, они не заменяют врача или специалиста. Если появится боль, покраснение или дискомфорт, остановись и обратись к врачу.';

  @override
  String get aiWorking => 'Готовим, это может занять 20–30 секунд…';

  @override
  String get aiWorkingShort => 'Готовим, это может занять 10–15 секунд…';

  @override
  String get aiChooseAll => 'Выбери ответ на каждый вопрос.';

  @override
  String get error_ai_consent_required =>
      'Для этого нужны согласия на данные о здоровье и персонализацию с ИИ.';

  @override
  String get error_ai_limit => 'Лимит на сегодня исчерпан. Попробуй завтра.';

  @override
  String get error_ai_unavailable =>
      'ИИ сейчас не отвечает. Попробуй чуть позже.';

  @override
  String get error_auth_invalid_credentials => 'Неверная почта или пароль.';

  @override
  String get error_auth_too_many_attempts =>
      'Слишком много попыток. Попробуй через несколько минут.';

  @override
  String get error_auth_code_invalid => 'Код неверный или истёк.';

  @override
  String get error_auth_password_weak =>
      'Пароль должен быть не короче 8 символов.';

  @override
  String get error_auth_password_mismatch => 'Пароли не совпадают.';

  @override
  String get error_auth_email_invalid => 'Введи правильный адрес почты.';

  @override
  String get error_ai_not_allowed =>
      'Мы не составляем план с ИИ при ограничениях от врача, во время беременности или после родов. Обычный план учитывает твои ответы; согласуй тренировки с врачом.';

  @override
  String get coachRowTitle => 'ИИ-тренер: программа для тебя';

  @override
  String get coachRowActive => 'Используется план ИИ';

  @override
  String get coachTitle => 'ИИ-тренер';

  @override
  String get coachIntro =>
      'Мы добавим пару вопросов к твоим ответам, а ИИ составит 4-недельную программу из упражнений Parla. Ты увидишь её до начала.';

  @override
  String get coachNeedsQuiz =>
      'Сначала ответь на вопросы о спорте, потом ИИ-тренер составит программу.';

  @override
  String get coachExperience => 'Как давно ты регулярно тренируешься?';

  @override
  String get coachExpNone => 'Ещё не начинала';

  @override
  String get coachExpUnder6m => 'Меньше 6 месяцев';

  @override
  String get coachExp6to24m => '6 месяцев – 2 года';

  @override
  String get coachExpOver2y => 'Больше 2 лет';

  @override
  String get coachActivity => 'Насколько ты активна в течение дня?';

  @override
  String get coachActLow => 'Мало: в основном сижу';

  @override
  String get coachActSome => 'Средне: немного хожу каждый день';

  @override
  String get coachActActive => 'Много: работаю стоя или много хожу';

  @override
  String get coachEquipment => 'Что есть у тебя дома?';

  @override
  String get coachEqMat => 'Коврик';

  @override
  String get coachEqChair => 'Устойчивый стул';

  @override
  String get coachEqWall => 'Свободная стена';

  @override
  String get coachEqDumbbells => 'Лёгкие гантели';

  @override
  String get coachBuild => 'Составить программу';

  @override
  String get coachPreviewTitle => 'Твоя программа от ИИ';

  @override
  String coachWeek(int week) {
    return 'Неделя $week';
  }

  @override
  String get coachNotes => 'Заметки тренера';

  @override
  String get coachStart => 'Начать программу';

  @override
  String get coachUseRules => 'Перейти на готовый план';

  @override
  String get forYouTitle => 'Специально для тебя';

  @override
  String get forYouHint =>
      'Ответь на вопросы о лице, макияже, теле, руках и ногах, волосах и получи подходящие тебе типы средств и бренды.';

  @override
  String get forYouFace => 'Уход за лицом';

  @override
  String get forYouMakeup => 'Макияж';

  @override
  String get forYouBody => 'Тело';

  @override
  String get forYouHandsFeet => 'Руки и ноги';

  @override
  String get forYouHair => 'Волосы';

  @override
  String get forYouGet => 'Получить советы';

  @override
  String get forYouAgain => 'Ответить заново';

  @override
  String get forYouSteps => 'Твой уход';

  @override
  String get forYouMorning => 'Утро';

  @override
  String get forYouEvening => 'Вечер';

  @override
  String get forYouBoth => 'Утром и вечером';

  @override
  String get forYouWeekly => '1–2 раза в неделю';

  @override
  String get forYouAsNeeded => 'По необходимости';

  @override
  String get forYouAreaPrep => 'Подготовка';

  @override
  String get forYouAreaBase => 'Тон';

  @override
  String get forYouAreaConceal => 'Консилер';

  @override
  String get forYouAreaBrows => 'Брови';

  @override
  String get forYouAreaEyes => 'Глаза';

  @override
  String get forYouAreaCheeks => 'Скулы и щёки';

  @override
  String get forYouAreaLips => 'Губы';

  @override
  String get forYouAreaSet => 'Фиксация';

  @override
  String get forYouAvoid => 'Пока лучше отложить';

  @override
  String get forYouTips => 'Полезные советы';

  @override
  String get forYouCatalog => 'Товары в Parla';

  @override
  String get forYouExamples => 'Примеры брендов';

  @override
  String get forYouExampleNote =>
      'Примеры, названные ИИ, не реклама. Перед покупкой проверь состав.';

  @override
  String get forYouCheck => 'Проверить состав';

  @override
  String get forYouOpenShop => 'В магазин';

  @override
  String get forYouDoctorTitle => 'Сначала покажись врачу';

  @override
  String get forYouDoctorBody =>
      'Из-за выбранных признаков мы не предлагаем средства. Пусть дерматолог или врач проверит причину, потом возвращайся.';

  @override
  String get forYouSponsored => 'Реклама';

  @override
  String get forYouPrivacy =>
      'ИИ получает только выбранные ответы, возрастной диапазон и язык; не имя, почту или номер аккаунта. Результаты хранятся только на этом телефоне.';

  @override
  String get aiShort => 'ИИ';

  @override
  String get coachUseMine => 'Использовать мой план от ИИ';

  @override
  String get coachMyPlan => 'Мой план ИИ';

  @override
  String get sportReadyPlan => 'Готовый план';

  @override
  String get coachBodyTitle => 'Рост и вес (по желанию)';

  @override
  String get coachBodyIntro =>
      'Эти цифры остаются только в твоём телефоне: их не получает ни сервер, ни ИИ. ИИ узнаёт только выбранную цель.';

  @override
  String get coachHeight => 'Рост (см)';

  @override
  String get coachWeight => 'Вес (кг)';

  @override
  String get coachTarget => 'Желаемый вес (кг, по желанию)';

  @override
  String coachBodyFat(String percent) {
    return 'Примерный процент жира: $percent%';
  }

  @override
  String get coachBodyFatNote =>
      'Это примерный расчёт по росту, весу и возрасту (формула ИМТ). Он не учитывает мышечную массу и не является медицинским измерением.';

  @override
  String get coachHeightInvalid => 'Укажи рост от 140 до 210 см.';

  @override
  String get coachWeightInvalid => 'Укажи вес от 35 до 200 кг.';

  @override
  String coachTargetLow(String min) {
    return 'Эта цель ниже здорового веса. Выбери не меньше $min кг.';
  }

  @override
  String get coachUnderweight =>
      'Твой вес у нижней границы здорового диапазона, поэтому мы не предлагаем цель снижения веса. Если что-то беспокоит, поговори с врачом.';

  @override
  String get coachBodySkip => 'Пропустить';

  @override
  String get coachBodyDelete => 'Удалить мои цифры';

  @override
  String get coachBodyDeleted => 'Цифры удалены.';

  @override
  String get coachAim => 'Какая у тебя главная цель?';

  @override
  String get coachAimFatLoss => 'Сбросить жир, стать легче';

  @override
  String get coachAimMaintain => 'Сохранить форму';

  @override
  String get coachAimMuscle => 'Мышцы и сила';

  @override
  String get coachAimTone => 'Тонус и подтянутость';

  @override
  String get coachAimSuggested => 'Выбрали по твоим цифрам, можешь изменить.';

  @override
  String get coachAimNote =>
      'Сбросить жир только в одной зоне (руки, талия) нельзя. Программа укрепляет всё тело, а для выбранных зон добавляет упражнения на тонус.';

  @override
  String get coachPlace => 'Где ты тренируешься?';

  @override
  String get coachPlaceHome => 'Дома';

  @override
  String get coachPlaceGym => 'В зале';

  @override
  String get coachPlaceOutdoor => 'На улице';

  @override
  String get coachPlaceNote =>
      'Пока программа строится из домашних упражнений. Упражнения для зала добавим позже.';

  @override
  String get coachEqBand => 'Резиновая лента';

  @override
  String get coachEqKettlebell => 'Гиря';

  @override
  String get coachEqGym => 'Тренажёры в зале';

  @override
  String get coachAvoid => 'Чего хочешь избежать?';

  @override
  String get coachAvoidJumping => 'Прыжков и шума (колени, соседи)';

  @override
  String get coachAvoidFloor => 'Упражнений лёжа и на коленях';

  @override
  String get coachAvoidNone => 'Без разницы';

  @override
  String get coachFeel => 'Что хочешь чувствовать в теле?';

  @override
  String get coachFeelStrong => 'Силу';

  @override
  String get coachFeelLight => 'Лёгкость';

  @override
  String get coachFeelEnergetic => 'Энергию';

  @override
  String get coachFeelCalm => 'Спокойствие';

  @override
  String get coachEvent => 'Впереди особенный день?';

  @override
  String get coachEventWedding => 'Свадьба';

  @override
  String get coachEventHoliday => 'Отпуск';

  @override
  String get coachEventOther => 'Другой день';

  @override
  String get coachEventNone => 'Нет';

  @override
  String get coachEnergy => 'Сколько у тебя сейчас энергии?';

  @override
  String get coachEnergyLow => 'Мало';

  @override
  String get coachEnergyMedium => 'Средне';

  @override
  String get coachEnergyHigh => 'Много';

  @override
  String get skinProfileTitle => 'Твой профиль кожи';

  @override
  String get skinProfileSkinType => 'Тип кожи';

  @override
  String get skinProfileUndertone => 'Подтон (вероятно)';

  @override
  String get skinProfileSensitivity => 'Чувствительность';

  @override
  String get skinProfileSun => 'Солнце';

  @override
  String get skinProfileTextures => 'Подходящие текстуры';

  @override
  String get skinProfileIngredients => 'Компоненты, на которые стоит смотреть';

  @override
  String get skinProfileIngredientsNote =>
      'Это общие примеры. Любое новое средство сначала попробуй на небольшом участке.';

  @override
  String get skinProfileNote =>
      'Это подсказка на основе твоих ответов, а не медицинский осмотр. Если что-то в коже беспокоит, обратись к дерматологу.';

  @override
  String get skinProfileEmpty =>
      'Сначала ответь на вопросы о коже, чтобы увидеть профиль.';

  @override
  String get skinProfileRetake => 'Пройти тест заново';

  @override
  String get authContinueGoogle => 'Продолжить с Google';

  @override
  String get authContinueApple => 'Продолжить с Apple';

  @override
  String get authOrEmail => 'или по email';

  @override
  String get error_auth_social_unavailable =>
      'Этот способ входа пока не работает. Войди по email.';

  @override
  String get error_auth_social_email_unverified =>
      'Email этого аккаунта не подтверждён. Выбери другой аккаунт или войди по email.';

  @override
  String get error_auth_staff_use_password =>
      'Участники команды входят только по email и паролю.';

  @override
  String get error_auth_blocked =>
      'Вход в этот аккаунт закрыт. Напиши в поддержку.';
}
