import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:untitled/components/parent/home.dart';
import 'package:untitled/components/staff/home.dart';
import 'package:untitled/services/authservices.dart';

import 'admin/home.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginPage> {
  Future<void> check()
  async {
    if(selectedRole=="Parent")
      {
        UserCredential user= await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        var role=await FirebaseFirestore.instance.collection("users").where("email",isEqualTo: emailController.text).get();
        if(role.docs[0].data()["role"]!="parent")
          {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Invalid Credentials"),
              ),
            );
          }
        else
          {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => const HomeScreen(),
              ),
            );
          }

      }
    else if(selectedRole=="Teacher")
    {
      UserCredential user= await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      print("user");
      print(user.user!.uid);
      var role=await FirebaseFirestore.instance.collection("users").where("email",isEqualTo: emailController.text).get();
      print("role");
      print(role.docs[0].data()["role"]);
      if(role.docs[0].data()["role"]!="staff")
        {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Invalid Credentials"),
            ),
          );
        }
      else
        {
          Authservices auth=Authservices();
          auth.setStaff(context,emailController.text);

          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) => StaffHomeScreen(),
            ),
          );
        }


    }
    else
      {
        print(emailController.text);
        print(passwordController.text);
        UserCredential user= await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        var role=await FirebaseFirestore.instance.collection("users").where("email",isEqualTo: emailController.text).get();
        if(role.docs[0].data()["role"]=="admin")
        {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Invalid Credentials"),
            ),
          );
        }
        else
          {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) => AdminHomeScreen(),
              ),
            );
          }

       print(user);
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => AdminHomeScreen(),
          ),
        );
      }

  }
  String selectedRole = 'Parent';

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  /// ---------- ROLE CARD ----------
  Widget roleCard(String role, IconData icon) {
    bool isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue.shade50
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color:
            isSelected ? Colors.blue : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor:
              isSelected ? Colors.blue : Colors.grey,
              child: Icon(icon,
                  color: Colors.white, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              role,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color:
                isSelected ? Colors.blue : Colors.black54,
              ),
            )
          ],
        ),
      ),
    );
  }

  /// ---------- INPUT FIELD ----------
  Widget inputField(
      TextEditingController controller,
      String hint,
      IconData icon,
      {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      enabled: selectedRole.isNotEmpty,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(color: Colors.black54),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9EEF3),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin:
            const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 15,
                  offset: Offset(0, 6),
                )
              ],
            ),

            /// ------------ MAIN COLUMN ------------
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                /// APP LOGO
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(


                  ),
                  child: const Image(image: AssetImage('lib/images/logo.jpeg'),
                    height: 100,
                    width: 200,
                  ),
                  height: 100,
                  width: 200,
                ),

                const SizedBox(height: 10),

                const Text(
                  "The Paatashala",
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Select your role to continue",
                  style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54),
                ),

                const SizedBox(height: 25),

                /// ROLE SELECTION
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: roleCard(
                            "Parent", Icons.person)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: roleCard(
                            "Teacher", Icons.school)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: roleCard(
                            "Admin", Icons.admin_panel_settings)),


                  ],
                ),

                const SizedBox(height: 30),

                /// LOGIN FIELDS
                inputField(
                    emailController,
                    "Email Address",
                    Icons.email),

                const SizedBox(height: 16),

                inputField(
                    passwordController,
                    "Password",
                    Icons.lock,
                    obscure: true),

                const SizedBox(height: 25),

                /// LOGIN BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      selectedRole.isEmpty
                          ? Colors.black
                          : Colors.blue[700],
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                    ),
                    onPressed:
                    selectedRole.isEmpty
                        ? null
                        : () {
                         check();
                    },
                    child: const Text(
                      "Login",
                      style:
                      TextStyle(fontSize: 16,
                      color: Colors.black),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot Password?",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}