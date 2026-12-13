# TireSense

TireSense monitors tire pressure and temperature from a small set of sensors. Sensor frames come from a simulated BLE source. Serial numbers come from a mock HTTP API. Settings are stored on the device.

The app is in English and Portuguese. The system language decides which one is shown.

## Run

```bash
flutter pub get
flutter run
```

The widget catalog is a separate app in `widgetbook/`. It renders `SensorCard` and `SettingsPage` with the app theme, in English or Portuguese, without BLE.

```bash
cd widgetbook
flutter run -d chrome
```

On the dashboard, **Simulate Sensor Update** requests one frame. With continuous stream enabled in Settings, the same button starts and stops a live stream. Temperature can be shown in °C or °F. New sensors are discovered from the add button.

## Architecture

Each layer only talks to the one below it. Views call view models, view models call use cases, use cases call repository interfaces, and the repository implementations talk to the data sources.

The arrow points from the provider of the data to whoever uses it.

```mermaid
flowchart TB
  subgraph datasources [Data sources]
    SimulatedBleDataSource
    SensorApi
    SharedPreferences
  end

  subgraph repositories [Repositories]
    SensorRepository
    SerialNumberRepository
    SettingsRepository
  end

  subgraph usecases [Use cases]
    WatchSensorFramesUseCase
    RequestSensorFrameUseCase
    SetContinuousSensorStreamUseCase
    GetSerialNumberUseCase
    AddSensorUseCase
    FindSensorUseCase
    LoadSettingsUseCase
    SaveSettingsUseCase
  end

  subgraph viewmodels [View models]
    SensorsViewModel
    SettingsViewModel
  end

  subgraph views [Views]
    SensorsPage
    SensorCard
    FindSensorDialog
    SettingsPage
  end

  SimulatedBleDataSource --> SensorRepository
  SensorApi --> SerialNumberRepository
  SharedPreferences --> SettingsRepository

  SensorRepository --> WatchSensorFramesUseCase
  SensorRepository --> RequestSensorFrameUseCase
  SensorRepository --> SetContinuousSensorStreamUseCase
  SensorRepository --> AddSensorUseCase
  SensorRepository --> FindSensorUseCase
  SerialNumberRepository --> GetSerialNumberUseCase
  SettingsRepository --> LoadSettingsUseCase
  SettingsRepository --> SaveSettingsUseCase

  WatchSensorFramesUseCase --> SensorsViewModel
  RequestSensorFrameUseCase --> SensorsViewModel
  SetContinuousSensorStreamUseCase --> SensorsViewModel
  GetSerialNumberUseCase --> SensorsViewModel
  AddSensorUseCase --> SensorsViewModel
  FindSensorUseCase --> SensorsViewModel
  LoadSettingsUseCase --> SensorsViewModel
  LoadSettingsUseCase --> SettingsViewModel
  SaveSettingsUseCase --> SettingsViewModel

  SensorsViewModel --> SensorsPage
  SensorsViewModel --> SensorCard
  SensorsViewModel --> FindSensorDialog
  SettingsViewModel --> SettingsPage
```

State is held in Riverpod. `sensorsViewModelProvider` owns the `SensorPageState`: the sensor map, whether a stream is running, the action button, the temperature unit, and whether the last frame request failed. The page selects `sensorIds` and `hasStreamError`. Each `SensorCard` watches `sensorProvider(id)`, a family provider that selects that one sensor. A serial-number result replaces only that sensor's state, so only that card rebuilds. A new frame builds a new `SensorState` for every known sensor. `SensorState` defines `==`, so a card rebuilds only when its reading, serial number, or stale flag changed. A sensor that was already stale and is missing again compares equal, and that card does not rebuild. The page list does not rebuild when no id was added, because the same id list is kept. The temperature unit is a separate `select` on the same state, so changing °C to °F rebuilds the cards without treating it as a new sensor frame.

`SettingsViewModel` is watched by `SettingsPage`. Saving a setting only stores it. The dashboard button starts and stops the stream. Returning from Settings calls `reloadSettings()` on the sensors view model. If the continuous stream was turned off, a stream that is still running is stopped.

## Project layout

```text
app
├── network_providers
├── settings_providers
└── sensors_providers
core
├── usecase
├── result
└── network
shared
├── layout
├── theme
└── widgets
features
├── sensors
│   ├── data
│   │   ├── datasources
│   │   │   ├── ble
│   │   │   └── sensor
│   │   ├── dto
│   │   └── repositories (implementation)
│   ├── domain
│   │   ├── models
│   │   ├── repositories (interface)
│   │   └── usecases
│   └── presentation
│       ├── views
│       ├── view_models
│       ├── states
│       ├── widgets
│       └── helpers
└── settings
    ├── data
    │   └── repositories (implementation)
    ├── domain
    │   ├── models
    │   ├── repositories (interface)
    │   └── usecases
    └── presentation
        ├── views
        ├── view_models
        └── helpers
```

## Assumptions

- Readings arrive as frames. The first frame includes every sensor, and so does the frame produced when a sensor is added. After that, a sensor is left out of a frame about one time in ten. The missing sensor stays on screen and is marked stale.
- `SENSOR_001` through `SENSOR_004` start at 100%, 80%, 50%, and 20% battery. A sensor added later starts between 70% and 100%. Each later frame lowers the battery by 0 or 1, and it never goes below 0.
- The domain temperature is always Celsius. Fahrenheit is applied when the card formats the value.
- The domain pressure is always bar. psi is applied when the card formats the value. The pressure bar still uses the bar reading.
- A serial number is requested when the sensor first appears. A later frame does not ask again. The retry control on the card does.
- The simulated BLE source starts with `SENSOR_001` through `SENSOR_004`.
- The mock serial-number API knows `SENSOR_001` through `SENSOR_010`. Any other id is a 404.
- About one in five serial-number requests fails with a 503, so the error and retry states are visible without a real network.
- The device language selects English or Portuguese. The English label of the update button is exactly "Simulate Sensor Update".

## Limitations

- There is no physical BLE device and no real server. `SimulatedBleDataSource` stands in for BLE behind `SensorRepositoryImpl`. `MockHttpClient` stands in for HTTP behind `SensorApiImpl`. `SerialNumberRepositoryImpl` calls the `SensorApi` interface, not the mock.
- The simulated BLE source never reports an error. If a frame request or the stream failed, the page would show an unexpected-error message until the next successful frame. There is no automatic reconnect.

## Possible improvements

- Add a way to remove a sensor. The list only grows. A remove action would drop that id from the simulated source and from the page state.
- When a sensor is added, the mock builds a new reading for every sensor. Adding a sensor should build a reading only for the new id and leave the others unchanged.
- Replace the `MaterialApp` route table with `go_router` if a route needs an id, a redirect, or the find-sensor dialog becomes a page.
- Add a small log of frames, serial-number failures and setting changes. Today those events only update the screen, so a failed request is visible on the card and nowhere else.
- Add feature flags so features can be turned on or off without shipping a new build.
- Stop emitting readings for a sensor once its battery reaches 0. The mock currently clamps the level at 0 and keeps sending frames, so the card stays active with an empty battery.
  
## Tests

```bash
flutter test
flutter test integration_test
```

`flutter test` runs the unit and widget tests. The integration test boots `main`, checks the dashboard, switches the temperature unit to °F, and checks that the same card shows the converted value.

```mermaid
flowchart LR
  subgraph unitTests [Unit tests]
    SensorsViewModel
    SensorApi
    SerialNumberRepository
    SettingsRepository
  end

  subgraph widgetTests [Widget tests]
    SensorsPage
  end

  subgraph integrationTests [Integration tests]
    SensorList[Sensor list]
    Temperature
  end

  unitTests ~~~ widgetTests ~~~ integrationTests
```
