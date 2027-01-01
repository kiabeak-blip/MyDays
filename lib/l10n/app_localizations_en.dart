// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MyDays';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navMembers => 'Members';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get navSettings => 'Settings';

  @override
  String get navMyTasks => 'My Tasks';

  @override
  String get navRewards => 'Rewards';

  @override
  String get starsThisWeek => 'stars this week';

  @override
  String get calendar => 'Calendar';

  @override
  String get calendarGregorian => 'Gregorian';

  @override
  String get calendarEthiopian => 'Ethiopian';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get recurringTasks => 'Recurring Tasks';

  @override
  String get scheduled => 'Scheduled';

  @override
  String get tasks => 'Tasks';

  @override
  String get noTasks => 'No tasks';

  @override
  String noTasksForMember(String name) {
    return 'No tasks for $name today';
  }

  @override
  String get enjoyWeekend => 'No tasks — enjoy the weekend!';

  @override
  String get addTask => 'Add Task';

  @override
  String get editTask => 'Edit Task';

  @override
  String get newTask => 'New Task';

  @override
  String get duplicateTask => 'Duplicate Task';

  @override
  String get duplicateTaskSub => 'Copy with new member/date';

  @override
  String get deleteTask => 'Delete task';

  @override
  String get deleteTaskConfirm => 'This cannot be undone.';

  @override
  String get applyChangesTo => 'Apply changes to…';

  @override
  String get applyChangesDesc =>
      'This is a recurring task. Do you want to update all occurrences, or only today and future dates?';

  @override
  String get allOccurrences => 'All occurrences';

  @override
  String get todayAndFuture => 'Today & future';

  @override
  String get taskTitleLabel => 'Task title *';

  @override
  String get taskTitleValidation => 'Please enter a title';

  @override
  String get descriptionOptional => 'Short description (optional)';

  @override
  String get checklist => 'Checklist';

  @override
  String get addStep => '+ Add step';

  @override
  String get checklistHint =>
      'Add steps for a young child to follow one by one';

  @override
  String get stepDescription => 'Step description…';

  @override
  String stepsDone(int done, int total) {
    return '$done/$total steps done';
  }

  @override
  String steps(int done, int total) {
    return '$done / $total steps';
  }

  @override
  String get repeats => 'Repeats';

  @override
  String get oneTime => 'One-time';

  @override
  String get daily => 'Daily';

  @override
  String get altDay => 'Alt Day';

  @override
  String get monFri => 'Mon – Fri';

  @override
  String get weekly => 'Weekly';

  @override
  String get startsFrom => 'Starts from';

  @override
  String get selectDays => 'Select days';

  @override
  String get tapToSelectDays => 'Tap to select specific days';

  @override
  String daysSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days selected',
      one: '1 day selected',
    );
    return '$_temp0';
  }

  @override
  String doneWithDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done — $count days',
      one: 'Done — 1 day',
    );
    return '$_temp0';
  }

  @override
  String get assignToMembers => 'Assign to family members';

  @override
  String get noMembersYet =>
      'No family members yet — add them from the Members tab.';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get remove => 'Remove';

  @override
  String get confirm => 'Confirm';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in';

  @override
  String get noAccount => 'Don\'t have an account? Register';

  @override
  String get familyName => 'Family name';

  @override
  String get createFamily => 'Create Family';

  @override
  String get joinFamily => 'Join Family';

  @override
  String get inviteCode => 'Invite code';

  @override
  String get joinWithCode => 'Join with code';

  @override
  String get members => 'Members';

  @override
  String get addMember => 'Add Member';

  @override
  String get editMember => 'Edit Member';

  @override
  String get removeMember => 'Remove member?';

  @override
  String removeMemberConfirm(String name) {
    return '$name will be removed from all tasks. This cannot be undone.';
  }

  @override
  String get nameLabel => 'Name *';

  @override
  String get nameValidation => 'Please enter a name';

  @override
  String get role => 'Role';

  @override
  String get childRole => 'Child';

  @override
  String get parentRole => 'Parent';

  @override
  String get colour => 'Colour';

  @override
  String get avatar => 'Choose avatar';

  @override
  String doneToday(int done, int total) {
    return '$done / $total done today';
  }

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get themeColour => 'Theme colour';

  @override
  String get memberColours => 'Member colours';

  @override
  String get familySettings => 'Family';

  @override
  String get allowChildAddTasks => 'Allow children to add tasks';

  @override
  String get inviteMembers => 'Invite members';

  @override
  String get inviteCode2 => 'Invite Code';

  @override
  String get signOut => 'Sign out';

  @override
  String get signedInAs => 'Signed in as';

  @override
  String get session => 'Session';

  @override
  String get account => 'Account';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountDesc =>
      'Permanently remove your account and all data';

  @override
  String get deleteAccountConfirm =>
      'This will permanently delete your account and remove you from your family group. This action cannot be undone.';

  @override
  String get signOutConfirm =>
      'You will need to sign in again to access your family data.';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get themes => 'Themes';

  @override
  String get familyColours => 'Family colours';

  @override
  String get copyCode => 'Copy code';

  @override
  String get inviteCodeCopied => 'Invite code copied!';

  @override
  String get regenerateCode => 'Regenerate code';

  @override
  String get regenerate => 'Regenerate';

  @override
  String get regenerateCodeConfirm =>
      'This creates a new invite code and makes the old one stop working. Anyone who only has the old code won\'t be able to join.';

  @override
  String get regenerateCodeDone => 'New invite code created';

  @override
  String get admin => 'Admin';

  @override
  String get assistant => 'Assistant';

  @override
  String get assistantGreeting =>
      'Hi! I\'m your family assistant 👋 I can help you manage tasks, check schedules, and create new tasks. What would you like to do?';

  @override
  String get setApiKey => 'Set API key';

  @override
  String get apiKeyTitle => 'Anthropic API Key';

  @override
  String get apiKeyDesc =>
      'Enter your Claude API key from console.anthropic.com. It\'s stored only on this device.';

  @override
  String get apiKeyHint => 'sk-ant-…';

  @override
  String get addApiKeyBanner =>
      'Add your Claude API key to enable the assistant.';

  @override
  String get askMeAnything => 'Ask me anything…';

  @override
  String get setApiKeyToStart => 'Set your API key to start';

  @override
  String get weekView => 'Week view';

  @override
  String get monthView => 'Month view';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get addTaskBtn => '+ Add task';

  @override
  String get addRecurring => '+ Recurring';

  @override
  String get tapIconToAdd => 'Tap the box to add an icon';

  @override
  String get noActionsAvailable => 'No actions available';

  @override
  String get askParentToEdit => 'Ask a parent to edit or delete tasks';

  @override
  String get familySetup => 'Family Setup';

  @override
  String get createNewFamily => 'Create a new family';

  @override
  String get createFamilyDesc =>
      'You\'ll be the family admin. Your family members join using an invite code.';

  @override
  String get familyNameHint => 'e.g. Our Family';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get yourName => 'Your name';

  @override
  String get fillAllFields => 'Please fill in all fields';

  @override
  String get joinExistingFamily => 'Join an existing family';

  @override
  String get joinFamilyDesc =>
      'Ask the family admin for the 6-character invite code.';

  @override
  String get lookUp => 'Look up';

  @override
  String get selectYourProfile => 'Select your profile:';

  @override
  String get noAvailableProfiles =>
      'No available profiles — ask the family admin to add one for you first.';

  @override
  String get enterFullCode => 'Enter the full 6-character code';

  @override
  String get codeNotFound => 'Code not found. Check with your admin.';

  @override
  String get thisIsMe => 'This is me';

  @override
  String get allTasks => 'All Tasks';

  @override
  String get allScopes => 'All scopes';

  @override
  String get allMembers => 'All members';

  @override
  String get noTasksYetCreate => 'No tasks yet\nTap + to create the first one';

  @override
  String get noTasksMatchFilter => 'No tasks match the filter';

  @override
  String get scopeDay => 'Day';

  @override
  String get scopeCustom => 'Custom';

  @override
  String get tapDaysToSelect => 'Tap days on the calendar to select them';

  @override
  String get clearAll => 'Clear all';

  @override
  String get selectAtLeastOneDay => 'Select at least one day';

  @override
  String get chooseIcon => 'Choose an icon';

  @override
  String get removeIcon => 'Remove icon';

  @override
  String get catBedroom => 'Bedroom';

  @override
  String get catKitchen => 'Kitchen';

  @override
  String get catCleaning => 'Cleaning';

  @override
  String get catStudy => 'Study';

  @override
  String get catHealth => 'Health';

  @override
  String get catFunOther => 'Fun & Other';

  @override
  String get noMembersAdd => 'No family members yet\nTap + to add someone';

  @override
  String get noMembersEmpty => 'No family members yet';

  @override
  String get noTasksToday => 'No tasks today';

  @override
  String get allDone => 'All done! 🎉';

  @override
  String get appTagline => 'Family Task Manager';

  @override
  String get orDivider => 'or';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get passwordTooShort => 'At least 6 characters';

  @override
  String get resetLinkDesc => 'Enter your email and we\'ll send a reset link.';

  @override
  String get resetLinkSent => 'Reset link sent! Check your email.';

  @override
  String get apiKeyLabel => 'API key';

  @override
  String get somethingWrong => 'Something went wrong:';

  @override
  String recurDaily(Object date) {
    return '🔁 Daily — from $date';
  }

  @override
  String recurAltDay(Object date) {
    return '🔁 Every other day — from $date';
  }

  @override
  String recurWeekdays(Object date) {
    return '🔁 Mon–Fri — from $date';
  }

  @override
  String recurWeekly(Object day) {
    return '🔁 Weekly ($day)';
  }

  @override
  String get recurringLabel => 'Recurring';

  @override
  String weekRange(Object start, Object end) {
    return 'Week: $start – $end';
  }

  @override
  String get customDays => 'Custom days';

  @override
  String customDatesList(Object dates) {
    return 'Custom: $dates';
  }

  @override
  String plusMore(int count) {
    return '+$count more';
  }
}
