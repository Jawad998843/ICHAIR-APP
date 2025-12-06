import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../services/bluetooth_service.dart';

class BluetoothProvider extends ChangeNotifier {
  final BluetoothConnectionService _bluetoothService = BluetoothConnectionService();
  
  // Configuration
  static const String DEVICE_PREFIX = 'ESP';  // Change this to filter different devices
  
  // State
  bool _isConnected = false;
  bool _isScanning = false;
  String _statusMessage = 'Not connected';
  List<BluetoothDevice> _availableDevices = [];
  String? _connectedDeviceName;

  // Getters
  bool get isConnected => _isConnected;
  bool get isScanning => _isScanning;
  String get statusMessage => _statusMessage;
  List<BluetoothDevice> get availableDevices => _availableDevices;
  String? get connectedDeviceName => _connectedDeviceName;
  BluetoothConnectionService get bluetoothService => _bluetoothService;

  BluetoothProvider() {
    _setupCallbacks();
  }

  void _setupCallbacks() {
    _bluetoothService.onConnectionChanged = (connected) {
      _isConnected = connected;
      _statusMessage = connected ? 'Connected' : 'Disconnected';
      notifyListeners();
    };

    _bluetoothService.onStatusUpdate = (status) {
      _statusMessage = status;
      notifyListeners();
    };

    _bluetoothService.onError = (error) {
      _statusMessage = error;
      notifyListeners();
    };

    _bluetoothService.onDevicesFound = (devices) {
      _availableDevices = devices;
      notifyListeners();
    };
  }

  Future<void> scanForDevices() async {
    _isScanning = true;
    _statusMessage = 'Scanning...';
    _availableDevices = [];
    notifyListeners();
    
    await _bluetoothService.scanForDevices(prefix: DEVICE_PREFIX);
    
    _isScanning = false;
    notifyListeners();
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    _statusMessage = 'Connecting to ${device.platformName}...';
    notifyListeners();
    
    await _bluetoothService.connectToDevice(device);
    
    if (_isConnected) {
      _connectedDeviceName = device.platformName;
    }
    notifyListeners();
  }

  Future<void> disconnect() async {
    await _bluetoothService.disconnect();
    _connectedDeviceName = null;
    notifyListeners();
  }

  void sendCommand(int command) {
    _bluetoothService.sendCommand(command);
  }

  @override
  void dispose() {
    _bluetoothService.dispose();
    super.dispose();
  }
}
