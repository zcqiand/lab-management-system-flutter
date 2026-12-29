import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'locale_controller.dart';
import 'messages.dart';

/// 登录页六语选择器：原生语言名；isExpanded 防长语言名撑破 320 列宽。
class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          translate(locale, 'language.switch'),
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 4),
        DropdownButton<String>(
          key: const Key('language-switcher'),
          value: locale,
          isExpanded: true,
          items: [
            for (final code in kLocales)
              DropdownMenuItem(
                value: code,
                child: Text(
                  kLanguageNames[code]!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: (code) {
            if (code != null) {
              ref.read(localeProvider.notifier).setLocale(code);
            }
          },
        ),
      ],
    );
  }
}
