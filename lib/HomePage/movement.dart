import 'package:flutter/material.dart';
import 'package:projects/HomePage/sosScreen.dart';
import 'package:provider/provider.dart';

import '../theme_provider.dart';
import '../providers/bluetooth_provider.dart';
import '../services/bluetooth_commands.dart';

class Movement extends StatefulWidget {
  const Movement({super.key});

  @override
  State<Movement> createState() => _MovementState();
}

class _MovementState extends State<Movement> {
  void _sendCommand(int command) {
    final bluetoothProvider = Provider.of<BluetoothProvider>(context, listen: false);
    bluetoothProvider.sendCommand(command);
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark
        ? [Color(0xFF0A0F1F), Color(0xFF162447)]
        : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];

    final icon = isDark
        ? Color(0xFF00E0FF)
        : Color(0xFF0D406C);

    final textColor = isDark
        ? Colors.white
        : Color(0xFF0D406C);

    final container = isDark
        ? [Color(0xFF1A3B5D), Color(0xFF1A3B5D)]       // dark gradient
        : [Color(0xFFDFF6FF), Color(0xFFDFF6FF)];      // soft cyan gradient

    final container1 = isDark
        ? Color(0xFF00E0FF)
        : Color(0xFFAEE9FF);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height*.15),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: IconButton(
                        onPressed: (){
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back_outlined, color: textColor,)
                    ),
                  ),
                  Text('Movement Control', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor),),
                ],
              ),

              SizedBox(height: height*.06),
              Consumer<BluetoothProvider>(
                builder: (context, bluetoothProvider, child) {
                  final isConnected = bluetoothProvider.isConnected;
                  
                  return Center(
                    child: Container(
                      height: 250,
                      width: 250,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: container
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                                onPressed: isConnected ? () => _sendCommand(BluetoothCommands.FORWARD) : null,
                                icon: Icon(
                                  Icons.keyboard_arrow_up_rounded, 
                                  size: 75, 
                                  color: isConnected ? icon : Colors.grey,
                                )
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                IconButton(
                                    onPressed: isConnected ? () => _sendCommand(BluetoothCommands.LEFT) : null,
                                    icon: Icon(
                                      Icons.keyboard_arrow_left_rounded, 
                                      size: 75, 
                                      color: isConnected ? icon : Colors.grey,
                                    )
                                ),
                                Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                      color: container1,
                                      shape: BoxShape.circle
                                  ),
                                  child: IconButton(
                                    onPressed: isConnected ? () => _sendCommand(BluetoothCommands.STOP) : null,
                                    icon: Icon(
                                      Icons.stop,
                                      color: isConnected ? Colors.red : Colors.grey,
                                    ),
                                  ),
                                ),
                                IconButton(
                                    onPressed: isConnected ? () => _sendCommand(BluetoothCommands.RIGHT) : null,
                                    icon: Icon(
                                      Icons.keyboard_arrow_right_rounded, 
                                      size: 75, 
                                      color: isConnected ? icon : Colors.grey,
                                    )
                                ),
                              ],
                            ),
                            IconButton(
                                onPressed: isConnected ? () => _sendCommand(BluetoothCommands.BACKWARD) : null,
                                icon: Icon(
                                  Icons.keyboard_arrow_down_rounded, 
                                  size: 70, 
                                  color: isConnected ? icon : Colors.grey,
                                )
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
