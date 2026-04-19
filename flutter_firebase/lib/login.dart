import 'package:flutter_firebase/homepage.dart';
import 'package:flutter_firebase/signup.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passWordController = TextEditingController();

  void login_func() async {

    String email = emailController.text.trim();
    String password = passWordController.text.trim();

    if (email == "" || password == "") {
      print("please fill all the details");
    } 
    else {
      try {

        UserCredential userCredential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
                email: email,
                password: password);

        if (userCredential.user != null) {

          Navigator.popUntil(context, (route) => route.isFirst);

          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => const Homepage()));
        }

      } on FirebaseAuthException catch (ex) {
        print(ex.code.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login Page"),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              TextField(
                controller: emailController,
                decoration: const InputDecoration(
                  hintText: "Email",
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: passWordController,
                decoration: const InputDecoration(
                  hintText: "Password",
                ),
                obscureText: true,
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  login_func();
                },
                child: const Text("Login"),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Signup()));
                    },
                    child: const Text(
                      "Signup",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}