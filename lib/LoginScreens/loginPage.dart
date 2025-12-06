import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:projects/LoginScreens/signupPage.dart';
import 'package:provider/provider.dart';
import '../HomePage/homePage.dart';
import '../theme_provider.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  bool obscureText = true;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  Future<void> signIn() async{
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.text.trim(),
      password: password.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark
        ? [Color(0xFF0A0F1F), Color(0xFF162447)]   // deep navy gradient
        : [Color(0xFFFFFFFF), Color(0xFFE3F8FF)];  // white → soft cyan

// Text color
    final textColor = isDark
        ? Colors.white
        : Color(0xFF0D406C);  // deep blue

// Icons
    final icon = isDark
        ? Color(0xFF00E0FF)  // neon cyan for visibility
        : Color(0xFF0D406C); // deep blue

// Button / CTA
    final button = isDark
        ? Color(0xFF00E0FF)  // matches icon, standout
        : Color(0xFF0D406C); // professional deep blue

// Card/container background for inputs & form section
    final formBg = isDark
        ? Color(0xFF1F2A48) // dark navy card
        : Color(0xFFC6EEFF); // soft cyan card

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
                  color: isDark ? Colors.white : Colors.white,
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Image.asset('Images/Image2.png',),
                  Image.asset('Images/Image3.png'),
                  Positioned(
                    top: 300,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.asset('Images/Image1.png', width: 90,),
                        ),

                        Text('I-Chair', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold),)
                      ],
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: height * 0.55,
                  width: width,
                  decoration: BoxDecoration(
                    color: formBg,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(120),
                      topRight: Radius.circular(120),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 40,),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text('Sign in' , style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17, color: textColor),),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        child: TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          controller: email,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Email ID',
                            hintStyle: TextStyle(color: textColor),
                            prefixIcon: Icon(Icons.email, color: icon,),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: icon, width: 1.5),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: icon, width: 1.5),
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: TextFormField(
                          keyboardType: TextInputType.visiblePassword,
                          controller: password,
                          obscureText: obscureText,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Password',
                            hintStyle: TextStyle(color: textColor),
                            prefixIcon: Icon(Icons.lock, color: icon),
                            suffixIcon: IconButton(
                              icon: Icon(
                              obscureText ? Icons.visibility_off : Icons.visibility, color: icon,
                              ),
                              onPressed: (){
                                setState(() {
                                  obscureText = ! obscureText;
                                });
                              },
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: icon, width: 1.5),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: icon, width: 1.5),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 10,),
                      Center(
                        child: ElevatedButton(
                          onPressed: () async {
                            try{
                              await signIn();

                              //popup screen
                              showGeneralDialog(
                                context: context,
                                barrierDismissible: false,
                                barrierLabel: 'Popup',
                                transitionDuration: Duration(milliseconds: 200),
                                pageBuilder: (context, anim1, anim2) {
                                  return Center(
                                    child: Material(
                                      color: Colors.transparent,
                                      child: Container(
                                        padding: EdgeInsets.all(20),
                                        margin: EdgeInsets.symmetric(horizontal: 40),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: isDark
                                                ? [Color(0xFF0A0F1F), Color(0xFF162447)] // dark gradient
                                                : [Color(0xFFE3F8FF), Color(0xFFBAD3E0)], // light gradient
                                          ),
                                          borderRadius: BorderRadius.circular(16),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black26,
                                              blurRadius: 10,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 20),
                                            Center(
                                              child: Lottie.asset('assets/Success.json', width: 100, height: 100),
                                            ),

                                            SizedBox(height: 20),
                                            Center(
                                              child: Text(
                                                "Sign in Successfully....",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: isDark ? Colors.white : Colors.white,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );

                              Future.delayed(Duration(seconds: 4), () {
                                Navigator.of(context, rootNavigator: true).pop();
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(builder: (context) => HomePage()),
                                      (route) => false,
                                );
                              });
                            } catch(e){
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Login failed")),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: button,
                            foregroundColor: isDark ? Colors.black : Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: 130, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                            )
                          ),
                          child: Text('Log in')
                        ),
                      ),

                      SizedBox(height: 10,),
                      Center(
                        child: Text("Don't have an account yet?", style: TextStyle(
                          color: textColor,
                        ),),
                      ),

                      Center(
                        child: TextButton(
                          onPressed: (){
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context)=>SignUpPage())
                            );
                          },
                          child: Text("Create an account", style: TextStyle(
                            decoration: TextDecoration.underline,
                            decorationColor: icon,
                            color: icon,
                            fontSize: 13
                          ),),
                        )
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}
