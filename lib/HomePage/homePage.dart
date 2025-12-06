import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:projects/HomePage/sosScreen.dart';
import 'package:provider/provider.dart';
import '../About Us/aboutUs.dart';
import '../LoginScreens/loginPage.dart';
import '../Settings/setting.dart';
import '../theme_provider.dart';
import '../providers/bluetooth_provider.dart';
import '../widgets/bluetooth_dialog.dart';
import 'conversion.dart';
import 'hospital.dart';
import 'location.dart';
import 'movement.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomepageState();
}

class _HomepageState extends State<HomePage> {
  bool isDrawerOpen = false;
  String username = '';
  String email = '';
  String image = '';

  @override
  void initState(){
    super.initState();
    loadUser();
  }
  
  Future<void> loadUser() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if(uid==null) return;
    try{
      final doc = await FirebaseFirestore.instance.collection('client').doc(uid).get();
      if (doc.exists) {
        setState(() {
          username = doc.data()?['name'] ?? '';
          email = doc.data()?['email'] ?? '';
          image = doc.data()?['profileImage'] ?? '';
        });
      }
    }catch(e){
      debugPrint('ERROR: $e');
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

    final icon = isDark
        ? Color(0xFF00E0FF)
        : Color(0xFF0D406C);

    final textColor = isDark
        ? Colors.white
        : Color(0xFF0D406C);

    final container = isDark ? Color(0xFF1F2A48) : Color(0xFFC6EEFF); // soft light cyan card

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: Padding(
          padding: const EdgeInsets.only(left: 8, top: 20),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: (){
              setState(() {
                isDrawerOpen = !isDrawerOpen;
              });
            },
            icon: Icon(
              Icons.menu,
              size: 30,
              color: icon,)
          ),
        ),

        title: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Text('Home', style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: icon,
          ),),
        ),

        actions: [
          // Bluetooth Connect Button
          Consumer<BluetoothProvider>(
            builder: (context, bluetoothProvider, child) {
              return Padding(
                padding: const EdgeInsets.only(top: 20, right: 8),
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (bluetoothProvider.isConnected) {
                      // Show disconnect confirmation
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: isDark ? Color(0xFF1A3B5D) : Colors.white,
                          title: Text(
                            'Disconnect?',
                            style: TextStyle(
                              color: isDark ? Colors.white : Color(0xFF0D406C),
                            ),
                          ),
                          content: Text(
                            'Do you want to disconnect from ${bluetoothProvider.connectedDeviceName}?',
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.grey,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                bluetoothProvider.disconnect();
                                Navigator.pop(context);
                              },
                              child: Text('Disconnect', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    } else {
                      // Show connection dialog
                      showDialog(
                        context: context,
                        builder: (context) => BluetoothDialog(),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: bluetoothProvider.isConnected
                        ? Colors.green
                        : (isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C)),
                    foregroundColor: bluetoothProvider.isConnected
                        ? Colors.white
                        : (isDark ? Colors.black : Colors.white),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: Icon(
                    bluetoothProvider.isConnected
                        ? Icons.bluetooth_connected
                        : Icons.bluetooth,
                    size: 18,
                  ),
                  label: Text(
                    bluetoothProvider.isConnected ? 'Connected' : 'Connect',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              );
            },
          ),
          
          // SOS Button
          Padding(
            padding: const EdgeInsets.only(top: 20, right: 8),
            child: IconButton(
              onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => SosScreen())
                );
              },
              icon: Icon(
                Icons.sos,
                color: Colors.red,
                size: 28,
              ),
            ),
          ),

          // Theme Toggle
          Padding(
            padding: const EdgeInsets.only(top: 20, right: 12),
            child: IconButton(
                onPressed: (){
                  theme.toggleTheme(!isDark);
                },
                icon: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  size: 25,
                  color: isDark ? Colors.white : Color(0xFF0D406C),
                )
            ),
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: bgColor
              )
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: height*.2,),
                  Container(
                    height: height*.2,
                    width: width*.9,
                    decoration: BoxDecoration(
                      color: container,
                      borderRadius: BorderRadius.circular(10)
                    ),
                    child: Row(
                      children: [
                        Image.asset('Images/Image1.png'),
                        Column(
                          children: [
                            SizedBox(height: 30,),
                            Text('Welcome to', style: TextStyle(
                                fontSize: 22,
                                color: textColor,
                                fontWeight: FontWeight.bold
                            ),),
                            Text('I chair', style: TextStyle(
                                fontSize: 22,
                                color: icon,
                                fontWeight: FontWeight.bold
                            ),),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height*.1,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context)=>Conversion())
                            );
                          },
                          child: Container(
                            height: height*.1,
                            width: width*.34,
                            decoration: BoxDecoration(
                                color: container,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Icon(
                              Icons.bed,
                              color: icon,
                              size: 60,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context)=>Movement())
                            );
                          },
                          child: Container(
                            height: height*.1,
                            width: width*.34,
                            decoration: BoxDecoration(
                                color: container,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Icon(
                              Icons.wheelchair_pickup,
                              color: icon,
                              size: 60,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Conversion', style: TextStyle(
                          fontSize: 16,
                          color: icon,
                          fontWeight: FontWeight.bold
                        ),),
                        Text('Movement', style: TextStyle(
                          fontSize: 16,
                          color: icon,
                          fontWeight: FontWeight.bold
                        ),),
                      ],
                    ),
                  ),

                  SizedBox(height: height*.05,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: (){
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(builder: (context)=>Location())
                            // );
                          },
                          child: Container(
                            height: height*.1,
                            width: width*.34,
                            decoration: BoxDecoration(
                                color: container,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Icon(
                              Icons.location_on_rounded,
                              color: icon,
                              size: 60,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context)=>Hospital())
                            );
                          },
                          child: Container(
                            height: height*.1,
                            width: width*.34,
                            decoration: BoxDecoration(
                                color: container,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Icon(
                              Icons.local_hospital_outlined,
                              color: icon,
                              size: 60,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Location', style: TextStyle(
                            fontSize: 16,
                            color: icon,
                            fontWeight: FontWeight.bold
                        ),),
                        Text('Hospital', style: TextStyle(
                            fontSize: 16,
                            color: icon,
                            fontWeight: FontWeight.bold
                        ),),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          if(isDrawerOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: (){
                setState(() {
                  isDrawerOpen = false;
                });
              },
              child: Container(
                color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.1),
              ),
            )
          ),

          AnimatedPositioned(
            duration: Duration(milliseconds: 300),
            top: 0,
            bottom: 0,
            left: isDrawerOpen ? 0 : -width*0.6,
            child: Container(
              width: width*0.45,
              decoration: BoxDecoration(
                color: isDark ? Colors.black.withOpacity(0.9) : Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                )
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: image.isNotEmpty
                        ? MemoryImage(base64Decode(image))
                        : AssetImage('Images/Image4.png') as ImageProvider,
                      ),
                    ),

                    Text(username.isNotEmpty ? username : 'User087', style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                    ),),

                    SizedBox(height: 10,),
                    Text(email.isNotEmpty ? email : 'random@gmail.com', style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),),

                    SizedBox(height: 40,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context)=>Setting())
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.settings, color: Colors.white, size: 20,),
                            SizedBox(width: 10,),
                            Text('Setting', style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),)
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),

                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context)=>AboutUs())
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.info, color: Colors.white, size: 20,),
                            SizedBox(width: 10,),
                            Text('About Us', style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),)
                          ],
                        ),
                      ),
                    ),


                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),

                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context)=>Location())
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white, size: 20,),
                            SizedBox(width: 10,),
                            Text('Location', style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              overflow: TextOverflow.ellipsis
                            ),)
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                    ),

                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context)=> LogInPage()),
                            (route) => false,
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Colors.red, size: 20,),
                            SizedBox(width: 10,),
                            Text('Logout', style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.red,
                            ),),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ),
            ),
          )
        ],
      ),
    );
  }
}
