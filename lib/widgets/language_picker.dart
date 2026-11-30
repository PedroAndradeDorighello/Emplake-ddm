import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/languages.dart';
import '../l10n/app_localizations.dart';
import '../providers/settings_provider.dart';

/// Botão com a bandeira do idioma atual; abre a grade com todas as bandeiras.
class LanguagePickerButton extends ConsumerWidget {
  const LanguagePickerButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final current = languageFor(ref.watch(settingsProvider).locale);
    return OutlinedButton(
      onPressed: () => showLanguagePicker(context),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(current.flag, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 10),
          Flexible(
            child: Text(current.nativeName, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: 6),
          Icon(Icons.expand_more, semanticLabel: l10n.chooseLanguage),
        ],
      ),
    );
  }
}

Future<void> showLanguagePicker(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => const _LanguageDialog(),
  );
}

class _LanguageDialog extends ConsumerWidget {
  const _LanguageDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = ref.watch(settingsProvider).locale.languageCode;
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(l10n.chooseLanguage),
      contentPadding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
      content: SizedBox(
        width: 560,
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: kAppLanguages.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            mainAxisExtent: 56,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, i) {
            final lang = kAppLanguages[i];
            final isSelected = lang.code == selected;
            return Material(
              color: isSelected
                  ? scheme.primaryContainer
                  : scheme.surfaceContainerHigh,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? scheme.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  ref.read(settingsProvider.notifier).setLocale(lang.locale);
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Text(lang.flag, style: const TextStyle(fontSize: 26)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          lang.nativeName,
                          maxLines: 2,
                          softWrap: true,
                          overflow: TextOverflow.fade,
                          textDirection: lang.rtl
                              ? TextDirection.rtl
                              : TextDirection.ltr,
                          style: TextStyle(
                            // Mesmo peso em todos: o negrito fazia "Português" quebrar no meio.
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? scheme.onPrimaryContainer
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
