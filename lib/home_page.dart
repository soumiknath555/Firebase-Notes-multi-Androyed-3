import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    return Scaffold(
      appBar: AppBar(title: Text("Home Page"), centerTitle: true),

      body: StreamBuilder(
        stream: firestore.collection("users ").snapshots(),
        builder: (_, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text("Error : ${snap.error}"));
          }
          if (snap.hasData) {
            return snap.data!.docs.isNotEmpty
                ? ListView.builder(
                itemCount: snap.data!.docs.length,
                itemBuilder: (_, index) {
                  Map<String, dynamic> mData = snap.data!.docs[index].data();
                  return ListTile(
                    title: Padding(
                      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                      child: Card(
                        child: Column(
                          children: [
                            Text(mData["name"],style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                            Text(mData["email"],style: TextStyle(fontSize: 20,color: Colors.green),),
                            Text(mData["phone"],style: TextStyle(fontSize: 20,color: Colors.red),),
                          ],
                        ),
                      ),
                    ),
                  );
            })
                : Center(child: Text("No Data"));
          }

          return Container();
        },
      ),
    );
  }
}
