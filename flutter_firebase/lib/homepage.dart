
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
   Widget build(BuildContext context) {
    TextEditingController firstNameController = TextEditingController();
    TextEditingController lastNameController = TextEditingController();

    void insert_func() {
      String firstName = firstNameController.text.trim();
      String lastName = lastNameController.text.trim();

      firstNameController.clear();
      lastNameController.clear();

      if (firstName != "" && lastName != "") {
        Map<String, dynamic> newUserData = {
          "firstName": firstName,
          "lastName": lastName,
        };

        //to add record or document into users collection
        FirebaseFirestore.instance.collection("users").add(newUserData);

        ScaffoldMessenger.of(context).showSnackBar(
                 const SnackBar(content: Text("Data saved"))
                 );
        print("New user inserted/saved");
      } 
      else {
            print("please fill all the details");
      }
    }

    return Scaffold(
      backgroundColor: Colors.deepPurple,

      appBar: AppBar(automaticallyImplyLeading: false, title: Text("Home")),

      body: Column(
        children: [
          SizedBox(height: 20),
          TextField(
            controller: firstNameController,
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              hintText: "firstName",
            ),
          ),

          SizedBox(height: 20),

          TextField(
            controller: lastNameController,
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              hintText: "lastName",
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            child: Text("insert / save"),
            onPressed: () {
              insert_func();
            },
          ),
          /*
          SizedBox(height: 20),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection("users").snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.active) {
                if (snapshot.hasData && snapshot.data != null) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        Map<String, dynamic> usermap =
                            snapshot.data!.docs[index].data()
                                as Map<String, dynamic>;

                        return Container(
                          margin:EdgeInsets.all(10),
                            padding:EdgeInsets.all(10),
                            color: const Color.fromARGB(255, 111, 148, 234),
                            child:
                        ListTile(
                          title: Text(usermap["firstName"]),
                          subtitle: Text(usermap["lastName"]),
                        ),);
                      },
                    ),
                  );
                } else {
                  return Text("no data");
                }
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
          ),
          */
        ],
      ),
    );
  }
}