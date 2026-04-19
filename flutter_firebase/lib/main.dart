import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_firebase/login.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_firebase/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());

  // Map<String,dynamic> newUserData = {
  //   "firstName" : "Tom",
  //   "lastName" : "D'Cruz"
  // };

  // await FirebaseFirestore.instance.collection("users").add(newUserData);
  // print("new user Inserted/save");


  await FirebaseFirestore.instance.collection("users").doc("cXyIp6e8UH1lTK5pJzic").delete();
  print("document deleted");

  QuerySnapshot snapshot = await FirebaseFirestore.instance.collection("users").get();
      for(var doc in snapshot.docs){
        print(doc.data().toString());
      }

}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,

      home: Login(),


     


    );
  }
}
