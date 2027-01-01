// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'MyDays';

  @override
  String get navCalendar => 'Kalender';

  @override
  String get navMembers => 'Familj';

  @override
  String get navAssistant => 'Assistent';

  @override
  String get navSettings => 'Inställningar';

  @override
  String get navMyTasks => 'Mina uppgifter';

  @override
  String get navRewards => 'Belöningar';

  @override
  String get starsThisWeek => 'stjärnor denna vecka';

  @override
  String get calendar => 'Kalender';

  @override
  String get calendarGregorian => 'Gregoriansk';

  @override
  String get calendarEthiopian => 'Etiopisk';

  @override
  String get today => 'Idag';

  @override
  String get yesterday => 'Igår';

  @override
  String get tomorrow => 'Imorgon';

  @override
  String get recurringTasks => 'Återkommande uppgifter';

  @override
  String get scheduled => 'Schemalagda';

  @override
  String get tasks => 'Uppgifter';

  @override
  String get noTasks => 'Inga uppgifter';

  @override
  String noTasksForMember(String name) {
    return 'Inga uppgifter för $name idag';
  }

  @override
  String get enjoyWeekend => 'Inga uppgifter — njut av helgen!';

  @override
  String get addTask => 'Lägg till uppgift';

  @override
  String get editTask => 'Redigera uppgift';

  @override
  String get newTask => 'Ny uppgift';

  @override
  String get duplicateTask => 'Duplicera uppgift';

  @override
  String get duplicateTaskSub => 'Kopiera med ny medlem/datum';

  @override
  String get deleteTask => 'Ta bort uppgift';

  @override
  String get deleteTaskConfirm => 'Detta kan inte ångras.';

  @override
  String get applyChangesTo => 'Tillämpa ändringar på…';

  @override
  String get applyChangesDesc =>
      'Det här är en återkommande uppgift. Vill du uppdatera alla förekomster eller bara dagens och framtida datum?';

  @override
  String get allOccurrences => 'Alla förekomster';

  @override
  String get todayAndFuture => 'Idag och framåt';

  @override
  String get taskTitleLabel => 'Uppgiftstitel *';

  @override
  String get taskTitleValidation => 'Ange en titel';

  @override
  String get descriptionOptional => 'Kort beskrivning (valfri)';

  @override
  String get checklist => 'Checklista';

  @override
  String get addStep => '+ Lägg till steg';

  @override
  String get checklistHint =>
      'Lägg till steg för ett litet barn att följa ett i taget';

  @override
  String get stepDescription => 'Stegbeskrivning…';

  @override
  String stepsDone(int done, int total) {
    return '$done/$total steg klara';
  }

  @override
  String steps(int done, int total) {
    return '$done / $total steg';
  }

  @override
  String get repeats => 'Upprepas';

  @override
  String get oneTime => 'Engångs';

  @override
  String get daily => 'Dagligen';

  @override
  String get altDay => 'Varannan dag';

  @override
  String get monFri => 'Mån – Fre';

  @override
  String get weekly => 'Varje vecka';

  @override
  String get startsFrom => 'Börjar från';

  @override
  String get selectDays => 'Välj dagar';

  @override
  String get tapToSelectDays => 'Tryck för att välja specifika dagar';

  @override
  String daysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar valda',
      one: '1 dag vald',
    );
    return '$_temp0';
  }

  @override
  String doneWithDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Klar — $count dagar',
      one: 'Klar — 1 dag',
    );
    return '$_temp0';
  }

  @override
  String get assignToMembers => 'Tilldela familjemedlemmar';

  @override
  String get noMembersYet =>
      'Inga familjemedlemmar ännu — lägg till dem från fliken Familj.';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get cancel => 'Avbryt';

  @override
  String get delete => 'Ta bort';

  @override
  String get save => 'Spara';

  @override
  String get edit => 'Redigera';

  @override
  String get add => 'Lägg till';

  @override
  String get remove => 'Ta bort';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get signIn => 'Logga in';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get emailLabel => 'E-post';

  @override
  String get passwordLabel => 'Lösenord';

  @override
  String get signInWithGoogle => 'Logga in med Google';

  @override
  String get forgotPassword => 'Glömt lösenordet?';

  @override
  String get sendResetLink => 'Skicka återställningslänk';

  @override
  String get alreadyHaveAccount => 'Har du redan ett konto? Logga in';

  @override
  String get noAccount => 'Inget konto? Registrera dig';

  @override
  String get familyName => 'Familjenamn';

  @override
  String get createFamily => 'Skapa familj';

  @override
  String get joinFamily => 'Gå med i familj';

  @override
  String get inviteCode => 'Inbjudningskod';

  @override
  String get joinWithCode => 'Gå med med kod';

  @override
  String get members => 'Familj';

  @override
  String get addMember => 'Lägg till';

  @override
  String get editMember => 'Redigera medlem';

  @override
  String get removeMember => 'Ta bort medlem?';

  @override
  String removeMemberConfirm(String name) {
    return '$name tas bort från alla uppgifter. Detta kan inte ångras.';
  }

  @override
  String get nameLabel => 'Namn *';

  @override
  String get nameValidation => 'Ange ett namn';

  @override
  String get role => 'Roll';

  @override
  String get childRole => 'Barn';

  @override
  String get parentRole => 'Förälder';

  @override
  String get colour => 'Färg';

  @override
  String get avatar => 'Välj avatar';

  @override
  String doneToday(int done, int total) {
    return '$done / $total klara idag';
  }

  @override
  String get settings => 'Inställningar';

  @override
  String get appearance => 'Utseende';

  @override
  String get language => 'Språk';

  @override
  String get darkMode => 'Mörkt läge';

  @override
  String get lightMode => 'Ljust läge';

  @override
  String get themeColour => 'Temafärg';

  @override
  String get memberColours => 'Medlemsfärger';

  @override
  String get familySettings => 'Familj';

  @override
  String get allowChildAddTasks => 'Tillåt barn att lägga till uppgifter';

  @override
  String get inviteMembers => 'Bjud in medlemmar';

  @override
  String get inviteCode2 => 'Inbjudningskod';

  @override
  String get signOut => 'Logga ut';

  @override
  String get signedInAs => 'Inloggad som';

  @override
  String get session => 'Session';

  @override
  String get account => 'Konto';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String get deleteAccountDesc => 'Ta bort ditt konto och all data permanent';

  @override
  String get deleteAccountConfirm =>
      'Detta raderar ditt konto permanent och tar bort dig från din familjegrupp. Åtgärden kan inte ångras.';

  @override
  String get signOutConfirm =>
      'Du måste logga in igen för att komma åt din familjs data.';

  @override
  String get light => 'Ljust';

  @override
  String get dark => 'Mörkt';

  @override
  String get themes => 'Teman';

  @override
  String get familyColours => 'Familjefärger';

  @override
  String get copyCode => 'Kopiera kod';

  @override
  String get inviteCodeCopied => 'Inbjudningskod kopierad!';

  @override
  String get regenerateCode => 'Skapa ny kod';

  @override
  String get regenerate => 'Skapa ny';

  @override
  String get regenerateCodeConfirm =>
      'Detta skapar en ny inbjudningskod och gör att den gamla slutar fungera. Den som bara har den gamla koden kan inte gå med.';

  @override
  String get regenerateCodeDone => 'Ny inbjudningskod skapad';

  @override
  String get admin => 'Admin';

  @override
  String get assistant => 'Assistent';

  @override
  String get assistantGreeting =>
      'Hej! Jag är din familjeassistent 👋 Jag kan hjälpa dig hantera uppgifter och skapa nya. Vad vill du göra?';

  @override
  String get setApiKey => 'Ange API-nyckel';

  @override
  String get apiKeyTitle => 'Anthropic API-nyckel';

  @override
  String get apiKeyDesc =>
      'Ange din Claude API-nyckel från console.anthropic.com. Den lagras bara på den här enheten.';

  @override
  String get apiKeyHint => 'sk-ant-…';

  @override
  String get addApiKeyBanner =>
      'Lägg till din Claude API-nyckel för att aktivera assistenten.';

  @override
  String get askMeAnything => 'Fråga mig vad som helst…';

  @override
  String get setApiKeyToStart => 'Ange din API-nyckel för att börja';

  @override
  String get weekView => 'Veckovy';

  @override
  String get monthView => 'Månadsvy';

  @override
  String get week => 'Vecka';

  @override
  String get month => 'Månad';

  @override
  String get addTaskBtn => '+ Lägg till uppgift';

  @override
  String get addRecurring => '+ Återkommande';

  @override
  String get tapIconToAdd => 'Tryck på rutan för att lägga till en ikon';

  @override
  String get noActionsAvailable => 'Inga åtgärder tillgängliga';

  @override
  String get askParentToEdit =>
      'Be en förälder att redigera eller ta bort uppgifter';

  @override
  String get familySetup => 'Familjeinställning';

  @override
  String get createNewFamily => 'Skapa en ny familj';

  @override
  String get createFamilyDesc =>
      'Du blir familjens admin. Dina familjemedlemmar går med via en inbjudningskod.';

  @override
  String get familyNameHint => 't.ex. Vår familj';

  @override
  String get yourProfile => 'Din profil';

  @override
  String get yourName => 'Ditt namn';

  @override
  String get fillAllFields => 'Fyll i alla fält';

  @override
  String get joinExistingFamily => 'Gå med i en befintlig familj';

  @override
  String get joinFamilyDesc =>
      'Be familjens admin om den 6-teckens inbjudningskoden.';

  @override
  String get lookUp => 'Sök upp';

  @override
  String get selectYourProfile => 'Välj din profil:';

  @override
  String get noAvailableProfiles =>
      'Inga lediga profiler — be familjens admin att lägga till en åt dig först.';

  @override
  String get enterFullCode => 'Ange hela den 6-teckens koden';

  @override
  String get codeNotFound => 'Koden hittades inte. Kontrollera med din admin.';

  @override
  String get thisIsMe => 'Det här är jag';

  @override
  String get allTasks => 'Alla uppgifter';

  @override
  String get allScopes => 'Alla omfattningar';

  @override
  String get allMembers => 'Alla medlemmar';

  @override
  String get noTasksYetCreate =>
      'Inga uppgifter än\nTryck på + för att skapa den första';

  @override
  String get noTasksMatchFilter => 'Inga uppgifter matchar filtret';

  @override
  String get scopeDay => 'Dag';

  @override
  String get scopeCustom => 'Anpassad';

  @override
  String get tapDaysToSelect => 'Tryck på dagar i kalendern för att välja dem';

  @override
  String get clearAll => 'Rensa alla';

  @override
  String get selectAtLeastOneDay => 'Välj minst en dag';

  @override
  String get chooseIcon => 'Välj en ikon';

  @override
  String get removeIcon => 'Ta bort ikon';

  @override
  String get catBedroom => 'Sovrum';

  @override
  String get catKitchen => 'Kök';

  @override
  String get catCleaning => 'Städning';

  @override
  String get catStudy => 'Studier';

  @override
  String get catHealth => 'Hälsa';

  @override
  String get catFunOther => 'Kul & annat';

  @override
  String get noMembersAdd =>
      'Inga familjemedlemmar än\nTryck på + för att lägga till någon';

  @override
  String get noMembersEmpty => 'Inga familjemedlemmar än';

  @override
  String get noTasksToday => 'Inga uppgifter idag';

  @override
  String get allDone => 'Allt klart! 🎉';

  @override
  String get appTagline => 'Familjens uppgiftshanterare';

  @override
  String get orDivider => 'eller';

  @override
  String get invalidEmail => 'Ange en giltig e-post';

  @override
  String get passwordTooShort => 'Minst 6 tecken';

  @override
  String get resetLinkDesc =>
      'Ange din e-post så skickar vi en återställningslänk.';

  @override
  String get resetLinkSent => 'Återställningslänk skickad! Kolla din e-post.';

  @override
  String get apiKeyLabel => 'API-nyckel';

  @override
  String get somethingWrong => 'Något gick fel:';

  @override
  String recurDaily(Object date) {
    return '🔁 Dagligen — från $date';
  }

  @override
  String recurAltDay(Object date) {
    return '🔁 Varannan dag — från $date';
  }

  @override
  String recurWeekdays(Object date) {
    return '🔁 Mån–fre — från $date';
  }

  @override
  String recurWeekly(Object day) {
    return '🔁 Varje vecka ($day)';
  }

  @override
  String get recurringLabel => 'Återkommande';

  @override
  String weekRange(Object start, Object end) {
    return 'Vecka: $start – $end';
  }

  @override
  String get customDays => 'Anpassade dagar';

  @override
  String customDatesList(Object dates) {
    return 'Anpassat: $dates';
  }

  @override
  String plusMore(int count) {
    return '+$count till';
  }
}
