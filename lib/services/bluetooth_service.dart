import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothConnectionService {
  static final BluetoothConnectionService _instance = BluetoothConnectionService._internal();
  factory BluetoothConnectionService() => _instance;
  BluetoothConnectionService._internal();

  BluetoothDevice? device;
  BluetoothCharacteristic? characteristic;
  bool isConnected = false;
  bool isScanning = false;
  List<BluetoothDevice> availableDevices = [];

  // Callbacks for UI updates
  Function(bool)? onConnectionChanged;
  Function(String)? onError;
  Function(String)? onStatusUpdate;
  Function(List<BluetoothDevice>)? onDevicesFound;

  Future<void> requestPermissions() async {
    await Permission.bluetoothScan.request();
    await Permission.bluetoothConnect.request();
    await Permission.location.request();
  }

  Future<void> scanForDevices({String prefix = 'ESP'}) async {
    try {
      isScanning = true;
      availableDevices.clear();
      onStatusUpdate?.call('Requesting permissions...');
      
      await requestPermissions();
      
      onStatusUpdate?.call('Scanning for devices...');
      await FlutterBluePlus.startScan(timeout: Duration(seconds: 10));

      FlutterBluePlus.scanResults.listen((results) {
        Set<String> deviceIds = {};
        List<BluetoothDevice> foundDevices = [];
        
        for (var r in results) {
          String deviceName = r.device.platformName;
          String deviceId = r.device.remoteId.toString();
          
          // Filter devices starting with prefix and avoid duplicates
          if (deviceName.startsWith(prefix) && !deviceIds.contains(deviceId)) {
            deviceIds.add(deviceId);
            foundDevices.add(r.device);
          }
        }
        
        availableDevices = foundDevices;
        onDevicesFound?.call(availableDevices);
      });

      // Wait for scan to complete
      await Future.delayed(Duration(seconds: 11));
      await FlutterBluePlus.stopScan();
      
      isScanning = false;
      if (availableDevices.isEmpty) {
        onStatusUpdate?.call('No devices found starting with "$prefix"');
      } else {
        onStatusUpdate?.call('Found ${availableDevices.length} device(s)');
      }
    } catch (e) {
      isScanning = false;
      onError?.call('Scan error: $e');
    }
  }

  Future<void> connectToDevice(BluetoothDevice selectedDevice) async {
    try {
      onStatusUpdate?.call('Connecting to ${selectedDevice.platformName}...');
      device = selectedDevice;

      await device!.connect(timeout: Duration(seconds: 15));
      onStatusUpdate?.call('Connected! Discovering services...');
      
      List<BluetoothService> services = await device!.discoverServices();
      
      for (var service in services) {
        for (var char in service.characteristics) {
          if (char.properties.write) {
            characteristic = char;
            isConnected = true;
            onConnectionChanged?.call(true);
            onStatusUpdate?.call('Ready to control!');
            return;
          }
        }
      }
      
      onError?.call('No writable characteristic found');
      await disconnect();
    } catch (e) {
      onError?.call('Connection failed: $e');
      await disconnect();
    }
  }

  Future<void> sendCommand(int command) async {
    if (characteristic != null && isConnected) {
      try {
        await characteristic!.write([command]);
      } catch (e) {
        onError?.call('Failed to send command: $e');
      }
    } else {
      onError?.call('Not connected to device');
    }
  }

  Future<void> disconnect() async {
    try {
      if (device != null) {
        await device!.disconnect();
      }
      isConnected = false;
      device = null;
      characteristic = null;
      onConnectionChanged?.call(false);
      onStatusUpdate?.call('Disconnected');
    } catch (e) {
      onError?.call('Disconnect error: $e');
    }
  }

  void dispose() {
    disconnect();
  }
}
