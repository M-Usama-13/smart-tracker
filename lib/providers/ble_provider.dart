import 'dart:developer' as dev;

import 'package:dosebuddy/resources/general_imports.dart';

class BLEProvider with ChangeNotifier {
  bool isLoading = false;
  StreamSubscription<BluetoothAdapterState>? adaptorStateStream;
  StreamSubscription<List<ScanResult>>? scanStream;
  BluetoothAdapterState adaptorState = BluetoothAdapterState.off;
  List<ScanResult> devices = [];
  BluetoothDevice? connectedDevice;
  List<BluetoothService> services = [];
  List<BluetoothCharacteristic> characteristics = [];
  BluetoothService? currentService;
  BluetoothCharacteristic? currentCharacteristic;

  Future<void> getScanDevicesStream() async {
    if (adaptorState == BluetoothAdapterState.on) {
      setLoading(true);
      scanStream?.cancel();

      scanStream = FlutterBluePlus.scanResults.listen((results) {
        devices = results
            .where((scan) => scan.device.advName.contains("DoseBuddy"))
            .toList();
        notifyListeners();
      });

      FlutterBluePlus.startScan(timeout: const Duration(seconds: 30));
      setLoading(false);
    }
  }

  Future<void> getAdaptorStateStream() async {
    adaptorStateStream?.cancel();
    adaptorStateStream = FlutterBluePlus.adapterState.listen((value) {
      adaptorState = value;
      if (value == BluetoothAdapterState.off) {
        FlutterBluePlus.turnOn();
      } else if (value == BluetoothAdapterState.on) {
        getScanDevicesStream();
      }
      notifyListeners();
    });
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    setLoading(true);
    connectedDevice = device;
    await device.connect();
    services = await device.discoverServices();
    // Get.to(ControlScreen());
    setLoading(false);
    notifyListeners();
  }

  Future<void> disconnectFromDevice() async {
    if (connectedDevice != null) {
      setLoading(true);
      await connectedDevice!.disconnect();
      connectedDevice = null;
      services = [];
      characteristics = [];
      currentService = null;
      currentCharacteristic = null;
      setLoading(false);
      notifyListeners();
    }
  }

  Future<void> getCharacteristics(BluetoothService service) async {
    setLoading(true);
    currentService = service;
    characteristics = service.characteristics;
    setLoading(false);
    notifyListeners();
  }

  Future<void> writeData(dynamic data) async {
    if (currentCharacteristic != null) {
      setLoading(true);
      dev.log(data.toString());
      Uint8List? convertedData;
      if (data is Uint8List) {
        convertedData = data;
      } else if (data is List<int>) {
        convertedData = Uint8List.fromList(data);
      } else if (data is String) {
        convertedData = Uint8List.fromList(data.codeUnits);
      } else if (data is int) {
        convertedData = Uint8List(1)..[0] = data;
      } else if (data is double) {
        convertedData = Uint8List(8);
        ByteData byteData = ByteData.sublistView(convertedData);
        byteData.setFloat64(0, data);
      } else if (data is List<double>) {
        convertedData = Uint8List(data.length * 8);
        ByteData byteData = ByteData.sublistView(convertedData);
        for (int i = 0; i < data.length; i++) {
          byteData.setFloat64(i * 8, data[i]);
        }
      } else if (data is bool) {
        convertedData = Uint8List(1)..[0] = data ? 1 : 0;
      } else if (data is List<bool>) {
        convertedData = Uint8List(data.length);
        for (int i = 0; i < data.length; i++) {
          convertedData[i] = data[i] ? 1 : 0;
        }
      } else {
        AppUtils.showToast("Unsupported data type");
      }
      dev.log(convertedData.toString());
      if (convertedData != null) {
        await currentCharacteristic!.write(convertedData);
      }
      setLoading(false);
    }
  }

  Future<void> sendTargetData(
    dynamic data,
    String serviceUUID,
    String characteristicUUID,
  ) async {
    for (BluetoothService service in services) {
      if (service.uuid.toString() == serviceUUID) {
        currentService = service;
        break;
      }
    }
    if (currentService == null) {
      AppUtils.showToast("Service not found");
      return;
    }
    for (BluetoothCharacteristic characteristic
        in currentService!.characteristics) {
      if (characteristic.uuid.toString() == characteristicUUID) {
        currentCharacteristic = characteristic;
        break;
      }
    }
    if (currentCharacteristic == null) {
      AppUtils.showToast("Characteristic not found");
      return;
    }
    currentCharacteristic = currentCharacteristic;
    await writeData(data);
  }

  Future<void> readData() async {
    if (currentCharacteristic != null) {
      setLoading(true);
      List<int> data = await currentCharacteristic!.read();
      dev.log("Received data: ${String.fromCharCodes(data)}");
      setLoading(false);
    }
  }

  Future<void> setNotification(
    String serviceUUID,
    String characteristicUUID,
    Function(List<int>) onData,
  ) async {
    for (BluetoothService service in services) {
      if (service.uuid.toString() == serviceUUID) {
        currentService = service;
        break;
      }
    }
    if (currentService == null) {
      AppUtils.showToast("Service not found");
      return;
    }
    for (BluetoothCharacteristic characteristic
        in currentService!.characteristics) {
      if (characteristic.uuid.toString() == characteristicUUID) {
        currentCharacteristic = characteristic;
        break;
      }
    }
    if (currentCharacteristic == null) {
      AppUtils.showToast("Characteristic not found");
      return;
    }
    await currentCharacteristic!.setNotifyValue(true);
    currentCharacteristic!.lastValueStream.listen((value) {
      onData(value);
    });
  }

  Future<void> stopScan() async {
    setLoading(true);
    await FlutterBluePlus.stopScan();
    scanStream?.cancel();
    setLoading(false);
    notifyListeners();
  }

  void notify() {
    notifyListeners();
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    adaptorStateStream?.cancel();
    scanStream?.cancel();
    super.dispose();
  }
}
