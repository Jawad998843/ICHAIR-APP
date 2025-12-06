import 'package:flutter/material.dart';
import 'package:projects/theme_provider.dart';
import 'package:provider/provider.dart';

import 'LoginScreens/loginPage.dart';
import 'LoginScreens/signupPage.dart';

class StartUpPage extends StatefulWidget {
  const StartUpPage({super.key});

  @override
  State<StartUpPage> createState() => _StartUpPageState();
}

class _StartUpPageState extends State<StartUpPage> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark
        ? [Color(0xFF0A0F1F), Color(0xFF162447)]
        : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];
    final buttonPrimary = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final buttonSecondary = isDark ? Color(0xFF273763) : Color(0xFF9ED9FF);
    final textColor = isDark ? Colors.white : Color(0xFF0D406C);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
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
          )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Image.asset("Images/Image1.png", width: width*.7, fit: BoxFit.contain,)),
            SizedBox(height: height*.1,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>LogInPage())
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonPrimary,
                foregroundColor: isDark ? Colors.black : Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 100, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                )
              ),
              child: Text('Login', style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400
              ),)
            ),
            SizedBox(height: height*.03,),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>SignUpPage())
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonSecondary,
                foregroundColor: textColor,
                padding: EdgeInsets.symmetric(horizontal: 90, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: isDark ? Colors.white :  Color(0xFF072D4B),
                    width: 2
                  )
                )
              ),
              child: Text('Sign up', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),)
            ),
          ],
        ),
      ),
    );
  }
}
