import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const new({
    super.key,
    required this.dateLabel,
    required this.text,
    required this.scheme,
    required this.onToggleLocale,
    required this.onToggleTheme,
  });

  final String dateLabel;
  final TextTheme text;
  final ColorScheme scheme;
  final VoidCallback onToggleLocale;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(
          dateLabel,
          style: text.labelMedium?.copyWith(
            color: scheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        // TODO — remove when Settings screen exists.
        IconButton(
          onPressed: onToggleLocale,
          tooltip: 'Language',
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.translate),
        ),
        IconButton(
          onPressed: onToggleTheme,
          tooltip: 'Toggle theme',
          visualDensity: VisualDensity.compact,
          icon: const Icon(Icons.brightness_6_outlined),
        ),
      ],
    );
  }
}