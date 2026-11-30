import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

/// Devolve `true` se o usuário pediu para ver o tutorial guiado.
Future<bool> showHelpDialog(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.helpTitle),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: SingleChildScrollView(child: Text(l10n.helpBody)),
      ),
      actions: [
        TextButton.icon(
          onPressed: () => Navigator.of(ctx).pop(true),
          icon: const Icon(Icons.school_outlined),
          label: Text(l10n.showTutorial),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(MaterialLocalizations.of(ctx).okButtonLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
