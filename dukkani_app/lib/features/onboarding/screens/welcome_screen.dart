import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// الترحيب (90.02).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppPage(
      gap: 10,
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => context.go('/setup/activate'),
            child: Text(
              'لديك ترخيص؟ فعّل التطبيق',
              textAlign: TextAlign.center,
              style: AppText.medium(14, line: 44, color: colors.textPrimary),
            ),
          ),
          const Gap(19),
          const AppButton('إنشاء محل جديد', to: '/setup/shop'),
          const Gap(6),
          const AppButton.card(
            'استعادة نسخة سابقة',
            height: 52,
            to: '/setup/restore',
          ),
        ],
      ),
      children: [
        Text(
          'دكّـانيـ',
          textAlign: TextAlign.center,
          style: AppText.bold(38, line: 61, color: colors.textPrimary),
        ),
        const Gap(27),
        Container(
          height: 245,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.summary,
            borderRadius: BorderRadius.circular(24),
          ),
          child: AppIcon(AppIcons.store, size: 154, color: colors.summaryValue),
        ),
        const Gap(20),
        Text(
          'أهلاً بك في دكاني',
          style: AppText.black(30, line: 58, color: colors.textPrimary),
        ),
        const Gap(7),
        Container(
          constraints: const BoxConstraints(minHeight: 68),
          alignment: AlignmentDirectional.centerStart,
          child: const BodyText(
            'مبيعاتك ومنتجاتك وحسابات محلك بمكان واحد.',
            size: 16,
            line: 34,
          ),
        ),
        const Gap(12),
        Container(
          constraints: const BoxConstraints(minHeight: 106),
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 13),
          decoration: BoxDecoration(
            color: colors.neutral,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'بياناتك محفوظة على جهازك',
                style: AppText.black(19, line: 40, color: colors.textPrimary),
              ),
              const Gap(3),
              Text(
                'دون حساب أو اتصال دائم بالإنترنت.',
                style: AppText.regular(13, line: 42, color: colors.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
