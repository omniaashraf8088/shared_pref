// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Home Screen`
  String get homeScreen {
    return Intl.message('Home Screen', name: 'homeScreen', desc: '', args: []);
  }

  /// `Welcome!`
  String get welcome {
    return Intl.message('Welcome!', name: 'welcome', desc: '', args: []);
  }

  /// `Explore the features of our app`
  String get exploreFeatures {
    return Intl.message(
      'Explore the features of our app',
      name: 'exploreFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Quick Actions`
  String get quickActions {
    return Intl.message(
      'Quick Actions',
      name: 'quickActions',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `View your profile`
  String get viewProfile {
    return Intl.message(
      'View your profile',
      name: 'viewProfile',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `App preferences`
  String get appPreferences {
    return Intl.message(
      'App preferences',
      name: 'appPreferences',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get favorites {
    return Intl.message('Favorites', name: 'favorites', desc: '', args: []);
  }

  /// `Your saved items`
  String get savedItems {
    return Intl.message(
      'Your saved items',
      name: 'savedItems',
      desc: '',
      args: [],
    );
  }

  /// `History`
  String get history {
    return Intl.message('History', name: 'history', desc: '', args: []);
  }

  /// `Recent activity`
  String get recentActivity {
    return Intl.message(
      'Recent activity',
      name: 'recentActivity',
      desc: '',
      args: [],
    );
  }

  /// `Change Theme`
  String get changeTheme {
    return Intl.message(
      'Change Theme',
      name: 'changeTheme',
      desc: '',
      args: [],
    );
  }

  /// `Change Language`
  String get changeLanguage {
    return Intl.message(
      'Change Language',
      name: 'changeLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  // skipped getter for the 'current' key

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `Choose Theme`
  String get chooseTheme {
    return Intl.message(
      'Choose Theme',
      name: 'chooseTheme',
      desc: '',
      args: [],
    );
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Choose Language`
  String get chooseLanguage {
    return Intl.message(
      'Choose Language',
      name: 'chooseLanguage',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
  }

  /// `العربية`
  String get arabic {
    return Intl.message('العربية', name: 'arabic', desc: '', args: []);
  }

  /// `Français`
  String get french {
    return Intl.message('Français', name: 'french', desc: '', args: []);
  }

  /// `Edit Profile`
  String get editProfile {
    return Intl.message(
      'Edit Profile',
      name: 'editProfile',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `About App`
  String get aboutApp {
    return Intl.message('About App', name: 'aboutApp', desc: '', args: []);
  }

  /// `Shared Preferences Demo App`
  String get sharedPreferencesDemo {
    return Intl.message(
      'Shared Preferences Demo App',
      name: 'sharedPreferencesDemo',
      desc: '',
      args: [],
    );
  }

  /// `Version: 1.0.0`
  String get version {
    return Intl.message('Version: 1.0.0', name: 'version', desc: '', args: []);
  }

  /// `This app demonstrates the use of SharedPreferences for storing user settings and preferences.`
  String get appDescription {
    return Intl.message(
      'This app demonstrates the use of SharedPreferences for storing user settings and preferences.',
      name: 'appDescription',
      desc: '',
      args: [],
    );
  }

  /// `OK`
  String get ok {
    return Intl.message('OK', name: 'ok', desc: '', args: []);
  }

  /// `Preferences`
  String get preferences {
    return Intl.message('Preferences', name: 'preferences', desc: '', args: []);
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `Receive push notifications`
  String get receivePushNotifications {
    return Intl.message(
      'Receive push notifications',
      name: 'receivePushNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Dark Mode`
  String get darkMode {
    return Intl.message('Dark Mode', name: 'darkMode', desc: '', args: []);
  }

  /// `Enable dark theme`
  String get enableDarkTheme {
    return Intl.message(
      'Enable dark theme',
      name: 'enableDarkTheme',
      desc: '',
      args: [],
    );
  }

  /// `Location Services`
  String get locationServices {
    return Intl.message(
      'Location Services',
      name: 'locationServices',
      desc: '',
      args: [],
    );
  }

  /// `Allow location access`
  String get allowLocationAccess {
    return Intl.message(
      'Allow location access',
      name: 'allowLocationAccess',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get security {
    return Intl.message('Security', name: 'security', desc: '', args: []);
  }

  /// `Biometric Authentication`
  String get biometricAuthentication {
    return Intl.message(
      'Biometric Authentication',
      name: 'biometricAuthentication',
      desc: '',
      args: [],
    );
  }

  /// `Use fingerprint or face ID`
  String get useFingerprintOrFaceId {
    return Intl.message(
      'Use fingerprint or face ID',
      name: 'useFingerprintOrFaceId',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get changePassword {
    return Intl.message(
      'Change Password',
      name: 'changePassword',
      desc: '',
      args: [],
    );
  }

  /// `Update your password`
  String get updateYourPassword {
    return Intl.message(
      'Update your password',
      name: 'updateYourPassword',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Settings`
  String get privacySettings {
    return Intl.message(
      'Privacy Settings',
      name: 'privacySettings',
      desc: '',
      args: [],
    );
  }

  /// `Manage your privacy`
  String get manageYourPrivacy {
    return Intl.message(
      'Manage your privacy',
      name: 'manageYourPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Display`
  String get display {
    return Intl.message('Display', name: 'display', desc: '', args: []);
  }

  /// `Font Size`
  String get fontSize {
    return Intl.message('Font Size', name: 'fontSize', desc: '', args: []);
  }

  /// `Adjust text size`
  String get adjustTextSize {
    return Intl.message(
      'Adjust text size',
      name: 'adjustTextSize',
      desc: '',
      args: [],
    );
  }

  /// `Select app language`
  String get selectAppLanguage {
    return Intl.message(
      'Select app language',
      name: 'selectAppLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Currency`
  String get currency {
    return Intl.message('Currency', name: 'currency', desc: '', args: []);
  }

  /// `Default currency`
  String get defaultCurrency {
    return Intl.message(
      'Default currency',
      name: 'defaultCurrency',
      desc: '',
      args: [],
    );
  }

  /// `Backup & Sync`
  String get backupAndSync {
    return Intl.message(
      'Backup & Sync',
      name: 'backupAndSync',
      desc: '',
      args: [],
    );
  }

  /// `Backup your data`
  String get backupYourData {
    return Intl.message(
      'Backup your data',
      name: 'backupYourData',
      desc: '',
      args: [],
    );
  }

  /// `Storage`
  String get storage {
    return Intl.message('Storage', name: 'storage', desc: '', args: []);
  }

  /// `Manage app storage`
  String get manageAppStorage {
    return Intl.message(
      'Manage app storage',
      name: 'manageAppStorage',
      desc: '',
      args: [],
    );
  }

  /// `Support`
  String get support {
    return Intl.message('Support', name: 'support', desc: '', args: []);
  }

  /// `Help & Support`
  String get helpAndSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpAndSupport',
      desc: '',
      args: [],
    );
  }

  /// `Get help and support`
  String get getHelpAndSupport {
    return Intl.message(
      'Get help and support',
      name: 'getHelpAndSupport',
      desc: '',
      args: [],
    );
  }

  /// `Rate App`
  String get rateApp {
    return Intl.message('Rate App', name: 'rateApp', desc: '', args: []);
  }

  /// `Rate us on the store`
  String get rateUsOnTheStore {
    return Intl.message(
      'Rate us on the store',
      name: 'rateUsOnTheStore',
      desc: '',
      args: [],
    );
  }

  /// `Current Password`
  String get currentPassword {
    return Intl.message(
      'Current Password',
      name: 'currentPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPassword {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPassword',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get change {
    return Intl.message('Change', name: 'change', desc: '', args: []);
  }

  /// `Password changed successfully`
  String get passwordChangedSuccessfully {
    return Intl.message(
      'Password changed successfully',
      name: 'passwordChangedSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Storage Info`
  String get storageInfo {
    return Intl.message(
      'Storage Info',
      name: 'storageInfo',
      desc: '',
      args: [],
    );
  }

  /// `App Size: 45.2 MB`
  String get appSize {
    return Intl.message(
      'App Size: 45.2 MB',
      name: 'appSize',
      desc: '',
      args: [],
    );
  }

  /// `Cache: 12.8 MB`
  String get cache {
    return Intl.message('Cache: 12.8 MB', name: 'cache', desc: '', args: []);
  }

  /// `Documents: 5.4 MB`
  String get documents {
    return Intl.message(
      'Documents: 5.4 MB',
      name: 'documents',
      desc: '',
      args: [],
    );
  }

  /// `Total: 63.4 MB`
  String get total {
    return Intl.message('Total: 63.4 MB', name: 'total', desc: '', args: []);
  }

  /// `Clear Cache`
  String get clearCache {
    return Intl.message('Clear Cache', name: 'clearCache', desc: '', args: []);
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Cache cleared`
  String get cacheCleared {
    return Intl.message(
      'Cache cleared',
      name: 'cacheCleared',
      desc: '',
      args: [],
    );
  }

  /// `Shared Preferences App`
  String get sharedPreferencesApp {
    return Intl.message(
      'Shared Preferences App',
      name: 'sharedPreferencesApp',
      desc: '',
      args: [],
    );
  }

  /// `A Flutter app demonstrating shared preferences functionality.`
  String get flutterAppDescription {
    return Intl.message(
      'A Flutter app demonstrating shared preferences functionality.',
      name: 'flutterAppDescription',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated!`
  String get profileUpdated {
    return Intl.message(
      'Profile updated!',
      name: 'profileUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get phone {
    return Intl.message('Phone', name: 'phone', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Are you sure you want to logout?`
  String get areYouSureLogout {
    return Intl.message(
      'Are you sure you want to logout?',
      name: 'areYouSureLogout',
      desc: '',
      args: [],
    );
  }

  /// `Logged out successfully`
  String get loggedOutSuccessfully {
    return Intl.message(
      'Logged out successfully',
      name: 'loggedOutSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `Image picker not implemented`
  String get imagePickerNotImplemented {
    return Intl.message(
      'Image picker not implemented',
      name: 'imagePickerNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Settings screen not implemented`
  String get settingsScreenNotImplemented {
    return Intl.message(
      'Settings screen not implemented',
      name: 'settingsScreenNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Privacy settings not implemented`
  String get privacySettingsNotImplemented {
    return Intl.message(
      'Privacy settings not implemented',
      name: 'privacySettingsNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Backup feature not implemented`
  String get backupFeatureNotImplemented {
    return Intl.message(
      'Backup feature not implemented',
      name: 'backupFeatureNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Help center not implemented`
  String get helpCenterNotImplemented {
    return Intl.message(
      'Help center not implemented',
      name: 'helpCenterNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `Rating feature not implemented`
  String get ratingFeatureNotImplemented {
    return Intl.message(
      'Rating feature not implemented',
      name: 'ratingFeatureNotImplemented',
      desc: '',
      args: [],
    );
  }

  /// `No history yet!`
  String get noHistoryYet {
    return Intl.message(
      'No history yet!',
      name: 'noHistoryYet',
      desc: '',
      args: [],
    );
  }

  /// `Your activity will appear here`
  String get yourActivityWillAppearHere {
    return Intl.message(
      'Your activity will appear here',
      name: 'yourActivityWillAppearHere',
      desc: '',
      args: [],
    );
  }

  /// `Clear History`
  String get clearHistory {
    return Intl.message(
      'Clear History',
      name: 'clearHistory',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to clear all history? This action cannot be undone.`
  String get areYouSureClearHistory {
    return Intl.message(
      'Are you sure you want to clear all history? This action cannot be undone.',
      name: 'areYouSureClearHistory',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get clear {
    return Intl.message('Clear', name: 'clear', desc: '', args: []);
  }

  /// `History cleared`
  String get historyCleared {
    return Intl.message(
      'History cleared',
      name: 'historyCleared',
      desc: '',
      args: [],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `m ago`
  String get mAgo {
    return Intl.message('m ago', name: 'mAgo', desc: '', args: []);
  }

  /// `h ago`
  String get hAgo {
    return Intl.message('h ago', name: 'hAgo', desc: '', args: []);
  }

  /// `d ago`
  String get dAgo {
    return Intl.message('d ago', name: 'dAgo', desc: '', args: []);
  }

  /// `Added`
  String get added {
    return Intl.message('Added', name: 'added', desc: '', args: []);
  }

  /// `Removed`
  String get removed {
    return Intl.message('Removed', name: 'removed', desc: '', args: []);
  }

  /// `Updated`
  String get updated {
    return Intl.message('Updated', name: 'updated', desc: '', args: []);
  }

  /// `Viewed`
  String get viewed {
    return Intl.message('Viewed', name: 'viewed', desc: '', args: []);
  }

  /// `Shared`
  String get shared {
    return Intl.message('Shared', name: 'shared', desc: '', args: []);
  }

  /// `Add sample history`
  String get addSampleHistory {
    return Intl.message(
      'Add sample history',
      name: 'addSampleHistory',
      desc: '',
      args: [],
    );
  }

  /// `Remove item`
  String get removeItem {
    return Intl.message('Remove item', name: 'removeItem', desc: '', args: []);
  }

  /// `Sample item for demonstration`
  String get sampleItemForDemonstration {
    return Intl.message(
      'Sample item for demonstration',
      name: 'sampleItemForDemonstration',
      desc: '',
      args: [],
    );
  }

  /// `No favorites yet!`
  String get noFavoritesYet {
    return Intl.message(
      'No favorites yet!',
      name: 'noFavoritesYet',
      desc: '',
      args: [],
    );
  }

  /// `Tap the + button to add your first favorite`
  String get tapThePlusButtonToAdd {
    return Intl.message(
      'Tap the + button to add your first favorite',
      name: 'tapThePlusButtonToAdd',
      desc: '',
      args: [],
    );
  }

  /// `Add to Favorites`
  String get addToFavorites {
    return Intl.message(
      'Add to Favorites',
      name: 'addToFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Enter item name`
  String get enterItemName {
    return Intl.message(
      'Enter item name',
      name: 'enterItemName',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `added to favorites`
  String get addedToFavorites {
    return Intl.message(
      'added to favorites',
      name: 'addedToFavorites',
      desc: '',
      args: [],
    );
  }

  /// `removed from favorites`
  String get removedFromFavorites {
    return Intl.message(
      'removed from favorites',
      name: 'removedFromFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Remove from favorites`
  String get removeFromFavorites {
    return Intl.message(
      'Remove from favorites',
      name: 'removeFromFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save favorites`
  String get failedToSaveFavorites {
    return Intl.message(
      'Failed to save favorites',
      name: 'failedToSaveFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save history`
  String get failedToSaveHistory {
    return Intl.message(
      'Failed to save history',
      name: 'failedToSaveHistory',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get age {
    return Intl.message('Age', name: 'age', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `Feed`
  String get feed {
    return Intl.message('Feed', name: 'feed', desc: '', args: []);
  }

  /// `Pet`
  String get pet {
    return Intl.message('Pet', name: 'pet', desc: '', args: []);
  }

  /// `Walk`
  String get walk {
    return Intl.message('Walk', name: 'walk', desc: '', args: []);
  }

  /// `Welcome Back!`
  String get welcomeBack {
    return Intl.message(
      'Welcome Back!',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'fr'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
