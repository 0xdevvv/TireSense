enum PressureUnit {
  bar,
  psi;

  static PressureUnit fromName(String name) {
    return PressureUnit.values.asNameMap()[name] ?? PressureUnit.bar;
  }
}
