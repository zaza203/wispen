part of '../../../main.dart';

extension _SecuritySavepreference on _WispenHomeState {
  Future<void> _savePreference(String key, String value) => db
      .into(db.appPreferences)
      .insertOnConflictUpdate(
        AppPreferencesCompanion.insert(key: key, value: value),
      );
}
