import 'package:tiresense/features/settings/domain/models/pressure_unit.dart';

extension PressureUnitText on PressureUnit {
  static const _psiPerBar = 14.5038;

  String format(double bar) {
    return switch (this) {
      PressureUnit.bar => '${bar.toStringAsFixed(2)} bar',
      PressureUnit.psi => '${(bar * _psiPerBar).toStringAsFixed(1)} psi',
    };
  }
}
