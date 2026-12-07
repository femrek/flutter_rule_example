import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/error/failure_message_mapper.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:material_ui/material_ui.dart';

/// Placeholder Home screen presentation widget.
class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(translations.home.title)),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() ||
            HomeLoading() => const Center(child: CircularProgressIndicator()),
            HomeLoaded() => const _HomePlaceholderBody(),
            HomeFailure(:final failure) => Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  failure.toUiMessage(translations),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          };
        },
      ),
    );
  }
}

class _HomePlaceholderBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.home_outlined,
                size: AppSpacing.iconLg,
                color: theme.colorScheme.primary,
                semanticLabel: translations.home.title,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                translations.home.placeholderTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                translations.home.placeholderSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
