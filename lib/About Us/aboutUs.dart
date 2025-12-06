import 'package:flutter/material.dart';
import 'package:projects/About%20Us/privacyPolicy.dart';
import 'package:projects/About%20Us/termsOfUse.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';
import 'contactUs.dart';

class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  State<AboutUs> createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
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
            SizedBox(height: height*.16,),
            Text('About Us', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: textColor1),),

            SizedBox(height: height*.012,),
            Image.asset('Images/Image1.png', width: width*.3,),

            SizedBox(height: height*.015,),
            Text('I Chair', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: textColor1),),

            SizedBox(height: height*.0,),
            Text('Version 2.0', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textColor1),),

            SizedBox(height: height*.07,),
            Container(
              height: height*.3,
              width: width*.88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: formBg,
              ),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: (){
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context)=> PrivacyPolicy(),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.policy,color: textColor),
                            SizedBox(width: 20),
                            Text("Privacy Policy",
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
                            MaterialPageRoute(builder: (context)=> TermsOfUse(),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            Icon(Icons.gavel, color: textColor,),
                            SizedBox(width: 20),
                            Text("Terms of use",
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
                          MaterialPageRoute(builder: (context)=> ContactUs(),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Icon(Icons.call, color: textColor,),
                          SizedBox(width: 20),
                          Text("Contact Us",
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
          ],
        ),
      ),
    );
  }
}
