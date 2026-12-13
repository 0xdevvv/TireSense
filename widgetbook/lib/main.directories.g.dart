// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:widgetbook/widgetbook.dart' as _widgetbook;
import 'package:widgetbook_workspace/sensor_card_use_cases.dart'
    as _widgetbook_workspace_sensor_card_use_cases;
import 'package:widgetbook_workspace/settings_use_case.dart'
    as _widgetbook_workspace_settings_use_case;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'Sensors',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'Sensor card',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'SensorCard',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Fleet',
                builder:
                    _widgetbook_workspace_sensor_card_use_cases.sensorCardFleet,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Playground',
                builder: _widgetbook_workspace_sensor_card_use_cases
                    .sensorCardPlayground,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookCategory(
    name: 'Settings',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'Settings',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'SettingsPage',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Default',
                builder: _widgetbook_workspace_settings_use_case.settingsPage,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
