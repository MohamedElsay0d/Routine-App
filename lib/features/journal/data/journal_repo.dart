import 'dart:convert';

import 'package:hive_ce/hive_ce.dart';
import 'package:routine_app/core/storage/app_storage.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/journal/domain/journal_entry_model.dart';

class JournalRepo {
  JournalRepo({Box<String>? entriesBox})
    : _entriesBox = entriesBox ?? Hive.box<String>(AppStorage.journalBoxName);
  final Box<String> _entriesBox;

  List<JournalEntryModel> getEntries() {
    return _entriesBox.values
        .map(
          (value) => JournalEntryModel.fromJson(
            jsonDecode(value) as Map<String, dynamic>,
          ),
        )
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  JournalEntryModel? entryOn(DateTime date) {
    final raw = _entriesBox.get(dateKey(date));
    if (raw == null) return null;
    return JournalEntryModel.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  Future<void> saveEntry(JournalEntryModel entry) async {
    await _entriesBox.put(dateKey(entry.date), jsonEncode(entry.toJson()));
  }

  Future<void> deleteEntry(DateTime date) async {
    await _entriesBox.delete(dateKey(date));
  }
}
