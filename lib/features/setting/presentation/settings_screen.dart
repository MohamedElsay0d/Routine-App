import 'package:flutter/material.dart';
import 'package:routine_app/core/l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            AppLocalizations.of(context).navSettings,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}