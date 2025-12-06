import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../HomePage/homePage.dart';
import '../theme_provider.dart';
import 'loginPage.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  File ? imageSelected;
  final picker = ImagePicker();
  bool obscureText = true;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController username = TextEditingController();
  TextEditingController country = TextEditingController();
  TextEditingController bloodGroup = TextEditingController();

  Future<void> pickImage() async{
    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if(pickedImage!=null){
      setState(() {
        imageSelected = File(pickedImage.path);
      });
    }
    if (imageSelected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('⚠️ Please upload a profile photo'))
      );
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark ? Color(0xFF0A0F1F) : Color(0xFFBAD3E0);
    final container = isDark ? Color(0xFF1F2A48) : Colors.white;
    final textColor =  isDark ? Colors.white : Color(0xFF0D406C);
    final textColor1 = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final icon = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final button = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);

    return Scaffold(
      backgroundColor: bgColor,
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
                  color: isDark ? Colors.white : Colors.black,
                ),
              )
          )
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Center(
              child: ClipOval(
                child: Container(
                  width: width*1,
                  height: height*1,
                  color: container,
                  child: Column(
                    children: [
                      SizedBox(height: height*.04,),
                      Image.asset('Images/Image1.png', width: 80,),
                      SizedBox(height: height*.02,),
                      Text('Create Account', style: TextStyle(
                        fontSize: 25,
                        color: textColor1,
                        fontWeight: FontWeight.bold
                      ),),
                      SizedBox(height: height*.03,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          //Image picker
                          GestureDetector(
                            onTap: pickImage,
                            child: Container(
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: textColor1,
                                  width: 2,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 35,
                                backgroundColor: container,
                                backgroundImage:
                                imageSelected != null ? FileImage(imageSelected!) : null,
                                child: imageSelected == null
                                    ? Icon(Icons.camera_alt, color: textColor1, size: 25)
                                    : null,
                              ),
                            ),
                          ),

                          SizedBox(width: 20,),
                          ElevatedButton(
                            onPressed: (){
                              pickImage();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: textColor1,
                            ),
                            child: Text('Upload Photo', style: TextStyle(
                              color: container
                            ),)
                          )
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        child: TextFormField(
                          keyboardType: TextInputType.text,
                          controller: username,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Username',
                            hintStyle: TextStyle(color: textColor),
                            prefixIcon: Icon(Icons.person, color: icon,),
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
                        padding: const EdgeInsets.symmetric(horizontal: 50),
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
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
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

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: TextFormField(
                          keyboardType: TextInputType.text,
                          controller: country,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Country',
                            hintStyle: TextStyle(color: textColor),
                            prefixIcon: Icon(Icons.countertops, color: icon,),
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
                        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        child: TextFormField(
                          keyboardType: TextInputType.text,
                          controller: bloodGroup,
                          style: TextStyle(color: textColor),
                          decoration: InputDecoration(
                            hintText: 'Blood Group',
                            hintStyle: TextStyle(color: textColor),
                            prefixIcon: Icon(Icons.bloodtype, color: icon,),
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

                      Center(
                        child: ElevatedButton(
                            onPressed: () async {
                              if(username.text.isEmpty || email.text.isEmpty || password.text.isEmpty || country.text.isEmpty || bloodGroup.text.isEmpty){
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('⚠️ Please fill all the fields'))
                                );
                                return;
                              }
                              try {
                                UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                    email: email.text.trim(),
                                    password: password.text.trim()
                                );

                                User? user = userCredential.user;

                                //convert image into bytes to read it
                                final bytes = await imageSelected!.readAsBytes();
                                final base64Image = base64Encode(bytes);

                                //accessing Firebase Storage where data is stored
                                await FirebaseFirestore.instance.collection('client').doc(user!.uid).set({
                                  'name': username.text,
                                  'email': email.text,
                                  'country': country.text,
                                  'bloodGroup' : bloodGroup.text,
                                  'profileImage' : base64Image,
                                }, SetOptions(merge: true));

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
                                                  "Account is Successfully Registered....",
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

                                Future.delayed(Duration(seconds: 4), (){
                                  Navigator.of(context, rootNavigator: true).pop();
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(builder: (context) => HomePage()),
                                      (route) => false,
                                  );
                                });
                              }catch(e){
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Error: $e')),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: button,
                                foregroundColor: isDark ? Colors.black : Colors.white,
                                padding: EdgeInsets.symmetric(horizontal: 90, vertical: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)
                                )
                            ),
                            child: Text('Sign up')
                        ),
                      ),

                      SizedBox(height: 10,),
                      Center(
                        child: Text("Already have an account?", style: TextStyle(
                          color: textColor,
                        ),),
                      ),

                      Center(
                          child: TextButton(
                            onPressed: (){
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context)=>LogInPage())
                              );
                            },
                            child: Text("Sign in", style: TextStyle(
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
              ),
            )
          ],
        ),
      ),
    );
  }
}
