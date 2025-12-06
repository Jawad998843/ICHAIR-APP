import 'package:flutter/material.dart';
import 'package:projects/Settings/setting.dart';
import 'package:provider/provider.dart';

import '../HomePage/sosScreen.dart';
import '../theme_provider.dart';

class AppTheme extends StatefulWidget {
  const AppTheme({super.key});

  @override
  State<AppTheme> createState() => _AppThemeState();
}

class _AppThemeState extends State<AppTheme> {
  int button1 = 1;
  int button2 = 2;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark ? [Color(0xFF0A0F1F), Color(0xFF162447)] : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];
    final textColor = isDark ? Colors.white : Color(0xFF0D406C);
    final formBg = isDark ? Color(0xFF1F2A48) : Color(0xFFC6EEFF);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Image.asset('Images/Image1.png', width: 50, height: 40, fit: BoxFit.cover,),
        title: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text('I Chair', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textColor),),
            ),
            //COnnected Logic here
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(' : Connected', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.green),),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 10, right: 10),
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
            )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height*.28,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: (){
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context)=>Setting()),
                      );
                    },
                    icon: Icon(Icons.arrow_back_outlined, color: isDark? Colors.white : Color(0xFF0D406C), size: 25),
                  ),
                  SizedBox(width: 10,),
                  Text('App Theme',style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark? Colors.white : Color(0xFF0D406C))),
                ],
              ),
            ),
            SizedBox(height: height*.05,),
            Center(
              child: Container(
                height: height*.25,
                width: width*.88,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: formBg,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    RadioListTile<bool>(
                      value: false,
                      groupValue: isDark,
                      activeColor: isDark ? Colors.white : Color(0xFF0D406C),
                      title: Text("Light Theme", style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.w500)),
                      onChanged: (value) {
                        theme.toggleTheme(value!);
                      },
                    ),

                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 27),
                      child: Divider(
                        thickness: 1,
                        color: textColor,
                      ),
                    ),

                    SizedBox(height: 10),
                    RadioListTile<bool>(
                      value: true,
                      groupValue: isDark,
                      activeColor: isDark ? Colors.white : Color(0xFF0D406C),
                      title: Text("Dark Theme", style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.w500)),
                      onChanged: (value) {
                        theme.toggleTheme(value!);
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
