import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('am'),
    Locale('ar'),
    Locale('en'),
    Locale('sv')
  ];

  /// App name
  ///
  /// In en, this message translates to:
  /// **'MyDays'**
  String get appTitle;

  /// No description provided for @navCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get navCalendar;

  /// No description provided for @navMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get navMembers;

  /// No description provided for @navAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get navAssistant;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navMyTasks.
  ///
  /// In en, this message translates to:
  /// **'My Tasks'**
  String get navMyTasks;

  /// No description provided for @navRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get navRewards;

  /// No description provided for @starsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'stars this week'**
  String get starsThisWeek;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @calendarGregorian.
  ///
  /// In en, this message translates to:
  /// **'Gregorian'**
  String get calendarGregorian;

  /// No description provided for @calendarEthiopian.
  ///
  /// In en, this message translates to:
  /// **'Ethiopian'**
  String get calendarEthiopian;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @recurringTasks.
  ///
  /// In en, this message translates to:
  /// **'Recurring Tasks'**
  String get recurringTasks;

  /// No description provided for @scheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduled;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @noTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks'**
  String get noTasks;

  /// No description provided for @noTasksForMember.
  ///
  /// In en, this message translates to:
  /// **'No tasks for {name} today'**
  String noTasksForMember(String name);

  /// No description provided for @enjoyWeekend.
  ///
  /// In en, this message translates to:
  /// **'No tasks — enjoy the weekend!'**
  String get enjoyWeekend;

  /// No description provided for @addTask.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTask;

  /// No description provided for @editTask.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTask;

  /// No description provided for @newTask.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get newTask;

  /// No description provided for @duplicateTask.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Task'**
  String get duplicateTask;

  /// No description provided for @duplicateTaskSub.
  ///
  /// In en, this message translates to:
  /// **'Copy with new member/date'**
  String get duplicateTaskSub;

  /// No description provided for @deleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task'**
  String get deleteTask;

  /// No description provided for @deleteTaskConfirm.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteTaskConfirm;

  /// No description provided for @applyChangesTo.
  ///
  /// In en, this message translates to:
  /// **'Apply changes to…'**
  String get applyChangesTo;

  /// No description provided for @applyChangesDesc.
  ///
  /// In en, this message translates to:
  /// **'This is a recurring task. Do you want to update all occurrences, or only today and future dates?'**
  String get applyChangesDesc;

  /// No description provided for @allOccurrences.
  ///
  /// In en, this message translates to:
  /// **'All occurrences'**
  String get allOccurrences;

  /// No description provided for @todayAndFuture.
  ///
  /// In en, this message translates to:
  /// **'Today & future'**
  String get todayAndFuture;

  /// No description provided for @taskTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Task title *'**
  String get taskTitleLabel;

  /// No description provided for @taskTitleValidation.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get taskTitleValidation;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Short description (optional)'**
  String get descriptionOptional;

  /// No description provided for @checklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get checklist;

  /// No description provided for @addStep.
  ///
  /// In en, this message translates to:
  /// **'+ Add step'**
  String get addStep;

  /// No description provided for @checklistHint.
  ///
  /// In en, this message translates to:
  /// **'Add steps for a young child to follow one by one'**
  String get checklistHint;

  /// No description provided for @stepDescription.
  ///
  /// In en, this message translates to:
  /// **'Step description…'**
  String get stepDescription;

  /// No description provided for @stepsDone.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} steps done'**
  String stepsDone(int done, int total);

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} steps'**
  String steps(int done, int total);

  /// No description provided for @repeats.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get repeats;

  /// No description provided for @oneTime.
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get oneTime;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @altDay.
  ///
  /// In en, this message translates to:
  /// **'Alt Day'**
  String get altDay;

  /// No description provided for @monFri.
  ///
  /// In en, this message translates to:
  /// **'Mon – Fri'**
  String get monFri;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @startsFrom.
  ///
  /// In en, this message translates to:
  /// **'Starts from'**
  String get startsFrom;

  /// No description provided for @selectDays.
  ///
  /// In en, this message translates to:
  /// **'Select days'**
  String get selectDays;

  /// No description provided for @tapToSelectDays.
  ///
  /// In en, this message translates to:
  /// **'Tap to select specific days'**
  String get tapToSelectDays;

  /// No description provided for @daysSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day selected} other{{count} days selected}}'**
  String daysSelected(int count);

  /// No description provided for @doneWithDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Done — 1 day} other{Done — {count} days}}'**
  String doneWithDays(int count);

  /// No description provided for @assignToMembers.
  ///
  /// In en, this message translates to:
  /// **'Assign to family members'**
  String get assignToMembers;

  /// No description provided for @noMembersYet.
  ///
  /// In en, this message translates to:
  /// **'No family members yet — add them from the Members tab.'**
  String get noMembersYet;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get alreadyHaveAccount;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get noAccount;

  /// No description provided for @familyName.
  ///
  /// In en, this message translates to:
  /// **'Family name'**
  String get familyName;

  /// No description provided for @createFamily.
  ///
  /// In en, this message translates to:
  /// **'Create Family'**
  String get createFamily;

  /// No description provided for @joinFamily.
  ///
  /// In en, this message translates to:
  /// **'Join Family'**
  String get joinFamily;

  /// No description provided for @inviteCode.
  ///
  /// In en, this message translates to:
  /// **'Invite code'**
  String get inviteCode;

  /// No description provided for @joinWithCode.
  ///
  /// In en, this message translates to:
  /// **'Join with code'**
  String get joinWithCode;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @addMember.
  ///
  /// In en, this message translates to:
  /// **'Add Member'**
  String get addMember;

  /// No description provided for @editMember.
  ///
  /// In en, this message translates to:
  /// **'Edit Member'**
  String get editMember;

  /// No description provided for @removeMember.
  ///
  /// In en, this message translates to:
  /// **'Remove member?'**
  String get removeMember;

  /// No description provided for @removeMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from all tasks. This cannot be undone.'**
  String removeMemberConfirm(String name);

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name *'**
  String get nameLabel;

  /// No description provided for @nameValidation.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get nameValidation;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @childRole.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get childRole;

  /// No description provided for @parentRole.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get parentRole;

  /// No description provided for @colour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get colour;

  /// No description provided for @avatar.
  ///
  /// In en, this message translates to:
  /// **'Choose avatar'**
  String get avatar;

  /// No description provided for @doneToday.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} done today'**
  String doneToday(int done, int total);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @themeColour.
  ///
  /// In en, this message translates to:
  /// **'Theme colour'**
  String get themeColour;

  /// No description provided for @memberColours.
  ///
  /// In en, this message translates to:
  /// **'Member colours'**
  String get memberColours;

  /// No description provided for @familySettings.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get familySettings;

  /// No description provided for @allowChildAddTasks.
  ///
  /// In en, this message translates to:
  /// **'Allow children to add tasks'**
  String get allowChildAddTasks;

  /// No description provided for @inviteMembers.
  ///
  /// In en, this message translates to:
  /// **'Invite members'**
  String get inviteMembers;

  /// No description provided for @inviteCode2.
  ///
  /// In en, this message translates to:
  /// **'Invite Code'**
  String get inviteCode2;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as'**
  String get signedInAs;

  /// No description provided for @session.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get session;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove your account and all data'**
  String get deleteAccountDesc;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your account and remove you from your family group. This action cannot be undone.'**
  String get deleteAccountConfirm;

  /// No description provided for @signOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to access your family data.'**
  String get signOutConfirm;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @themes.
  ///
  /// In en, this message translates to:
  /// **'Themes'**
  String get themes;

  /// No description provided for @familyColours.
  ///
  /// In en, this message translates to:
  /// **'Family colours'**
  String get familyColours;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get copyCode;

  /// No description provided for @inviteCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Invite code copied!'**
  String get inviteCodeCopied;

  /// No description provided for @regenerateCode.
  ///
  /// In en, this message translates to:
  /// **'Regenerate code'**
  String get regenerateCode;

  /// No description provided for @regenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get regenerate;

  /// No description provided for @regenerateCodeConfirm.
  ///
  /// In en, this message translates to:
  /// **'This creates a new invite code and makes the old one stop working. Anyone who only has the old code won\'t be able to join.'**
  String get regenerateCodeConfirm;

  /// No description provided for @regenerateCodeDone.
  ///
  /// In en, this message translates to:
  /// **'New invite code created'**
  String get regenerateCodeDone;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @assistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get assistant;

  /// No description provided for @assistantGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'m your family assistant 👋 I can help you manage tasks, check schedules, and create new tasks. What would you like to do?'**
  String get assistantGreeting;

  /// No description provided for @setApiKey.
  ///
  /// In en, this message translates to:
  /// **'Set API key'**
  String get setApiKey;

  /// No description provided for @apiKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Anthropic API Key'**
  String get apiKeyTitle;

  /// No description provided for @apiKeyDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your Claude API key from console.anthropic.com. It\'s stored only on this device.'**
  String get apiKeyDesc;

  /// No description provided for @apiKeyHint.
  ///
  /// In en, this message translates to:
  /// **'sk-ant-…'**
  String get apiKeyHint;

  /// No description provided for @addApiKeyBanner.
  ///
  /// In en, this message translates to:
  /// **'Add your Claude API key to enable the assistant.'**
  String get addApiKeyBanner;

  /// No description provided for @askMeAnything.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything…'**
  String get askMeAnything;

  /// No description provided for @setApiKeyToStart.
  ///
  /// In en, this message translates to:
  /// **'Set your API key to start'**
  String get setApiKeyToStart;

  /// No description provided for @weekView.
  ///
  /// In en, this message translates to:
  /// **'Week view'**
  String get weekView;

  /// No description provided for @monthView.
  ///
  /// In en, this message translates to:
  /// **'Month view'**
  String get monthView;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @addTaskBtn.
  ///
  /// In en, this message translates to:
  /// **'+ Add task'**
  String get addTaskBtn;

  /// No description provided for @addRecurring.
  ///
  /// In en, this message translates to:
  /// **'+ Recurring'**
  String get addRecurring;

  /// No description provided for @tapIconToAdd.
  ///
  /// In en, this message translates to:
  /// **'Tap the box to add an icon'**
  String get tapIconToAdd;

  /// No description provided for @noActionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No actions available'**
  String get noActionsAvailable;

  /// No description provided for @askParentToEdit.
  ///
  /// In en, this message translates to:
  /// **'Ask a parent to edit or delete tasks'**
  String get askParentToEdit;

  /// No description provided for @familySetup.
  ///
  /// In en, this message translates to:
  /// **'Family Setup'**
  String get familySetup;

  /// No description provided for @createNewFamily.
  ///
  /// In en, this message translates to:
  /// **'Create a new family'**
  String get createNewFamily;

  /// No description provided for @createFamilyDesc.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be the family admin. Your family members join using an invite code.'**
  String get createFamilyDesc;

  /// No description provided for @familyNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Our Family'**
  String get familyNameHint;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourName;

  /// No description provided for @fillAllFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in all fields'**
  String get fillAllFields;

  /// No description provided for @joinExistingFamily.
  ///
  /// In en, this message translates to:
  /// **'Join an existing family'**
  String get joinExistingFamily;

  /// No description provided for @joinFamilyDesc.
  ///
  /// In en, this message translates to:
  /// **'Ask the family admin for the 6-character invite code.'**
  String get joinFamilyDesc;

  /// No description provided for @lookUp.
  ///
  /// In en, this message translates to:
  /// **'Look up'**
  String get lookUp;

  /// No description provided for @selectYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Select your profile:'**
  String get selectYourProfile;

  /// No description provided for @noAvailableProfiles.
  ///
  /// In en, this message translates to:
  /// **'No available profiles — ask the family admin to add one for you first.'**
  String get noAvailableProfiles;

  /// No description provided for @enterFullCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the full 6-character code'**
  String get enterFullCode;

  /// No description provided for @codeNotFound.
  ///
  /// In en, this message translates to:
  /// **'Code not found. Check with your admin.'**
  String get codeNotFound;

  /// No description provided for @thisIsMe.
  ///
  /// In en, this message translates to:
  /// **'This is me'**
  String get thisIsMe;

  /// No description provided for @allTasks.
  ///
  /// In en, this message translates to:
  /// **'All Tasks'**
  String get allTasks;

  /// No description provided for @allScopes.
  ///
  /// In en, this message translates to:
  /// **'All scopes'**
  String get allScopes;

  /// No description provided for @allMembers.
  ///
  /// In en, this message translates to:
  /// **'All members'**
  String get allMembers;

  /// No description provided for @noTasksYetCreate.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet\nTap + to create the first one'**
  String get noTasksYetCreate;

  /// No description provided for @noTasksMatchFilter.
  ///
  /// In en, this message translates to:
  /// **'No tasks match the filter'**
  String get noTasksMatchFilter;

  /// No description provided for @scopeDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get scopeDay;

  /// No description provided for @scopeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get scopeCustom;

  /// No description provided for @tapDaysToSelect.
  ///
  /// In en, this message translates to:
  /// **'Tap days on the calendar to select them'**
  String get tapDaysToSelect;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @selectAtLeastOneDay.
  ///
  /// In en, this message translates to:
  /// **'Select at least one day'**
  String get selectAtLeastOneDay;

  /// No description provided for @chooseIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose an icon'**
  String get chooseIcon;

  /// No description provided for @removeIcon.
  ///
  /// In en, this message translates to:
  /// **'Remove icon'**
  String get removeIcon;

  /// No description provided for @catBedroom.
  ///
  /// In en, this message translates to:
  /// **'Bedroom'**
  String get catBedroom;

  /// No description provided for @catKitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get catKitchen;

  /// No description provided for @catCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get catCleaning;

  /// No description provided for @catStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get catStudy;

  /// No description provided for @catHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get catHealth;

  /// No description provided for @catFunOther.
  ///
  /// In en, this message translates to:
  /// **'Fun & Other'**
  String get catFunOther;

  /// No description provided for @noMembersAdd.
  ///
  /// In en, this message translates to:
  /// **'No family members yet\nTap + to add someone'**
  String get noMembersAdd;

  /// No description provided for @noMembersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No family members yet'**
  String get noMembersEmpty;

  /// No description provided for @noTasksToday.
  ///
  /// In en, this message translates to:
  /// **'No tasks today'**
  String get noTasksToday;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All done! 🎉'**
  String get allDone;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Family Task Manager'**
  String get appTagline;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @resetLinkDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send a reset link.'**
  String get resetLinkDesc;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Reset link sent! Check your email.'**
  String get resetLinkSent;

  /// No description provided for @apiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get apiKeyLabel;

  /// No description provided for @somethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong:'**
  String get somethingWrong;

  /// No description provided for @recurDaily.
  ///
  /// In en, this message translates to:
  /// **'🔁 Daily — from {date}'**
  String recurDaily(Object date);

  /// No description provided for @recurAltDay.
  ///
  /// In en, this message translates to:
  /// **'🔁 Every other day — from {date}'**
  String recurAltDay(Object date);

  /// No description provided for @recurWeekdays.
  ///
  /// In en, this message translates to:
  /// **'🔁 Mon–Fri — from {date}'**
  String recurWeekdays(Object date);

  /// No description provided for @recurWeekly.
  ///
  /// In en, this message translates to:
  /// **'🔁 Weekly ({day})'**
  String recurWeekly(Object day);

  /// No description provided for @recurringLabel.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get recurringLabel;

  /// No description provided for @weekRange.
  ///
  /// In en, this message translates to:
  /// **'Week: {start} – {end}'**
  String weekRange(Object start, Object end);

  /// No description provided for @customDays.
  ///
  /// In en, this message translates to:
  /// **'Custom days'**
  String get customDays;

  /// No description provided for @customDatesList.
  ///
  /// In en, this message translates to:
  /// **'Custom: {dates}'**
  String customDatesList(Object dates);

  /// No description provided for @plusMore.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String plusMore(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['am', 'ar', 'en', 'sv'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
