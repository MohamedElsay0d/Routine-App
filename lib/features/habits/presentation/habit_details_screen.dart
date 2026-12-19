import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';

class HabitDetailsScreen extends StatelessWidget {
  const HabitDetailsScreen({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(l10n.habitDetails),
      ),
      body: const SizedBox.shrink(),
    );
  }
}
