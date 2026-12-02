final class SensorReading {
  final String id;
  final double pressure;
  final double temperature;
  final int rssi;
  final int batteryLevel;

  const SensorReading({
    required this.id,
    required this.pressure,
    required this.temperature,
    required this.rssi,
    required this.batteryLevel,
  });

  @override
  bool operator ==(Object other) =>
      other is SensorReading &&
      other.id == id &&
      other.pressure == pressure &&
      other.temperature == temperature &&
      other.rssi == rssi &&
      other.batteryLevel == batteryLevel;

  @override
  int get hashCode => Object.hash(id, pressure, temperature, rssi, batteryLevel);
}
