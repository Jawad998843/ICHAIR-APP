import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme_provider.dart';
import 'aboutUs.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactusState();
}

class _ContactusState extends State<ContactUs> {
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
        automaticallyImplyLeading: false,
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
            Row(
              children: [
                IconButton(
                    onPressed: (){
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context)=>AboutUs())
                      );
                    },
                    icon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Icon(
                        Icons.arrow_back_outlined,
                        size: 25,
                        color: isDark ? Colors.white : Color(0xFF0D406C),
                      ),
                    )
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Text('Contact us', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: textColor1),),
                ),
              ],
            ),

            SizedBox(height: height*.05,),
            Container(
              height: height*.4,
              width: width*.88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: formBg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height*.03,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    child: Text("Have questions, feedback, or need help?",
                      maxLines: 2, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    child: Text("You can reach out through the app's Contact Support section or email us directly at:",
                      maxLines: 3, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    child: Text("Email: azexpert50@gmail.com",
                      textAlign: TextAlign.justify ,maxLines: 12, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                    child: Text("We'll respond as soon as possible to assist with any technical or feature-related issues.",
                      textAlign: TextAlign.justify ,maxLines: 12, style: TextStyle(fontWeight: FontWeight.normal, fontSize: 15, color: textColor),),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
