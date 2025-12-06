import 'package:flutter/material.dart';
import 'package:projects/HomePage/sosScreen.dart';
import 'package:provider/provider.dart';

import '../theme_provider.dart';
import '../providers/bluetooth_provider.dart';
import '../services/bluetooth_commands.dart';

class Conversion extends StatefulWidget {
  const Conversion({super.key});

  @override
  State<Conversion> createState() => _ConversionState();
}

class _ConversionState extends State<Conversion> {
  int selectedIndex = 0;

  void _sendPositionCommand(int index) {
    final bluetoothProvider = Provider.of<BluetoothProvider>(context, listen: false);
    
    if (!bluetoothProvider.isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please connect to wheelchair first'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      selectedIndex = index;
    });

    // Send appropriate command based on selection
    switch (index) {
      case 0: // Bed → Should send REST
        bluetoothProvider.sendCommand(BluetoothCommands.REST);
        break;
      case 1: // Normal
        bluetoothProvider.sendCommand(BluetoothCommands.NORMAL);
        break;
      case 2: // Recline → Should send TILT
        bluetoothProvider.sendCommand(BluetoothCommands.TILT);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark
        ? [Color(0xFF0A0F1F), Color(0xFF162447)]
        : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];
    final border =  isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final textColor = isDark ? Colors.white : Color(0xFF0D406C);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: IconButton(
                    onPressed: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context)=>SosScreen())
                      );
                    },
                    icon: Icon(
                      Icons.sos,
                      size: 25,
                      color: Colors.red,
                    )
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: IconButton(
                    onPressed: (){
                      theme.toggleTheme(!isDark);
                    },
                    icon: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 25,
                      color: isDark ? Colors.white : Colors.black,
                    )
                ),
              )
            ],
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: bgColor
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: height*.1,),
            
            // Connection Status Indicator
            Consumer<BluetoothProvider>(
              builder: (context, bluetoothProvider, child) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: bluetoothProvider.isConnected
                        ? Colors.green.withOpacity(0.2)
                        : Colors.red.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: bluetoothProvider.isConnected ? Colors.green : Colors.red,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        bluetoothProvider.isConnected
                            ? Icons.bluetooth_connected
                            : Icons.bluetooth_disabled,
                        color: bluetoothProvider.isConnected ? Colors.green : Colors.red,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        bluetoothProvider.isConnected
                            ? 'Connected to ${bluetoothProvider.connectedDeviceName}'
                            : 'Not connected - Please connect first',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            
            SizedBox(height: height*.02,),
            Row(
              children: [
                SizedBox(height: height*.15,width: width*.07,),
                GestureDetector(
                  onTap: () => _sendPositionCommand(0),
                  child: Container(
                    height: height*.06,
                    width: width*.25,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(
                        color: selectedIndex == 0 ? border : Colors.transparent,
                        width: 2
                      ),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text('Bed', style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: textColor
                      ),),
                    ),
                  ),
                ),

                const SizedBox(width: 20,),
                GestureDetector(
                  onTap: () => _sendPositionCommand(1),
                  child: Container(
                    height: height*.06,
                    width: width*.25,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                            color: selectedIndex == 1 ? border : Colors.transparent,
                            width: 2
                        ),
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text('Normal', style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: textColor
                      ),),
                    ),
                  ),
                ),

                const SizedBox(width: 20,),
                GestureDetector(
                  onTap: () => _sendPositionCommand(2),
                  child: Container(
                    height: height*.06,
                    width: width*.25,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                            color: selectedIndex == 2 ? border : Colors.transparent,
                            width: 2
                        ),
                        borderRadius: BorderRadius.circular(15)
                    ),
                    child: Center(
                      child: Text('Recline', style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: textColor
                      ),),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
