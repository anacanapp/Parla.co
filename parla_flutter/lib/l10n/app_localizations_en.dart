// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Parla';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get languageName_az => 'Azərbaycanca';

  @override
  String get languageName_ru => 'Русский';

  @override
  String get languageName_en => 'English';

  @override
  String get continueButton => 'Continue';

  @override
  String get welcomeTitle => 'Your personal care guide';

  @override
  String get welcomeBody1 =>
      'Routines for your skin, hair and body, checked by experts.';

  @override
  String get welcomeBody2 =>
      'Scan a product and see what each ingredient does, with official sources.';

  @override
  String get welcomeBody3 =>
      'Sleep, water and movement: small habits tracked in one place.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get welcomeBrowse => 'Browse without an account';

  @override
  String get welcomeSignIn => 'I already have an account';

  @override
  String get ageTitle => 'What year were you born?';

  @override
  String get ageWhy =>
      'Parla is for people aged 18 and over. We only store the year, never the full date.';

  @override
  String get ageYearLabel => 'Birth year';

  @override
  String get ageInvalid => 'Enter a year between 1900 and this year.';

  @override
  String get ageBirthdayQuestion =>
      'Have you already had your birthday this year?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get underageTitle => 'Parla is for adults';

  @override
  String get underageBody =>
      'Parla is only available to people aged 18 and over. Nothing you entered has been stored.';

  @override
  String get close => 'Close';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInBody => 'Sign in with your email and password.';

  @override
  String get signInFailed => 'Sign-in failed. Please try again.';

  @override
  String get signInLegalNote =>
      'By creating an account you accept the Terms of use. How your data is processed is described in the Privacy policy.';

  @override
  String get authRegisterTitle => 'Create an account';

  @override
  String get authRegisterBody =>
      'Enter your email. We will send a code to confirm it, then you choose a password.';

  @override
  String get authResetTitle => 'Reset your password';

  @override
  String get authResetBody =>
      'Enter the email of your account. We will send a code, then you choose a new password.';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authPasswordRepeat => 'Repeat the password';

  @override
  String get authPasswordRule => 'At least 8 characters';

  @override
  String get authShowPassword => 'Show the password';

  @override
  String get authHidePassword => 'Hide the password';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authForgot => 'Forgot your password?';

  @override
  String get authToRegister => 'New here? Create an account';

  @override
  String get authToLogin => 'Already have an account? Sign in';

  @override
  String get authOldUser =>
      'Used to sign in with a code? Tap “Forgot your password?” once to set a password.';

  @override
  String get authSendCode => 'Send the code';

  @override
  String get authCode => '6-digit code';

  @override
  String authCodeSent(String email) {
    return 'We sent a code to $email. It is valid for 15 minutes.';
  }

  @override
  String get authCodeMissing =>
      'No code? Check the spam folder. If this email already has an account, sign in or reset the password.';

  @override
  String get authCheckCode => 'Continue';

  @override
  String get authChangeEmail => 'Change the email';

  @override
  String get authCreateAccount => 'Create the account';

  @override
  String get authSavePassword => 'Save the password';

  @override
  String get authPasswordSaved => 'Password saved. Sign in with it now.';

  @override
  String get countryTitle => 'Where do you live?';

  @override
  String get countryWhy =>
      'Your data is stored in your country\'s region. Parla opens in Azerbaijan first.';

  @override
  String get countryComingSoon => 'Coming soon';

  @override
  String get countryName_AZ => 'Azerbaijan';

  @override
  String get countryName_TR => 'Türkiye';

  @override
  String get countryName_KZ => 'Kazakhstan';

  @override
  String get countryName_UZ => 'Uzbekistan';

  @override
  String get consentTitle => 'Your choices';

  @override
  String get consentIntro =>
      'Each consent is separate and off by default. The app works without them, and you can change them any time in Settings → Privacy.';

  @override
  String get consentHealthTitle => 'Health-related answers';

  @override
  String get consentHealthHint =>
      'Needed only for the optional questions about skin conditions, allergies, pregnancy and medicines.';

  @override
  String get consentAnalyticsTitle => 'Usage statistics';

  @override
  String get consentMarketingTitle => 'News and tips by email';

  @override
  String consentVersion(String version) {
    return 'Text version: $version';
  }

  @override
  String get guestTitle => 'Product search';

  @override
  String get guestPlaceholder =>
      'Product search and scanning arrive in the next version.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get error_age_minor =>
      'Parla is only available to people aged 18 and over.';

  @override
  String get error_age_needs_confirmation =>
      'Please answer the birthday question.';

  @override
  String get error_age_invalid => 'Enter a valid birth year.';

  @override
  String get error_country_closed => 'Parla is not open in this country yet.';

  @override
  String get error_language_unsupported =>
      'This language is not supported yet.';

  @override
  String get error_profile_exists => 'Your profile already exists.';

  @override
  String get error_consent_outdated_version =>
      'The consent text has changed. Please review it again.';

  @override
  String get homeGreetingMorning => 'Good morning!';

  @override
  String get homeGreetingAfternoon => 'Good afternoon!';

  @override
  String get homeGreetingEvening => 'Good evening!';

  @override
  String get homeTagline => 'A little more you, every day.';

  @override
  String get homeProfileButton => 'Profile and privacy';

  @override
  String get routineSwitchLabel => 'Choose routine';

  @override
  String get routineMorning => 'Morning';

  @override
  String get routineEvening => 'Evening';

  @override
  String get routineMorningTitle => 'Morning routine';

  @override
  String get routineEveningTitle => 'Evening routine';

  @override
  String get stepStatusDone => 'Done';

  @override
  String stepMarkDone(String step) {
    return '$step: mark as done';
  }

  @override
  String stepMarkUndone(String step) {
    return '$step: done, tap to undo';
  }

  @override
  String routineDoneHeader(String routine) {
    return '$routine is ready';
  }

  @override
  String get routineDoneTitle => 'You glowed again today.';

  @override
  String get routineDoneBody =>
      'Every step is done. See you at the next routine.';

  @override
  String get routineRestart => 'Start again';

  @override
  String get habitsTitle => 'Today\'s habits';

  @override
  String get habitWater => 'Water';

  @override
  String habitWaterCount(int count, int goal) {
    return '$count of $goal glasses';
  }

  @override
  String get habitWaterAdd => 'Add a glass';

  @override
  String get habitWaterRemove => 'Remove a glass';

  @override
  String get habitSleep => 'Sleep';

  @override
  String get habitMove => 'Movement';

  @override
  String get habitNoEntry => 'Nothing logged yet';

  @override
  String get habitLog => 'Log';

  @override
  String get navMenuLabel => 'Main menu';

  @override
  String get navToday => 'Today';

  @override
  String get comingSoon => 'This part arrives in the next version.';

  @override
  String get routineMorningEyebrow => 'MORNING ROUTINE';

  @override
  String get routineEveningEyebrow => 'EVENING ROUTINE';

  @override
  String get routineStatusStart => 'Let\'s begin';

  @override
  String routineStatusLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left steps to go',
      one: '1 step to go',
    );
    return '$_temp0';
  }

  @override
  String get routineStatusDone => 'All done';

  @override
  String routineMinutesLeft(int minutes) {
    return 'About $minutes min left';
  }

  @override
  String routineProgressLabel(String routine, int done, int total) {
    return '$routine: $done of $total steps done';
  }

  @override
  String get quizIntroTitle => 'Let\'s get to know you.';

  @override
  String get quizIntroBody =>
      'A few questions about your skin, hair and daily rhythm. It takes about 3 minutes.';

  @override
  String get quizStart => 'Let\'s start';

  @override
  String get quizLater => 'Later';

  @override
  String quizProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get quizMultipleHint => 'You can choose several';

  @override
  String quizMaxHint(int count) {
    return 'Choose up to $count';
  }

  @override
  String get quizNext => 'Next';

  @override
  String get quizBack => 'Back';

  @override
  String get quizDecline => 'I\'d rather not answer';

  @override
  String get quizFinish => 'Finish';

  @override
  String get healthGateTitle => 'A few sensitive questions';

  @override
  String get healthGateBody =>
      'The next questions are about skin diagnoses, allergies, pregnancy and medicines. They help keep your routine safe. Your answers are encrypted and stored only with your consent.';

  @override
  String get healthGateAgree => 'I agree, continue';

  @override
  String get healthGateSkip => 'Skip this section';

  @override
  String get healthGateSkipNote =>
      'If you skip, your routine will be built more cautiously.';

  @override
  String get redFlagTitle => 'Please show this to a doctor';

  @override
  String get redFlagBody =>
      'The sign you noted may need a doctor\'s examination. Parla does not diagnose and does not replace a doctor. We recommend seeing a dermatologist.';

  @override
  String get redFlagOk => 'I understand';

  @override
  String get redFlagSwelling =>
      'If breathing gets difficult or the swelling grows quickly, call emergency services right away.';

  @override
  String get resultTitle => 'Your routine is ready';

  @override
  String get resultSkin => 'Skin';

  @override
  String get resultHair => 'Hair';

  @override
  String get resultGoals => 'Concerns';

  @override
  String get resultSeeRoutine => 'Show my routine';

  @override
  String get recheckTitle => 'Is your answer still right?';

  @override
  String recheckSkinBody(String answer, int months) {
    return 'About pregnancy, you answered “$answer” in the quiz $months months ago. Your routine is built around it.';
  }

  @override
  String recheckSportBody(String answer, int months) {
    return 'In the sport questions you answered “$answer” $months months ago. That is why your plan is gentle.';
  }

  @override
  String get recheckYes => 'Yes, still true';

  @override
  String get recheckChange => 'It has changed';

  @override
  String get recheckRemove => 'Delete my answer';

  @override
  String get recheckChooseTitle => 'What is it now?';

  @override
  String get recheckSaved => 'Saved.';

  @override
  String get recheckPrivacy =>
      'Your answer is stored encrypted and only used for your routine and plan. If you delete it, your routine stays careful.';

  @override
  String get homeFocusTitle => 'Today\'s focus';

  @override
  String get homeFocusSub => 'From your routine';

  @override
  String get homeFocusDone =>
      'Today\'s routine is done. Take a moment for yourself.';

  @override
  String get homeFocusOpen => 'Open routine';

  @override
  String homeFocusSteps(int done, int total) {
    return '$done / $total steps';
  }

  @override
  String get homePulse => 'At a glance';

  @override
  String get homeLater => 'More';

  @override
  String get homeQuizTitle => 'Let\'s personalise your routine';

  @override
  String get homeQuizBody => 'A 3-minute quiz and your routine adapts to you.';

  @override
  String get homeQuizStart => 'Start the quiz';

  @override
  String get homeQuizNewTitle => '4 new questions in the quiz';

  @override
  String get homeQuizNewBody =>
      'About flushing, marks and how your skin reacts to the sun. It takes a minute and fine-tunes your routine.';

  @override
  String get homeQuizNewStart => 'Answer';

  @override
  String get homeQuizNewLater => 'Later';

  @override
  String get error_consent_health_required =>
      'These answers need the health consent.';

  @override
  String get privacyTitle => 'Privacy centre';

  @override
  String get privacyIntro =>
      'Your data, your choices. Every right is one tap away.';

  @override
  String get profileAccountTitle => 'Your account';

  @override
  String get profileAccountNote => 'We don\'t ask your name · email only';

  @override
  String get profileEmailLabel => 'Email';

  @override
  String get profileAgeLabel => 'Age';

  @override
  String get profileCountryLabel => 'Country';

  @override
  String get profileLanguageLabel => 'Language';

  @override
  String get privacyConsentsTitle => 'Consents';

  @override
  String get privacyHealthWithdrawTitle => 'Withdraw the health consent?';

  @override
  String get privacyHealthWithdrawBody =>
      'Your health answers and the server copy of your own routines will be deleted right away, and your routine will be built more cautiously. Your own routines stay on this phone. You can give the consent again later.';

  @override
  String get privacyWithdraw => 'Withdraw and delete';

  @override
  String get privacyCancel => 'Cancel';

  @override
  String get privacyExportTitle => 'Download my data';

  @override
  String get privacyExportBody =>
      'A file with everything Parla stores about you, plus the habit entries, your own routines and your journal on this phone. It is created now and is not kept on our servers.';

  @override
  String get privacyExportButton => 'Create file';

  @override
  String get privacyLegalTitle => 'Legal documents';

  @override
  String get privacySignOut => 'Sign out';

  @override
  String get privacyDeleteTitle => 'Delete account';

  @override
  String get deleteTitle => 'Delete your account?';

  @override
  String get deleteWhatGoes =>
      'Deleted right away: your profile, quiz and health answers, your own routines kept on the server, your shopping list, your fitness and plate entries (with their encryption key), your support conversations and your sign-in account. Your habit entries, journal and saved recipes on this phone are deleted too.';

  @override
  String get deleteWhatStays =>
      'Kept without your email and unlinked from your account: your consent history (3 years) and security log entries (1 year) as proof, and your orders (if any) for accounting.';

  @override
  String get deleteExportFirst => 'Download my data first';

  @override
  String deleteConfirmLabel(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get deleteConfirmWord => 'DELETE';

  @override
  String get deleteButton => 'Delete my account';

  @override
  String get deletedTitle => 'Your account is deleted';

  @override
  String get deletedBody =>
      'Thank you for being with us. You are always welcome back.';

  @override
  String get legalTitle => 'Legal documents';

  @override
  String get legalMedicalTitle => 'Not medical advice';

  @override
  String get legalMedicalBody =>
      'Parla offers care guidance. It does not diagnose, treat or replace a doctor. For skin conditions or worrying signs, see a dermatologist.';

  @override
  String get legalPolicyTitle => 'Privacy policy and terms';

  @override
  String get legalPolicyBody =>
      'These documents are being prepared with a lawyer and will appear here before launch.';

  @override
  String get legalPrivacyPolicy => 'Privacy policy';

  @override
  String get legalTerms => 'Terms of use';

  @override
  String get legalConsentsTitle => 'Consent texts';

  @override
  String get habitEdit => 'Edit';

  @override
  String get habitSleepSheetTitle => 'How long did you sleep last night?';

  @override
  String get habitMoveSheetTitle => 'How long did you move today?';

  @override
  String habitSleepHours(String hours) {
    return '$hours h';
  }

  @override
  String habitMoveMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get habitLess => 'Less';

  @override
  String get habitMore => 'More';

  @override
  String get habitSave => 'Save';

  @override
  String get habitClearEntry => 'Remove entry';

  @override
  String get habitsScreenTitle => 'Routine';

  @override
  String get habitsScreenIntro => 'Small steps, at your own pace.';

  @override
  String get habitsToday => 'Today';

  @override
  String get habitsWeekTitle => 'Last 7 days';

  @override
  String get habitsWeekCare => 'Days you made time for your routine';

  @override
  String habitsWeekCareValue(int days) {
    return '$days of 7 days';
  }

  @override
  String get habitsWeekNone => 'Nothing logged yet';

  @override
  String habitsWeekWaterValue(String glasses) {
    return 'On average $glasses glasses a day';
  }

  @override
  String habitsWeekSleepValue(String hours, int nights) {
    return 'On average $hours h, $nights nights logged';
  }

  @override
  String habitsWeekMoveValue(int minutes, int days) {
    return '$minutes min in total, on $days days';
  }

  @override
  String get habitsPrivacyNote =>
      'Your habit entries are kept only on this phone and are never sent to our server. Entries older than 90 days are deleted automatically.';

  @override
  String get privacyHabitsTitle => 'Habit entries on this phone';

  @override
  String get privacyHabitsBody =>
      'Water, sleep, movement and routine entries are kept only on this phone. You can delete them at any time.';

  @override
  String get privacyHabitsDelete => 'Delete entries';

  @override
  String get privacyHabitsDeleteTitle => 'Delete your habit entries?';

  @override
  String get privacyHabitsDeleteBody =>
      'All water, sleep, movement and routine entries on this phone will be deleted. This cannot be undone.';

  @override
  String get privacyHabitsDeleted => 'Habit entries deleted.';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get remindersIntro =>
      'Your phone shows the reminders itself; nothing is sent to a server. You can turn them off at any time.';

  @override
  String get remindersOpen => 'Set up';

  @override
  String get remindersSummaryOff => 'All off';

  @override
  String remindersSummaryOn(int count) {
    return '$count on';
  }

  @override
  String get reminderMorningTitle => 'Morning routine';

  @override
  String get reminderEveningTitle => 'Evening routine';

  @override
  String get reminderSleepTitle => 'Sleep entry';

  @override
  String get reminderMorningBody => 'Time for your morning routine.';

  @override
  String get reminderEveningBody => 'Time for your evening routine.';

  @override
  String get reminderSleepBody => 'Would you like to log last night?';

  @override
  String reminderAt(String time) {
    return 'At $time';
  }

  @override
  String get reminderChangeTime => 'Change time';

  @override
  String get reminderTimeSheetTitle => 'When should we remind you?';

  @override
  String get reminderPermissionDenied =>
      'Notifications are not allowed. You can allow them in your phone\'s settings.';

  @override
  String get remindersNote =>
      'The texts are neutral and show no health information on the lock screen. A reminder may arrive a few minutes late.';

  @override
  String get productsTitle => 'Check a product';

  @override
  String get productsIntro =>
      'Type a product name or brand and look at its ingredients.';

  @override
  String get productsSearchLabel => 'Product name or brand';

  @override
  String get productsSearchButton => 'Search';

  @override
  String get productsQueryTooShort => 'Type at least 2 letters.';

  @override
  String get productsNotFoundTitle => 'Nothing found';

  @override
  String get productsNotFoundBody =>
      'Try another spelling or the brand name. Not every product is in the database yet.';

  @override
  String get productsSourceObf => 'Open Beauty Facts';

  @override
  String get productsSourceParla => 'Parla catalogue';

  @override
  String get error_product_query_invalid =>
      'A search needs 2 to 80 characters.';

  @override
  String get error_product_source_unavailable =>
      'The product database is not answering right now. Please try again a little later.';

  @override
  String get productIngredientsTitle => 'Ingredients';

  @override
  String get productNoIngredients =>
      'There is no ingredient list for this product. Please check the package.';

  @override
  String productIngredientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingredients',
      one: '1 ingredient',
    );
    return '$_temp0';
  }

  @override
  String productListedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count have an EU entry',
      one: '1 has an EU entry',
    );
    return '$_temp0';
  }

  @override
  String get productStatusesMissing =>
      'Ingredient statuses are not loaded yet. For now only the ingredient list is shown.';

  @override
  String get productDataNotice =>
      'The ingredient list comes from a community database and may contain mistakes. Compare it with the package.';

  @override
  String productLegalNotice(String date) {
    return 'Statuses are based on the annexes of EU Regulation 1223/2009 (CosIng, $date). Names are matched automatically. This is not an Azerbaijani rule and not a safety assessment of the product.';
  }

  @override
  String get productAttribution =>
      'Product data: Open Beauty Facts, under the ODbL licence.';

  @override
  String get annexIIShort => 'EU: on the list of prohibited substances';

  @override
  String get annexIIIShort => 'EU: allowed with restrictions';

  @override
  String get annexIVShort => 'EU: allowed colorant';

  @override
  String get annexVShort => 'EU: allowed preservative';

  @override
  String get annexVIShort => 'EU: allowed UV filter';

  @override
  String annexEntry(String annex, String reference) {
    return 'Annex $annex, entry $reference';
  }

  @override
  String get annexConditionsLabel =>
      'Official conditions (as in CosIng, in English)';

  @override
  String get ingredientNoEntry => 'No separate entry found in the EU annexes';

  @override
  String ingredientSheetSource(String date) {
    return 'Source: CosIng, $date';
  }

  @override
  String get ingredientDetailsHint => 'Details';

  @override
  String get navRoutine => 'Routine';

  @override
  String get navCheck => 'Check';

  @override
  String get navSport => 'Fitness';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navProfile => 'Profile';

  @override
  String get sportTitle => 'Fitness';

  @override
  String get discoverTitle => 'Discover';

  @override
  String get discoverBlogs => 'Blogs';

  @override
  String get discoverBlogsHint => 'Care, beauty, fashion';

  @override
  String get discoverExperts => 'Experts';

  @override
  String get discoverExpertsHint => 'Dermatologists, cosmetologists';

  @override
  String get discoverNutrition => 'Nutrition';

  @override
  String get discoverNutritionHint => 'Daily plate and recipes';

  @override
  String get discoverShopping => 'Shopping list';

  @override
  String get discoverShoppingHint => 'Note what you need';

  @override
  String get discoverShop => 'Shop';

  @override
  String get discoverShopHint => 'Products from your routine';

  @override
  String get soonBadge => 'Soon';

  @override
  String get onboardingStepAbout => 'About you';

  @override
  String get onboardingStepAccount => 'Account';

  @override
  String get onboardingStepCountry => 'Country';

  @override
  String get onboardingStepPrivacy => 'Privacy';

  @override
  String get routineAreaFace => 'Face';

  @override
  String get routineAreaHair => 'Hair';

  @override
  String get routineAreaBody => 'Body';

  @override
  String get routineSlotMorning => 'Morning';

  @override
  String get routineSlotEvening => 'Evening';

  @override
  String get routineSlotWeekly => 'Weekly';

  @override
  String get routineWeeklyHint => 'Once a week. Ticks reset on Monday.';

  @override
  String get routineSlotEmpty => 'No steps for this time.';

  @override
  String get routineOwnButton => 'Your own';

  @override
  String get routineOwnSection => 'Your routines';

  @override
  String get routineOwnEmpty => 'Make your own routine and tick it off here.';

  @override
  String get routineOwnEveryDay => 'Every day';

  @override
  String routineOwnSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count steps',
      one: '1 step',
    );
    return '$_temp0';
  }

  @override
  String routineOwnEdit(String name) {
    return 'Edit: $name';
  }

  @override
  String get routineDayHabits => 'During the day';

  @override
  String get builderTitleNew => 'Make your own routine';

  @override
  String get builderTitleEdit => 'Edit routine';

  @override
  String get builderName => 'Name';

  @override
  String get builderNameHint => 'E.g. Sunday spa';

  @override
  String get builderArea => 'Area';

  @override
  String get builderWhen => 'When';

  @override
  String get builderEveryDay => 'Every day';

  @override
  String get builderOnceWeek => 'Once a week';

  @override
  String get builderSteps => 'Steps';

  @override
  String get builderStepHint => 'New step';

  @override
  String get builderAddStep => 'Add';

  @override
  String get builderSuggestions => 'Pick a ready step';

  @override
  String builderMoveUp(String step) {
    return 'Move up: $step';
  }

  @override
  String builderMoveDown(String step) {
    return 'Move down: $step';
  }

  @override
  String builderRemoveStep(String step) {
    return 'Remove: $step';
  }

  @override
  String get builderSave => 'Save routine';

  @override
  String get builderDelete => 'Delete routine';

  @override
  String get builderDeleteConfirm => 'Delete this routine?';

  @override
  String get builderDeleteYes => 'Delete';

  @override
  String get builderCancel => 'Cancel';

  @override
  String get builderNeedName => 'Give the routine a name.';

  @override
  String get builderNeedStep => 'Add at least one step.';

  @override
  String builderLimit(int count) {
    return 'At most $count steps.';
  }

  @override
  String get todayRoutinesTitle => 'Today\'s routines';

  @override
  String get todayRoutinesAll => 'All';

  @override
  String get todayRoutinesNone => 'No other routines for today.';

  @override
  String get builderPrivacySynced =>
      'Your own routines are kept encrypted on our server, with a copy on this phone for offline use.';

  @override
  String get builderPrivacyDevice =>
      'For now your own routines are kept only on this phone. With the updated health consent they will be kept encrypted on our server.';

  @override
  String get checkPrefsTitle => 'Your preferences';

  @override
  String get checkPrefsEdit => 'Change';

  @override
  String get checkPrefsEmpty =>
      'Pick what matters to you and we compare the ingredients with your picks.';

  @override
  String get checkPrefsAdd => 'Add preferences';

  @override
  String get checkPrefsSheetTitle => 'What matters to you?';

  @override
  String get checkPrefsSave => 'Save';

  @override
  String get checkBarcodeSoon => 'Barcode scanner · soon';

  @override
  String get checkRecentTitle => 'Recently checked';

  @override
  String get checkRecentClear => 'Clear';

  @override
  String get resultPrefsTitle => 'With your preferences';

  @override
  String resultPrefsSummary(int fits, int count) {
    return '$fits of $count of your picks fit';
  }

  @override
  String get resultPrefFits => 'Fits';

  @override
  String resultPrefContains(String names) {
    return 'Contains: $names';
  }

  @override
  String get resultPrefVeganFits => 'No known animal-derived ingredient found';

  @override
  String get resultPrefUnknown => 'Cannot check: no ingredient list';

  @override
  String get resultPrefsNone =>
      'Add your preferences and we compare the ingredients with them.';

  @override
  String get resultPrefsNote =>
      'Parla does not rate products or give scores. The match is based only on your picks and the ingredient list.';

  @override
  String get resultAddToList => 'Add to shopping list';

  @override
  String get resultInList => 'On your list';

  @override
  String get resultAdded => 'Added to your shopping list.';

  @override
  String shoppingCount(int bought, int total) {
    return '$bought of $total bought';
  }

  @override
  String get shoppingNewHint => 'New item';

  @override
  String get shoppingAdd => 'Add';

  @override
  String get shoppingEmpty => 'The list is empty. Note what you need here.';

  @override
  String get shoppingAreaOther => 'Other';

  @override
  String get shoppingFromCheck => 'From Check';

  @override
  String shoppingRemove(String title) {
    return 'Remove: $title';
  }

  @override
  String get shoppingRemoveBought => 'Remove bought';

  @override
  String shoppingFull(int count) {
    return 'The list can hold at most $count items.';
  }

  @override
  String get careListSynced =>
      'Your preferences and shopping list are kept encrypted on our server, with a copy on this phone for offline use.';

  @override
  String get careListDevice =>
      'For now your preferences and shopping list are kept only on this phone. With the updated health consent they will be kept encrypted on our server.';

  @override
  String get shopTitle => 'Parla Shop';

  @override
  String get shopBody =>
      'The products in your routine, in one tap. You will be able to order your shopping list directly and find products that fit your picks.';

  @override
  String get shopSoonCard => 'Parla Shop';

  @override
  String get shopSoonCardBody => 'See products from our partners';

  @override
  String get shopOpenList => 'See my shopping list';

  @override
  String get shopIntro =>
      'Products from partners. You buy on the partner\'s site; Parla passes on nothing about you.';

  @override
  String get shopAll => 'All';

  @override
  String get shopCategoryFace => 'Face';

  @override
  String get shopCategoryHair => 'Hair';

  @override
  String get shopCategoryBody => 'Body';

  @override
  String get shopCategoryMakeup => 'Make-up';

  @override
  String get shopCategoryOther => 'Other';

  @override
  String shopPrice(String price) {
    return '$price ₼';
  }

  @override
  String get shopVisitPartner => 'Go to the partner\'s site';

  @override
  String get shopPriceNote =>
      'Price and stock may change on the partner\'s site. Check the ingredients before you buy; if you have a skin problem, ask a doctor.';

  @override
  String get shopEmpty => 'No products yet. They will be here soon.';

  @override
  String get shopMyOrders => 'My orders';

  @override
  String get shopBuy => 'Buy';

  @override
  String get shopBuyTitle => 'Confirm your order';

  @override
  String shopBuyBody(String product, String price, String seller) {
    return '$product: $price. $seller You pay on Epoint\'s page; your card details never reach Parla.';
  }

  @override
  String get shopSellerParla => 'Sold by Parla.';

  @override
  String shopSellerBrand(String brand) {
    return 'Sold by $brand; Parla takes the payment.';
  }

  @override
  String get shopBuyGo => 'Go to payment';

  @override
  String get shopBuyError =>
      'The payment page did not open. Try again a little later.';

  @override
  String get shopTooMany =>
      'Too many orders started in the last hour. Try again a little later.';

  @override
  String get shopOrdersEmpty => 'No orders yet.';

  @override
  String shopOrderMeta(String number, String date, int quantity) {
    return '$number · $date · $quantity pcs';
  }

  @override
  String get shopOrderCreated => 'Waiting for payment';

  @override
  String get shopOrderPaid => 'Paid';

  @override
  String get shopOrderFailed => 'Payment failed';

  @override
  String get shopOrderShipped => 'Shipped';

  @override
  String get shopOrderDelivered => 'Delivered';

  @override
  String get shopOrderCancelled => 'Cancelled';

  @override
  String get shopOrderRefunded => 'Refunded';

  @override
  String get sportIntroTitle => 'A workout plan made for you';

  @override
  String get sportIntroBody =>
      'A few questions: goal, areas, the workouts you like. Then a weekly plan with sets, reps and a timer. Music plays from your own app.';

  @override
  String get sportStart => 'Start';

  @override
  String get sportNext => 'Next';

  @override
  String get sportNeedOne => 'Pick at least one.';

  @override
  String get sportQGoals => 'What is your goal?';

  @override
  String get sportQGoalsHint => 'Pick up to two';

  @override
  String get sportGoalTone => 'Tone and firmness';

  @override
  String get sportGoalMuscle => 'Build muscle';

  @override
  String get sportGoalFlexibility => 'Flexibility';

  @override
  String get sportGoalPosture => 'Posture';

  @override
  String get sportGoalEndurance => 'Endurance';

  @override
  String get sportGoalRelax => 'Unwind';

  @override
  String get sportQAreas => 'Which areas should we focus on?';

  @override
  String get sportAreasNote =>
      'Fat cannot be burned from one spot. These moves strengthen and tone those muscles.';

  @override
  String get sportAreaArms => 'Arms';

  @override
  String get sportAreaLegs => 'Legs';

  @override
  String get sportAreaCore => 'Abs and core';

  @override
  String get sportAreaGlutes => 'Glutes';

  @override
  String get sportAreaBack => 'Back';

  @override
  String get sportAreaFull => 'Full body';

  @override
  String get sportQTypes => 'Which workouts do you want?';

  @override
  String get sportTypeFitness => 'Fitness';

  @override
  String get sportTypePilates => 'Pilates';

  @override
  String get sportTypeWallPilates => 'Wall pilates';

  @override
  String get sportTypeStretching => 'Stretching';

  @override
  String get sportTypeCardio => 'Low-impact cardio';

  @override
  String get sportTypeFaceYoga => 'Face yoga';

  @override
  String get sportTypeYoga => 'Yoga';

  @override
  String get sportYogaMorning => 'Morning flow';

  @override
  String get sportYogaEvening => 'Evening calm';

  @override
  String get sportYogaStretch => 'Stretch & release';

  @override
  String sportSessionCardBody(int count, int minutes) {
    return '$count moves · about $minutes min';
  }

  @override
  String get sportYogaSafetyTitle => 'Before you start';

  @override
  String get sportYogaSafetyBody =>
      'Move slowly, don\'t hold your breath and stop if anything hurts. If you are pregnant, have high blood pressure or a back, knee or wrist injury, talk to a doctor first. If you noted an injury or pregnancy in the questions, poses that don\'t suit you are left out.';

  @override
  String sportFaceYogaCardBody(int minutes) {
    return '12 moves · about $minutes min. In front of a mirror, any time.';
  }

  @override
  String get sportFaceYogaSafetyTitle => 'Before you start';

  @override
  String get sportFaceYogaSafetyBody =>
      'Wash your hands, touch your skin lightly and don\'t pull it. Stop if anything hurts or feels uncomfortable. If you recently had a cosmetic procedure (Botox, fillers) or have jaw joint or skin problems, talk to a doctor first.';

  @override
  String get sportQLevel => 'What is your level?';

  @override
  String get sportLevelBeginner => 'Just starting';

  @override
  String get sportLevelIntermediate => 'Intermediate';

  @override
  String get sportLevelAdvanced => 'Experienced';

  @override
  String get sportQSchedule => 'How much time do you have?';

  @override
  String get sportDaysLabel => 'Days a week';

  @override
  String get sportMinutesLabel => 'One workout';

  @override
  String sportDays(int count) {
    return '$count days';
  }

  @override
  String sportMinutes(int count) {
    return '$count min';
  }

  @override
  String get sportDumbbells => 'I have dumbbells at home';

  @override
  String get sportQSafety => 'For your safety';

  @override
  String get sportSafetyIntro =>
      'These answers only remove moves that do not suit you from the plan.';

  @override
  String get sportPregnancyLabel => 'Pregnancy';

  @override
  String get sportPregNo => 'No';

  @override
  String get sportPregPregnant => 'I am pregnant';

  @override
  String get sportPregPostpartum => 'Gave birth in the last 6 months';

  @override
  String get sportInjuriesLabel => 'Pain or injury';

  @override
  String get sportInjKnee => 'Knee';

  @override
  String get sportInjBack => 'Lower back';

  @override
  String get sportInjShoulder => 'Shoulder';

  @override
  String get sportInjWrist => 'Wrist';

  @override
  String get sportDoctorLimit =>
      'A doctor limited exercise or asked me to check first';

  @override
  String get sportBuildPlan => 'Build my plan';

  @override
  String get sportWeekTitle => 'This week';

  @override
  String sportWeekProgress(int done, int total) {
    return '$done of $total workouts';
  }

  @override
  String sportWorkoutTitle(int number) {
    return 'Workout $number';
  }

  @override
  String get sportWorkoutName_w6 => 'Easy stretch';

  @override
  String get sportWorkoutName_w7 => 'Week finale';

  @override
  String get sportWorkoutName_p6 => 'Soft flow';

  @override
  String get sportWorkoutName_p7 => 'Core finale';

  @override
  String get sportWorkoutName_v6 => 'Easy wall day';

  @override
  String get sportWorkoutName_v7 => 'Wall finale';

  @override
  String get sportEveryDay => 'Every day';

  @override
  String get sportWeekdaysLabel => 'Which days?';

  @override
  String sportWeekdaysHint(int count) {
    return 'Pick $count days. The days in between are for rest.';
  }

  @override
  String get sportEveryDayNote =>
      'Every day: two days a week are light stretching so your muscles can recover.';

  @override
  String sportWeekday(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '1': 'Mon',
        '2': 'Tue',
        '3': 'Wed',
        '4': 'Thu',
        '5': 'Fri',
        '6': 'Sat',
        'other': 'Sun',
      },
    );
    return '$_temp0';
  }

  @override
  String sportPickWeekdays(int count) {
    return 'Pick exactly $count days.';
  }

  @override
  String get sportMonthTitle => 'Monthly plan';

  @override
  String sportMonthProgress(int day, int week) {
    return 'Day $day of 28 · Week $week';
  }

  @override
  String get sportLegendDone => 'done';

  @override
  String get sportLegendWorkout => 'workout';

  @override
  String get sportLegendRest => 'rest';

  @override
  String get sportToday => 'Today';

  @override
  String get sportRestToday => 'Today is a rest day';

  @override
  String sportNextOn(String when) {
    return 'Next workout: $when';
  }

  @override
  String sportWeekBadge(int week) {
    return 'Week $week';
  }

  @override
  String get sportRecoveryWeek => 'Recovery week';

  @override
  String sportCardMeta(int minutes, int moves) {
    return '$minutes min · $moves moves';
  }

  @override
  String get sportMonthDoneTitle => 'Month complete';

  @override
  String sportMonthDoneBody(int done) {
    return '$done workouts done. Before the next month, let\'s check your answers and level.';
  }

  @override
  String get sportNewMonth => 'Next month';

  @override
  String sportMonthCalendar(int done, int left) {
    return 'Month calendar: $done workouts done, $left left';
  }

  @override
  String get sportWorkoutName_w1 => 'Strong start';

  @override
  String get sportWorkoutName_w2 => 'Leg day';

  @override
  String get sportWorkoutName_w3 => 'Full body';

  @override
  String get sportWorkoutName_w4 => 'Energy wave';

  @override
  String get sportWorkoutName_w5 => 'Strength and balance';

  @override
  String get sportWorkoutName_p1 => 'Core awakening';

  @override
  String get sportWorkoutName_p2 => 'Soft flow';

  @override
  String get sportWorkoutName_p3 => 'Posture and breath';

  @override
  String get sportWorkoutName_p4 => 'Long lines';

  @override
  String get sportWorkoutName_p5 => 'Quiet strength';

  @override
  String get sportWorkoutName_v1 => 'Meet the wall';

  @override
  String get sportWorkoutName_v2 => 'Wall support';

  @override
  String get sportWorkoutName_v3 => 'Wall flow';

  @override
  String get sportWorkoutName_v4 => 'Wall rhythm';

  @override
  String get sportWorkoutName_v5 => 'Wall balance';

  @override
  String sportWorkoutMeta(String type, int minutes) {
    return '$type · ~$minutes min';
  }

  @override
  String get sportDone => 'Done';

  @override
  String get sportNextLabel => 'Next up';

  @override
  String get sportEditAnswers => 'Update answers';

  @override
  String get sportBlockedTitle => 'Talk to your doctor first';

  @override
  String get sportBlockedBody =>
      'If a doctor limited exercise, we do not build a plan. Update your answers once you have the go-ahead.';

  @override
  String get sportGentleNote =>
      'A gentle plan for pregnancy and after birth. Check with your doctor before you start.';

  @override
  String get sportDraftNote =>
      'The moves and numbers have not been reviewed by a trainer yet. Stop if anything hurts.';

  @override
  String get sportAllDone => 'All of this week\'s workouts are done.';

  @override
  String sportSetsReps(int sets, int reps) {
    return '$sets × $reps reps';
  }

  @override
  String sportSetsSeconds(int sets, int seconds) {
    return '$sets × $seconds s';
  }

  @override
  String sportRestSeconds(int seconds) {
    return 'Rest $seconds s';
  }

  @override
  String get sportStartWorkout => 'Start workout';

  @override
  String get sportMusicNote =>
      'The videos have their own music; you can turn it off with the button. Parla also gives short signals.';

  @override
  String get sportVideoSoundOn => 'Video sound on';

  @override
  String get sportVideoSoundOff => 'Video sound off';

  @override
  String get sportSoundOn => 'Sound signals on';

  @override
  String get sportSoundOff => 'Sound off, vibration only';

  @override
  String sportSetOf(int set, int sets) {
    return 'Set $set of $sets';
  }

  @override
  String sportRepsNow(int reps) {
    return '$reps reps';
  }

  @override
  String get sportPause => 'Pause';

  @override
  String get sportResume => 'Resume';

  @override
  String get sportResting => 'Rest';

  @override
  String sportNextUp(String name) {
    return 'Next: $name';
  }

  @override
  String sportExerciseOf(int index, int total) {
    return 'Move $index of $total';
  }

  @override
  String get sportFinishedTitle => 'Workout done';

  @override
  String sportFinishedBody(int minutes) {
    return '$minutes minutes of movement were added to today\'s entries.';
  }

  @override
  String get sportBackToPlan => 'Back to the plan';

  @override
  String get sportQuit => 'Stop workout';

  @override
  String get sportGetReady => 'Get ready';

  @override
  String get sportPrevious => 'Previous move';

  @override
  String get sportNextMove => 'Next';

  @override
  String get sportStopTitle => 'Stop the workout?';

  @override
  String get sportStopBody => 'It won\'t be marked as done.';

  @override
  String get sportStopConfirm => 'Stop';

  @override
  String get sportKeepGoing => 'Keep going';

  @override
  String sportRepPace(int seconds) {
    return 'About $seconds s per rep. Done sooner? Tap “Next”.';
  }

  @override
  String get sportPrivacySynced =>
      'Your fitness answers are kept encrypted on our server, with a copy on this phone for offline use.';

  @override
  String get sportPrivacyDevice =>
      'For now your fitness answers are kept only on this phone. With the updated health consent they will be kept encrypted on our server.';

  @override
  String get discoverLatest => 'New articles';

  @override
  String get discoverAll => 'All';

  @override
  String get expertSample => 'Sample';

  @override
  String get expertSampleNote =>
      'This is a sample profile; the contacts do not work.';

  @override
  String get discoverJournal => 'Journal';

  @override
  String get discoverJournalHint => 'Just for you, on this phone';

  @override
  String get journalIntro =>
      'Write about your day. Entries are kept only on this phone, encrypted; the Parla team cannot see them. They are lost if you change phones or remove the app. To keep a copy: Profile → Download my data.';

  @override
  String get journalNew => 'New entry';

  @override
  String get journalEmpty => 'No entries yet.';

  @override
  String get journalHint => 'How was your day?';

  @override
  String get journalEntryTitle => 'Entry';

  @override
  String get journalSave => 'Save';

  @override
  String get journalDelete => 'Delete';

  @override
  String get journalDeleteTitle => 'Delete this entry?';

  @override
  String get journalDeleteBody => 'This cannot be undone.';

  @override
  String get journalFull =>
      'The journal is full. Delete an old entry to add a new one.';

  @override
  String get discoverSportHint => 'Your weekly plan';

  @override
  String discoverArticleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '$count article',
    );
    return '$_temp0';
  }

  @override
  String discoverRecipeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipes',
      one: '$count recipe',
    );
    return '$_temp0';
  }

  @override
  String get contentEmpty => 'Nothing here yet. Coming soon.';

  @override
  String get contentOffline => 'No connection, showing the last loaded copy.';

  @override
  String blogMeta(String category, int minutes) {
    return '$category · $minutes min';
  }

  @override
  String blogReviewed(String date) {
    return 'Reviewed by an expert · $date';
  }

  @override
  String get blogTips => 'Quick steps';

  @override
  String get catCare => 'Care';

  @override
  String get catBeauty => 'Beauty';

  @override
  String get catFashion => 'Fashion';

  @override
  String get catHair => 'Hair';

  @override
  String get specDermatologist => 'Dermatologist';

  @override
  String get specCosmetologist => 'Cosmetologist';

  @override
  String get specTrainer => 'Trainer';

  @override
  String get specDietitian => 'Dietitian';

  @override
  String get specTrichologist => 'Trichologist';

  @override
  String get specColorist => 'Hair colourist';

  @override
  String expertYears(int years) {
    return '$years years of experience';
  }

  @override
  String get expertCall => 'Call';

  @override
  String get expertWhatsapp => 'WhatsApp';

  @override
  String get expertInstagram => 'Instagram';

  @override
  String get expertsNote =>
      'Parla only introduces experts and is not responsible for their services. You contact them directly, outside the app; Parla does not see the conversation.';

  @override
  String get nutritionHero => 'Beauty starts on your plate';

  @override
  String get nutritionPlate => 'Today\'s plate';

  @override
  String nutritionPlateCount(int count, int total) {
    return '$count of $total groups';
  }

  @override
  String get groupVegetables => 'Vegetables';

  @override
  String get groupFruit => 'Fruit';

  @override
  String get groupProtein => 'Protein';

  @override
  String get groupWholeGrain => 'Whole grain';

  @override
  String get groupHealthyFat => 'Healthy fat';

  @override
  String get groupDairy => 'Dairy';

  @override
  String nutritionWater(int count, int goal) {
    return 'Water: $count of $goal glasses';
  }

  @override
  String get nutritionNoCalories =>
      'The plate does not count calories. Just variety: a colourful plate every day.';

  @override
  String get nutritionTip => 'Tip of the day';

  @override
  String get nutritionRecipes => 'Beauty recipes';

  @override
  String get nutritionDisclaimer =>
      'This is general information, not a diet or medical advice. If you have special dietary needs, talk to a dietitian.';

  @override
  String get nutritionPrivacySynced =>
      'Your plate entries are kept encrypted on our server, with a copy on this phone for offline use.';

  @override
  String get nutritionPrivacyDevice =>
      'For now your plate entries are kept only on this phone. With the updated health consent they will be kept encrypted on our server.';

  @override
  String get mealBreakfast => 'Breakfast';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Dinner';

  @override
  String get mealSnack => 'Snack';

  @override
  String recipeMeta(String meal, int minutes, int servings) {
    return '$meal · $minutes min · serves $servings';
  }

  @override
  String get recipeIngredients => 'Ingredients';

  @override
  String get recipeSteps => 'Method';

  @override
  String get recipeAddAll => 'Add the ingredients to my shopping list';

  @override
  String get recipeSave => 'Save recipe';

  @override
  String get recipeUnsave => 'Remove from saved';

  @override
  String get nutritionDailyRecipe => 'Today\'s pick';

  @override
  String get nutritionPlateIdeas => 'Fill your plate';

  @override
  String get nutritionPlateIdeasNote =>
      'Recipes for the groups you haven\'t had today.';

  @override
  String get nutritionSaved => 'Saved recipes';

  @override
  String recipeKcal(int kcal) {
    return '≈ $kcal kcal · 1 serving (approximate)';
  }

  @override
  String recipeAdded(int count) {
    return '$count items added to your shopping list.';
  }

  @override
  String get skinCardTitle => 'Skin analysis';

  @override
  String get skinCardBody => 'Analyse your skin again by answering questions.';

  @override
  String get catBody => 'Body';

  @override
  String get blogSources => 'Sources';

  @override
  String get blogRelated => 'Related articles';

  @override
  String recipeAllergens(String list) {
    return 'Contains: $list';
  }

  @override
  String get recipeNoAllergens => 'None of the 14 main allergens.';

  @override
  String get allergenGluten => 'gluten';

  @override
  String get allergenCrustaceans => 'crustaceans';

  @override
  String get allergenEgg => 'egg';

  @override
  String get allergenFish => 'fish';

  @override
  String get allergenPeanuts => 'peanuts';

  @override
  String get allergenSoy => 'soy';

  @override
  String get allergenMilk => 'milk';

  @override
  String get allergenNuts => 'tree nuts';

  @override
  String get allergenCelery => 'celery';

  @override
  String get allergenMustard => 'mustard';

  @override
  String get allergenSesame => 'sesame';

  @override
  String get allergenSulphites => 'sulphites';

  @override
  String get allergenLupin => 'lupin';

  @override
  String get allergenMolluscs => 'molluscs';

  @override
  String bannerAd(String brand) {
    return 'Ad · $brand';
  }

  @override
  String get bannerLeaveTitle => 'Leaving Parla';

  @override
  String bannerLeaveBody(String host) {
    return '$host will open in your browser. Parla sends this site nothing about you; the site has its own privacy rules.';
  }

  @override
  String get bannerLeaveGo => 'Open site';

  @override
  String get bannerLeaveCancel => 'Cancel';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get messagesButton => 'Messages';

  @override
  String get messagesButtonUnread => 'Messages, new reply';

  @override
  String get messagesFromParla => 'From Parla';

  @override
  String get messagesNone => 'No announcements yet.';

  @override
  String get supportTitle => 'Support';

  @override
  String get supportIntro =>
      'Write your question and the Parla team will reply. Messages are stored encrypted and deleted 12 months after the last one. We don\'t give medical advice: in urgent or serious cases, see a doctor.';

  @override
  String get supportHint => 'Your message';

  @override
  String get supportSend => 'Send';

  @override
  String get supportYou => 'You';

  @override
  String get supportTeam => 'Parla team';

  @override
  String get supportSent => 'Sent.';

  @override
  String get pushTitle => 'Notifications';

  @override
  String get pushBody =>
      'Get told when support replies. With the marketing consent you\'ll also get Parla news. You can turn this off any time.';

  @override
  String get pushDenied =>
      'Notifications are not allowed. You can turn them on in your phone settings.';

  @override
  String get checkSuggestTitle => 'Suggested from your quiz';

  @override
  String get checkSuggestBody =>
      'Based on your quiz answers, these filters may suit you. Adding them is up to you.';

  @override
  String checkSuggestAdd(String name) {
    return 'Add $name';
  }

  @override
  String get consentRefreshCardTitle => 'The consent text was updated';

  @override
  String get consentRefreshCardBody =>
      'There is a new version of the health data consent. If you read and agree, your routines, lists, sport and nutrition entries are also kept encrypted on the server. If not, they stay on this phone only.';

  @override
  String get consentRefreshOpen => 'Read';

  @override
  String get consentRefreshTitle => 'Health data consent';

  @override
  String get consentRefreshIntro =>
      'This is a new version of the text you agreed to. Agreeing is voluntary; you can withdraw at any time under Privacy.';

  @override
  String get consentRefreshAgree => 'I agree';

  @override
  String get consentRefreshLater => 'Not now';

  @override
  String get consentRefreshDone => 'Consent updated.';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get appearanceSystem => 'System';

  @override
  String get appearanceLight => 'Light';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get consentAiTitle => 'AI personalisation';

  @override
  String get aiConsentAgree => 'I agree';

  @override
  String get aiConsentLater => 'Not now';

  @override
  String get aiHealthNeeded =>
      'This needs your health data consent first. You can give it in Privacy.';

  @override
  String get aiOpenPrivacy => 'Open Privacy';

  @override
  String get aiBadge => 'Made with AI';

  @override
  String get aiDisclaimer =>
      'This is general advice and does not replace a doctor or specialist. If you feel pain, redness or discomfort, stop and see a doctor.';

  @override
  String get aiWorking => 'Working on it, this can take 20–30 seconds…';

  @override
  String get aiWorkingShort => 'Working on it, this can take 10–15 seconds…';

  @override
  String get aiChooseAll => 'Choose an answer for every question.';

  @override
  String get error_ai_consent_required =>
      'This needs the health data and AI personalisation consents.';

  @override
  String get error_ai_limit =>
      'You\'ve reached today\'s limit. Try again tomorrow.';

  @override
  String get error_ai_unavailable =>
      'The AI isn\'t answering right now. Try again a little later.';

  @override
  String get error_auth_invalid_credentials => 'Wrong email or password.';

  @override
  String get error_auth_too_many_attempts =>
      'Too many attempts. Try again in a few minutes.';

  @override
  String get error_auth_code_invalid => 'The code is wrong or has expired.';

  @override
  String get error_auth_password_weak =>
      'The password needs at least 8 characters.';

  @override
  String get error_auth_password_mismatch => 'The passwords do not match.';

  @override
  String get error_auth_email_invalid => 'Enter a valid email address.';

  @override
  String get error_ai_not_allowed =>
      'We don\'t build an AI plan with a doctor\'s limit, during pregnancy or after giving birth. The standard plan still follows your answers; agree on workouts with your doctor.';

  @override
  String get coachRowTitle => 'AI coach: a plan made for you';

  @override
  String get coachRowActive => 'The AI plan is in use';

  @override
  String get coachTitle => 'AI coach';

  @override
  String get coachIntro =>
      'We add a few questions to your sport answers, and the AI builds a 4-week programme from Parla\'s exercises. You\'ll see it before it starts.';

  @override
  String get coachNeedsQuiz =>
      'Answer the sport questions first, then the AI coach can build your plan.';

  @override
  String get coachExperience => 'How long have you trained regularly?';

  @override
  String get coachExpNone => 'I haven\'t started yet';

  @override
  String get coachExpUnder6m => 'Less than 6 months';

  @override
  String get coachExp6to24m => '6 months – 2 years';

  @override
  String get coachExpOver2y => 'More than 2 years';

  @override
  String get coachActivity => 'How active are you during the day?';

  @override
  String get coachActLow => 'Low: I sit most of the day';

  @override
  String get coachActSome => 'Some: I walk a bit every day';

  @override
  String get coachActActive => 'Active: I\'m on my feet or walk a lot';

  @override
  String get coachEquipment => 'What do you have at home?';

  @override
  String get coachEqMat => 'A mat';

  @override
  String get coachEqChair => 'A sturdy chair';

  @override
  String get coachEqWall => 'A free wall';

  @override
  String get coachEqDumbbells => 'Light dumbbells';

  @override
  String get coachBuild => 'Build my AI plan';

  @override
  String get coachPreviewTitle => 'Your AI plan';

  @override
  String coachWeek(int week) {
    return 'Week $week';
  }

  @override
  String get coachNotes => 'Coach\'s notes';

  @override
  String get coachStart => 'Start this plan';

  @override
  String get coachUseRules => 'Switch to the ready plan';

  @override
  String get forYouTitle => 'Just for you';

  @override
  String get forYouHint =>
      'Answer questions on face, make-up, body, hands and feet, and hair, and get product types and brands that suit you.';

  @override
  String get forYouFace => 'Face care';

  @override
  String get forYouMakeup => 'Make-up';

  @override
  String get forYouBody => 'Body';

  @override
  String get forYouHandsFeet => 'Hands and feet';

  @override
  String get forYouHair => 'Hair';

  @override
  String get forYouGet => 'Get my suggestions';

  @override
  String get forYouAgain => 'Answer again';

  @override
  String get forYouSteps => 'Your routine';

  @override
  String get forYouMorning => 'Morning';

  @override
  String get forYouEvening => 'Evening';

  @override
  String get forYouBoth => 'Morning and evening';

  @override
  String get forYouWeekly => '1–2 times a week';

  @override
  String get forYouAsNeeded => 'As needed';

  @override
  String get forYouAreaPrep => 'Prep';

  @override
  String get forYouAreaBase => 'Base';

  @override
  String get forYouAreaConceal => 'Concealer';

  @override
  String get forYouAreaBrows => 'Brows';

  @override
  String get forYouAreaEyes => 'Eyes';

  @override
  String get forYouAreaCheeks => 'Cheeks';

  @override
  String get forYouAreaLips => 'Lips';

  @override
  String get forYouAreaSet => 'Setting';

  @override
  String get forYouAvoid => 'Leave out for now';

  @override
  String get forYouTips => 'Helpful tips';

  @override
  String get forYouCatalog => 'Products on Parla';

  @override
  String get forYouExamples => 'Brand examples';

  @override
  String get forYouExampleNote =>
      'Examples named by the AI, not ads. Check the ingredients before you buy.';

  @override
  String get forYouCheck => 'Check it';

  @override
  String get forYouOpenShop => 'View in shop';

  @override
  String get forYouDoctorTitle => 'See a doctor first';

  @override
  String get forYouDoctorBody =>
      'Because of the signs you chose, we don\'t suggest products. Let a dermatologist or doctor check the cause, then come back.';

  @override
  String get forYouSponsored => 'Ad';

  @override
  String get forYouPrivacy =>
      'Only your chosen answers, age range and language go to the AI; not your name, email or account number. Results are kept on this phone only.';

  @override
  String get aiShort => 'AI';

  @override
  String get coachUseMine => 'Use my AI plan';

  @override
  String get coachMyPlan => 'My AI plan';

  @override
  String get sportReadyPlan => 'Ready plan';

  @override
  String get coachBodyTitle => 'Your height and weight (optional)';

  @override
  String get coachBodyIntro =>
      'These numbers stay on your phone only: neither the server nor the AI gets them. The AI only learns the aim you pick.';

  @override
  String get coachHeight => 'Height (cm)';

  @override
  String get coachWeight => 'Weight (kg)';

  @override
  String get coachTarget => 'Target weight (kg, optional)';

  @override
  String coachBodyFat(String percent) {
    return 'Estimated body fat: $percent%';
  }

  @override
  String get coachBodyFatNote =>
      'An estimate from your height, weight and age (BMI formula). It does not account for muscle and is not a medical measurement.';

  @override
  String get coachHeightInvalid => 'Enter a height between 140 and 210 cm.';

  @override
  String get coachWeightInvalid => 'Enter a weight between 35 and 200 kg.';

  @override
  String coachTargetLow(String min) {
    return 'This target is below a healthy weight. Pick at least $min kg.';
  }

  @override
  String get coachUnderweight =>
      'Your weight is at the low end of the healthy range, so we don\'t offer a weight-loss aim. If something worries you, talk to a doctor.';

  @override
  String get coachBodySkip => 'Skip';

  @override
  String get coachBodyDelete => 'Delete my numbers';

  @override
  String get coachBodyDeleted => 'Your numbers were deleted.';

  @override
  String get coachAim => 'What is your main aim?';

  @override
  String get coachAimFatLoss => 'Lose fat, feel lighter';

  @override
  String get coachAimMaintain => 'Keep my shape';

  @override
  String get coachAimMuscle => 'Muscle and strength';

  @override
  String get coachAimTone => 'Tone and firmness';

  @override
  String get coachAimSuggested =>
      'Picked from your numbers; change it if you like.';

  @override
  String get coachAimNote =>
      'Fat can\'t be lost from just one spot (arms, waist). The programme strengthens your whole body and adds toning moves for the areas you chose.';

  @override
  String get coachPlace => 'Where do you train?';

  @override
  String get coachPlaceHome => 'At home';

  @override
  String get coachPlaceGym => 'At the gym';

  @override
  String get coachPlaceOutdoor => 'Outdoors';

  @override
  String get coachPlaceNote =>
      'For now the programme uses home exercises. Gym exercises will come later.';

  @override
  String get coachEqBand => 'Resistance band';

  @override
  String get coachEqKettlebell => 'Kettlebell';

  @override
  String get coachEqGym => 'Gym machines';

  @override
  String get coachAvoid => 'What would you rather avoid?';

  @override
  String get coachAvoidJumping => 'Jumping and noise (knees, neighbours)';

  @override
  String get coachAvoidFloor => 'Lying and kneeling on the floor';

  @override
  String get coachAvoidNone => 'No preference';

  @override
  String get coachFeel => 'How do you want your body to feel?';

  @override
  String get coachFeelStrong => 'Strong';

  @override
  String get coachFeelLight => 'Light';

  @override
  String get coachFeelEnergetic => 'Energetic';

  @override
  String get coachFeelCalm => 'Calm';

  @override
  String get coachEvent => 'Is a special day coming up?';

  @override
  String get coachEventWedding => 'A wedding';

  @override
  String get coachEventHoliday => 'A holiday';

  @override
  String get coachEventOther => 'Another day';

  @override
  String get coachEventNone => 'No';

  @override
  String get coachEnergy => 'How is your energy these days?';

  @override
  String get coachEnergyLow => 'Low';

  @override
  String get coachEnergyMedium => 'Medium';

  @override
  String get coachEnergyHigh => 'High';

  @override
  String get skinProfileTitle => 'Your skin profile';

  @override
  String get skinProfileSkinType => 'Skin type';

  @override
  String get skinProfileUndertone => 'Undertone (likely)';

  @override
  String get skinProfileSensitivity => 'Sensitivity';

  @override
  String get skinProfileSun => 'Sun';

  @override
  String get skinProfileTextures => 'Textures that suit you';

  @override
  String get skinProfileIngredients => 'Ingredients to look for';

  @override
  String get skinProfileIngredientsNote =>
      'These are general examples. Try any new product on a small patch first.';

  @override
  String get skinProfileNote =>
      'This is a guide based on your answers, not a medical examination. If something about your skin worries you, see a dermatologist.';

  @override
  String get skinProfileEmpty =>
      'Answer the skin quiz first to see your skin profile.';

  @override
  String get skinProfileRetake => 'Take the quiz again';

  @override
  String get authContinueGoogle => 'Continue with Google';

  @override
  String get authContinueApple => 'Continue with Apple';

  @override
  String get authOrEmail => 'or with email';

  @override
  String get error_auth_social_unavailable =>
      'This sign-in option is not available yet. Sign in with email.';

  @override
  String get error_auth_social_email_unverified =>
      'This account’s email is not confirmed. Choose another account or sign in with email.';

  @override
  String get error_auth_staff_use_password =>
      'Team members sign in with email and password only.';

  @override
  String get error_auth_blocked =>
      'Sign-in to this account is blocked. Contact support.';
}
