import 'package:flutter/material.dart';
import 'package:projects/Settings/profile.dart';
import 'package:provider/provider.dart';
import '../HomePage/homePage.dart';
import '../HomePage/sosScreen.dart';
import '../LoginScreens/loginPage.dart';
import '../theme_provider.dart';
import 'appTheme.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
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
            padding: const EdgeInsets.only(top: 10,right: 10),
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height*.27,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: (){
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context)=>HomePage()),
                          (route) => false,
                        );
                      },
                      icon: Icon(Icons.arrow_back_outlined, color: isDark? Colors.white : Color(0xFF0D406C), size: 25),
                    ),
                    SizedBox(width: 10,),
                    Text('Setting', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isDark? Colors.white : Color(0xFF0D406C))),
                  ],
                ),
              ),
              SizedBox(height: height*.06,),
              Center(
                child: Container(
                  height: height*.3,
                  width: width*.88,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: formBg,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: (){
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context)=> Profile(),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Icon(Icons.person,color: textColor),
                              SizedBox(width: 20),
                              Text("Profile",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal, color: textColor),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10,),
                                child: Icon(Icons.arrow_forward_ios_outlined, color: textColor, size: 18),
                              ),
                            ],
                          )
                        ),
                      ),

                      SizedBox(height: 10),
                      Divider(thickness: 1,color: textColor,),

                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: (){
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context)=> AppTheme(),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Icon(Icons.dark_mode, color: textColor,),
                              SizedBox(width: 20),
                              Text("App Theme",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal, color: textColor),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10,),
                                child: Icon(Icons.arrow_forward_ios_outlined, color: textColor, size: 18),
                              ),
                            ],
                          )
                        ),
                      ),

                      SizedBox(height: 10),
                      Divider(thickness: 1,color: textColor,),

                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: (){
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context)=> LogInPage(),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Icon(Icons.logout_outlined, color: textColor,),
                              SizedBox(width: 20),
                              Text("Log Out",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.normal, color: textColor),
                              ),
                              Spacer(),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10,),
                                child: Icon(Icons.arrow_forward_ios_outlined, color: textColor, size: 18),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
