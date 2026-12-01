import 'package:flutter/material.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';

class LanguagePickerDialog extends StatelessWidget {
  const LanguagePickerDialog({
    super.key,
    required this.currentLocale,
    required this.onSelected,
  });

  final Locale currentLocale;
  final ValueChanged<Locale> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final l10n = context.l10n;

    Widget option({
      required Key key,
      required Locale locale,
      required String title,
    }) {
      final selected = currentLocale.languageCode == locale.languageCode;
      return ListTile(
        key: key,
        selected: selected,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.smAll),
        leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
          color: selected ? colors.primary : colors.onSurfaceVariant,
        ),
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        onTap: () {
          Navigator.of(context).pop();
          onSelected(locale);
        },
      );
    }

    return ResponsiveDialog(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.settingsLanguageDialogTitle,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            option(
              key: const ValueKey('language-option-vi'),
              locale: const Locale('vi'),
              title: l10n.settingsLanguageVietnamese,
            ),
            option(
              key: const ValueKey('language-option-en'),
              locale: const Locale('en'),
              title: l10n.settingsLanguageEnglish,
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.commonClose),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
