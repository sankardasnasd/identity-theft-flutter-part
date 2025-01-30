// import 'package:clinicpharma/homenew.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:fluttertoast/fluttertoast.dart';

// import 'package:http/http.dart' as http;
import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

import 'sendcomplaint.dart';
void main() {
  runApp(const MyApprovedrequestPageless());
}

class MyApprovedrequestPageless extends StatelessWidget {
  const MyApprovedrequestPageless({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Reply',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const MyApprovedrequestPage(title: 'View Reply'),
    );
  }
}

class MyApprovedrequestPage extends StatefulWidget {
  const MyApprovedrequestPage({super.key, required this.title});

  final String title;

  @override
  State<MyApprovedrequestPage> createState() => MyApprovedRequestPage();
}

class MyApprovedRequestPage extends State<MyApprovedrequestPage> {

  MyApprovedRequestPage(){
    MyApproved();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> Status_ = <String>[];
  List<String> name_ = <String>[];



  Future<void> MyApproved() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> Status = <String>[];
    List<String> name = <String>[];




    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/user_viewapprovedrequest/';

      var data = await http.post(Uri.parse(url), body: {

        'lid':lid


      });
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      print(arr.length);

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']);
        Status.add(arr[i]['Status']);
        name.add(arr[i]['name']);

      }

      setState(() {
        id_ = id;
        date_=date;
        Status_=Status;
        name_=name;

      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
      //there is error during converting file image to base64 encoding.
    }
  }




  @override
  Widget build(BuildContext context) {



    return WillPopScope(
      onWillPop: () async{ return true; },
      child: Scaffold(
        // appBar: AppBar(
        //   leading: BackButton( onPressed:() {
        //
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => HomeNew()),);
        //
        //   },),
        //   backgroundColor: Theme.of(context).colorScheme.primary,
        //   title: Text(widget.title),
        // ),
        body: ListView.builder(
          physics: BouncingScrollPhysics(),
          // padding: EdgeInsets.all(5.0),
          // shrinkWrap: true,
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              onLongPress: () {
                print("long press" + index.toString());
              },
              title: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Card(
                        child:
                        Row(
                            children: [
                              Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(name_[index]),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(date_[index]),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(5),
                                    child: Text(Status_[index]),

                                  ),

                                ],
                              ),

                            ]
                                
                        ),

                        elevation: 8,
                        margin: EdgeInsets.all(10),
                      ),
                    ],
                  )),
            );
          },
        ),
        // floatingActionButton: FloatingActionButton(onPressed: () {
        //
        //   Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => MySendComplaint()));
        //
        // },
        //   child: Icon(Icons.plus_one),
        // ),


      ),
    );
  }
}
