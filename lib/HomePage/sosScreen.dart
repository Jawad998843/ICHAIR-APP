import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark
        ? [Color(0xFF0A0F1F), Color(0xFF162447)]      // dark navy → deep blue
        : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];     // white → soft medical cyan
    final textColor = isDark
        ? Colors.white
        : Color(0xFF0D406C);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: height*.14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Image.asset('Images/Image1.png', width: 50, height: 40, fit: BoxFit.cover,),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text('I Chair', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textColor),),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height*.08,),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Colors.white,
                          Colors.orange,
                          Colors.white,
                          Colors.orange,
                        ]
                      )
                    ),
                  ),

                  GestureDetector(
                    onTap: (){
                     //Sos Logic Here
                    },
                    child: Container(
                      height: 250,
                      width: 250,
                      decoration: BoxDecoration(
                        color: Color(0xFFF51F0A),
                        shape: BoxShape.circle,
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: height*.08,),
                          Text('SOS', style: TextStyle(
                              fontSize: 60, fontWeight: FontWeight.w900, color: Colors.white
                          ),),

                          Text('Press 3 Seconds', style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.normal, color: Colors.white
                          ),)
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height*.07,),
              Text('Press and hold to send an emergency alert to the hospital or family contacts',maxLines: 2,textAlign: TextAlign.center, style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w500, color: textColor
              ),)
            ],
          ),
        ),
      ),
    );
  }
}
