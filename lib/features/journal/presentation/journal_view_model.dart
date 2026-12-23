import 'package:flutter/foundation.dart';
import 'package:routine_app/core/utils/date_key.dart';
import 'package:routine_app/features/journal/data/journal_repo.dart';
import 'package:routine_app/features/journal/domain/journal_entry_model.dart';

class JournalViewModel extends ChangeNotifier {
  JournalViewModel(this._repo, {DateTime? today})
    : _today = dateOnly(today ?? DateTime.now()) {
    _entries = _repo.getEntries();
  }
  final JournalRepo _repo;
  final DateTime _today;
  List<JournalEntryModel> _entries = [];

  DateTime get today => _today;
  List<JournalEntryModel> get entries => _entries;

  bool get hasEntries => _entries.isNotEmpty;

  /// check-in النهارده لو موجود.
  JournalEntryModel? get todayEntry => _repo.entryOn(_today);

  Future<void> saveCheckIn({required MoodLevel mood, String? note}) async {
    final trimmedNote = note?.trim();
    final cleanNote = (trimmedNote == null || trimmedNote.isEmpty)
        ? null
        : trimmedNote;
    final existing = _repo.entryOn(_today);

    final entry = existing == null
        ? JournalEntryModel(
            date: _today,
            mood: mood,
            note: cleanNote,
            createdAt: DateTime.now().toUtc(),
          )
        : existing.copyWith(mood: mood, note: cleanNote);

    await _repo.saveEntry(entry);
    _entries = _repo.getEntries();
    notifyListeners();
  }
}
