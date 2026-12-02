import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';
import 'package:tiresense/features/settings/domain/models/temperature_unit.dart';
import 'package:tiresense/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:tiresense/l10n/app_localizations.dart';
import 'package:tiresense/shared/layout/page_layout.dart';
import 'package:tiresense/shared/widgets/collapsing_title.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsViewModelProvider);
    final viewModel = ref.watch(settingsViewModelProvider.notifier);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final inset = PageLayout.horizontalInset(constraints.maxWidth);
          
          return CustomScrollView(
            slivers: [
              CollapsingTitleBar(l10n.settings, implyLeading: true),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  inset, PageLayout.listTop, 
                  inset, PageLayout.listBottom
                ),
                sliver: Theme(
                  data: Theme.of(context).copyWith(splashFactory: NoSplash.splashFactory), 
                  child: SliverList.list(
                    children: [
                      SwitchListTile(
                        title: Text(l10n.continuousSensorStream),
                        subtitle: Text(l10n.continuousSensorStreamSubtitle),
                        value: settings.continuousStream,
                        onChanged: viewModel.setContinuousStream
                      ),
                      _UnitChoice<TemperatureUnit>(
                        title: l10n.temperatureUnit,
                        subtitle: l10n.temperatureUnitSubtitle,
                        selected: settings.temperatureUnit,
                        onChanged: viewModel.setTemperatureUnit,
                        segments: const [
                          ButtonSegment(value: TemperatureUnit.celsius, label: Text('°C')),
                          ButtonSegment(value: TemperatureUnit.fahrenheit, label: Text('°F')),
                        ],
                      ),
                      _UnitChoice<PressureUnit>(
                        title: l10n.pressureUnit,
                        subtitle: l10n.pressureUnitSubtitle,
                        selected: settings.pressureUnit,
                        onChanged: viewModel.setPressureUnit,
                        segments: const [
                          ButtonSegment(value: PressureUnit.bar, label: Text('bar')),
                          ButtonSegment(value: PressureUnit.psi, label: Text('psi')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _UnitChoice<T extends Object> extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<ButtonSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onChanged;

  const _UnitChoice({
    required this.title,
    required this.subtitle,
    required this.segments,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SegmentedButton<T>(
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            segments: segments,
            selected: {selected},
            onSelectionChanged: (selection) => onChanged(selection.first),
          ),
        ],
      ),
    );
  }
}
