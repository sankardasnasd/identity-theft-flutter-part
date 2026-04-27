import 'dart:convert';
import 'package:cybercrime/textpost.dart';
import 'package:cybercrime/viewcomment.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart'; // Added for caching

import 'addpost.dart';

class MyViewOwnPostPage extends StatefulWidget {
  const MyViewOwnPostPage({Key? key}) : super(key: key);

  @override
  State<MyViewOwnPostPage> createState() => _MyViewOwnPostPageState();
}

class _MyViewOwnPostPageState extends State<MyViewOwnPostPage> {
  List<String> id_ = [];
  List<String> date_ = [];
  List<String> photo_ = [];
  List<String> desc_ = [];
  List<String> name_ = [];
  List<String> post_ = []; // This stores the image URL
  List<String> textPost_ = []; // Added to store text_post content

  @override
  void initState() {
    super.initState();
    fetchOwnPosts();
  }

  Future<void> fetchOwnPosts() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? "";
      String lid = sh.getString('lid') ?? "";
      String imgBaseUrl = sh.getString("img_url") ?? "";

      String url = '$urls/user_viewownpost/';
      var response = await http.post(Uri.parse(url), body: {'lid': lid});

      if (response.statusCode == 200) {
        var jsondata = json.decode(response.body);
        var arr = jsondata["data"];

        List<String> id = [];
        List<String> date = [];
        List<String> photo = [];
        List<String> desc = [];
        List<String> post = [];
        List<String> name = [];
        List<String> textContent = [];

        for (int i = 0; i < arr.length; i++) {
          id.add(arr[i]['id'].toString());
          date.add(arr[i]['date'] ?? "");
          desc.add(arr[i]['caption'] ?? "");
          name.add(arr[i]['name'] ?? "");
          textContent.add(arr[i]['text_post'] ?? "Null");

          // Logic for Image URL
          String imagePath = arr[i]['post'] ?? "Null";
          if (imagePath != "Null" && imagePath.isNotEmpty) {
            post.add(imgBaseUrl + imagePath);
          } else {
            post.add("Null");
          }

          photo.add(imgBaseUrl + (arr[i]['image'] ?? ""));
        }

        setState(() {
          id_ = id;
          date_ = date;
          desc_ = desc;
          photo_ = photo;
          post_ = post;
          name_ = name;
          textPost_ = textContent;
        });
      }
    } catch (e) {
      print("Error fetching posts: $e");
      Fluttertoast.showToast(msg: "Error loading posts");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text("My Posts", style: TextStyle(color: Colors.white)),
      ),
      body: id_.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
        onRefresh: fetchOwnPosts, // Pulldown to refresh
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          itemCount: id_.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 5,
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    // --- CONTENT LOGIC WITH CACHING ---
                    if (post_[index] != "Null")
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: CachedNetworkImage(
                          imageUrl: post_[index],
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            height: 200,
                            color: Colors.grey[100],
                            child: const Center(child: CircularProgressIndicator()),
                          ),
                          errorWidget: (context, url, error) => Container(
                            height: 200,
                            color: Colors.grey[200],
                            child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                          ),
                        ),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.all(15),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          textPost_[index],
                          style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                        ),
                      ),
                    // ---------------------

                    const SizedBox(height: 10),
                    Text(desc_[index], style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(date_[index], style: const TextStyle(color: Colors.grey)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextButton.icon(
                          onPressed: () async {
                            SharedPreferences sh =
                            await SharedPreferences.getInstance();
                            sh.setString("pid", id_[index]);
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MyViewCommetPage(title: 'comments'),
                                ));
                          },
                          icon: const Icon(Icons.comment),
                          label: const Text("Comments"),
                        ),
                        TextButton.icon(
                          onPressed: () => removePost(id_[index]),
                          icon: const Icon(Icons.delete, color: Colors.red),
                          label: const Text("Remove", style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showPostOptions(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void showPostOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.text_fields),
              title: const Text('Post Text'),
              onTap: () {
                Navigator.pop(context); // Close sheet before navigating
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyAddTextPostPage(title: 'Post Text'),
                    ));
              },
            ),
            ListTile(
              leading: const Icon(Icons.image),
              title: const Text('Post Image'),
              onTap: () {
                Navigator.pop(context); // Close sheet before navigating
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyAddpostPage(title: 'Post Image'),
                    ));
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> removePost(String pid) async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();

    try {
      final response = await http.post(
          Uri.parse('$url/postremove/'),
          body: {'lid': lid, 'uid': pid}
      );
      if (jsonDecode(response.body)['status'] == 'ok') {
        Fluttertoast.showToast(msg: 'Removed');
        fetchOwnPosts();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }
}