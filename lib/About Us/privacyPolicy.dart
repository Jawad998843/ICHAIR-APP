import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme_provider.dart';
import 'aboutUs.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark ? [Color(0xFF0A0F1F), Color(0xFF162447)] : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];
    final textColor = isDark ? Colors.white : Color(0xFF0D406C);
    final textColor1 = isDark ? Colors.white : Color(0xFF0D406C);
    final formBg = isDark ? Color(0xFF1F2A48) : Color(0xFFC6EEFF);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: (){
            Navigator.pushReplacement(
              context, 
              MaterialPageRoute(builder: (context)=> AboutUs())
            );
          }, icon: Icon(Icons.arrow_back, color: textColor1,)
        ),
        elevation: 0,
        actions: [
          IconButton(
              onPressed: (){
                theme.toggleTheme(!isDark);
              },
              icon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  size: 25,
                  color: isDark ? Colors.white : Colors.black,
                ),
              )
          )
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
            SizedBox(height: height*.2,),
            Text('Privacy Policy', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: textColor1),),

            SizedBox(height: height*.05,),
            Container(
              height: height*.6,
              width: width*.88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: formBg,
              ),
              child: Column(
                children: [
                  SizedBox(height: height*.03,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    child: Text("This app is designed to support patients using a smart wheelchair.",
                      maxLines: 2, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    child: Text("We collect limited technical data (Bluetooth connection, usage activity, and optional location for SOS/hospital calling).",
                      maxLines: 4, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    child: Text("No personal or medical data is stored. Data stays on your device.",
                      maxLines: 12, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    child: Text("We do not share or sell your data. Permissions like Bluetooth and Location are only used to operate wheelchair features.",
                      maxLines: 12, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                    child: Text("You can revoke permissions at any time, but some features may stop working.",
                      maxLines: 12, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  SizedBox(height: height*.03,),
                  ElevatedButton(
                    onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context)=>AboutUs())
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                      foregroundColor: isDark? Colors.black : Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 90),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    child: Text('Agree')
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
