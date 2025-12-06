import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:projects/Settings/setting.dart';
import 'package:provider/provider.dart';

import '../HomePage/sosScreen.dart';
import '../theme_provider.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  File ? imageSelected;
  final picker = ImagePicker();
  bool obscureText = true;
  TextEditingController username = TextEditingController();
  TextEditingController country = TextEditingController();
  TextEditingController bloodGroup = TextEditingController();
  String image = '';
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    setState(() {
      isLoading = true;
    });
    final user = await FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final doc = await FirebaseFirestore.instance.collection('client').doc(
          user.uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        username.text = data['name'] ?? ' ';
        country.text = data['country'] ?? '';
        bloodGroup.text = data['bloodGroup'] ?? '';
        image = data['profileImage'];
      }
    } catch (e) {
      debugPrint('Error loading user data: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> PickImage() async{
    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if(pickedImage!=null){
      setState(() {
        imageSelected = File(pickedImage.path);
      });
    }
  }

  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    setState(() => isLoading = true);

    try {
      final updatedData = {
        'name': username.text.trim(),
        'country': country.text.trim(),
        'bloodGroup': bloodGroup.text.trim(),
        'profileImage': imageSelected != null
            ? base64Encode(await imageSelected!.readAsBytes())
            : image,
      };

      await FirebaseFirestore.instance
          .collection('client')
          .doc(user.uid)
          .update(updatedData);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profile Updated ✅')),
      );

      Navigator.pop(context, true); // Return to previous screen (optional)
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating profile: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    final theme = Provider.of<ThemeProvider>(context);
    final isDark = theme.isDark;
    final bgColor = isDark ? [Color(0xFF0A0F1F), Color(0xFF0A0F1F)] : [Color(0xFFFFFFFF), Color(0xFFFFFFFF)];
    final textColor = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final container = isDark ? Colors.black : Colors.white;
    final textColor1 = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);
    final icon = isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C);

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
          ],
        ),
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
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

              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: IconButton(
                    onPressed: (){
                      theme.toggleTheme(!isDark);
                    },
                    icon: Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 25,
                      color: isDark ? Colors.white : Colors.black,
                    )
                ),
              )
            ],
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: isLoading
      ? Center(child: CircularProgressIndicator(color: isDark ? Colors.orange : Colors.blue,),)
      : Container(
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
              SizedBox(height: height*.15,),
              Container(
                height: height*.75,
                width: width*.88,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: isDark ? Color(0xFF162447) : Color(0xFFE3F8FF),
                ),
                child: Column(
                  children: [
                    SizedBox(height: height*.05,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //Image picker
                        GestureDetector(
                          onTap: PickImage,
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
                              backgroundImage: imageSelected != null
                              ? FileImage(imageSelected!)
                              : (MemoryImage(base64Decode(image!))
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 20,),
                        ElevatedButton(
                            onPressed: (){
                              PickImage();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: textColor1,
                            ),
                            child: Text('Edit Photo', style: TextStyle(
                                color: container
                            ),)
                        )
                      ],
                    ),

                    SizedBox(height: 30),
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
                          suffixIcon: IconButton(
                            onPressed: (){

                            },
                            icon: Icon(Icons.edit, color: icon,)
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
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      child: TextFormField(
                        keyboardType: TextInputType.text,
                        controller: country,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          hintText: 'Country',
                          hintStyle: TextStyle(color: textColor),
                          prefixIcon: Icon(Icons.countertops, color: icon,),
                          suffixIcon: IconButton(
                              onPressed: (){

                              },
                              icon: Icon(Icons.edit, color: icon,)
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
                        controller: bloodGroup,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          hintText: 'Blood Group',
                          hintStyle: TextStyle(color: textColor),
                          prefixIcon: Icon(Icons.bloodtype, color: icon,),
                          suffixIcon: IconButton(
                              onPressed: (){

                              },
                              icon: Icon(Icons.edit, color: icon,)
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

                    SizedBox(height: 40,),
                    ElevatedButton(
                      onPressed: (){
                        saveProfile();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context)=> Setting())
                        );
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? Color(0xFF00E0FF) : Color(0xFF0D406C),
                          foregroundColor: isDark ? Colors.black : Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 95),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          )
                      ),
                      child: Text('Save'),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
