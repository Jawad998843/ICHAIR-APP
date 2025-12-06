import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:provider/provider.dart';
import '../providers/bluetooth_provider.dart';
import '../theme_provider.dart';

class BluetoothDialog extends StatelessWidget {
  const BluetoothDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final bluetoothProvider = Provider.of<BluetoothProvider>(context);
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;

    return Dialog(
      backgroundColor: isDark ? Color(0xFF1A3B5D) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        constraints: BoxConstraints(maxHeight: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Connect to Device',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Color(0xFF0D406C),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    Icons.close,
                    color: isDark ? Colors.white : Color(0xFF0D406C),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 20),
            
            // Status Message
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? Color(0xFF0A0F1F) : Color(0xFFE3F8FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    bluetoothProvider.isScanning
                        ? Icons.bluetooth_searching
                        : bluetoothProvider.isConnected
                            ? Icons.bluetooth_connected
                            : Icons.bluetooth_disabled,
                    color: bluetoothProvider.isConnected
                        ? Colors.green
                        : isDark
                            ? Color(0xFF00E0FF)
                            : Color(0xFF0D406C),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      bluetoothProvider.statusMessage,
                      style: TextStyle(
                        color: isDark ? Colors.white : Color(0xFF0D406C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20),
            
            // Device List or Scanning Indicator
            Expanded(
              child: bluetoothProvider.isScanning
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Searching for devices...',
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : bluetoothProvider.availableDevices.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.bluetooth_disabled,
                                size: 60,
                                color: isDark ? Colors.white30 : Colors.grey,
                              ),
                              SizedBox(height: 20),
                              Text(
                                'No devices found',
                                style: TextStyle(
                                  color: isDark ? Colors.white70 : Colors.grey,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Make sure your device is powered on',
                                style: TextStyle(
                                  color: isDark ? Colors.white.withOpacity(0.5) : Colors.grey,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: bluetoothProvider.availableDevices.length,
                          itemBuilder: (context, index) {
                            final device = bluetoothProvider.availableDevices[index];
                            return Card(
                              color: isDark ? Color(0xFF0A0F1F) : Color(0xFFE3F8FF),
                              margin: EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                leading: Icon(
                                  Icons.bluetooth,
                                  color: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                                ),
                                title: Text(
                                  device.platformName,
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Color(0xFF0D406C),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  device.remoteId.toString(),
                                  style: TextStyle(
                                    color: isDark ? Colors.white70 : Colors.grey,
                                    fontSize: 11,
                                  ),
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                                ),
                                onTap: () async {
                                  await bluetoothProvider.connectToDevice(device);
                                  if (bluetoothProvider.isConnected) {
                                    Navigator.of(context).pop();
                                  }
                                },
                              ),
                            );
                          },
                        ),
            ),
            
            SizedBox(height: 20),
            
            // Scan/Retry Button
            if (!bluetoothProvider.isScanning)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => bluetoothProvider.scanForDevices(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                    foregroundColor: isDark ? Colors.black : Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: Icon(Icons.refresh),
                  label: Text(
                    bluetoothProvider.availableDevices.isEmpty
                        ? 'Start Scan'
                        : 'Scan Again',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
