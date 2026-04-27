import 'package:cybercrime/viewcomment.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MyViewFriendsPostPage extends StatefulWidget {
  const MyViewFriendsPostPage({super.key, required this.title});
  final String title;

  @override
  State<MyViewFriendsPostPage> createState() => _MyViewFriendsPostPageState();
}

class _MyViewFriendsPostPageState extends State<MyViewFriendsPostPage> {
  List<String> id_ = [];
  List<String> name_ = [];
  List<String> image_ = [];
  List<String> post_ = [];
  List<String> date_ = [];
  List<String> liked_ = [];
  List<String> likes_ = [];
  List<String> textPost_ = [];
  List<String> caption_ = []; // Added caption support

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    viewreply();
  }

  Future<void> viewreply() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String imgBase = sh.getString('img_url').toString();
      String url = '$urls/user_view_friendspost/';

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);

      if (jsondata["status"] == "ok") {
        var arr = jsondata["data"];
        List<String> id = [];
        List<String> name = [];
        List<String> image = [];
        List<String> post = [];
        List<String> date = [];
        List<String> liked = [];
        List<String> likes = [];
        List<String> textPost = [];
        List<String> captions = [];

        for (int i = 0; i < arr.length; i++) {
          id.add(arr[i]['id'].toString());
          name.add(arr[i]['name'] ?? "User");
          image.add(imgBase + (arr[i]['image'] ?? ""));

          String postImg = arr[i]['post'].toString();
          if (postImg != "null" && postImg != "" && postImg.toLowerCase() != "null") {
            post.add(imgBase + postImg);
          } else {
            post.add("Null");
          }

          textPost.add(arr[i]['text_post']?.toString() ?? "");
          captions.add(arr[i]['caption']?.toString() ?? ""); // From your Python model
          date.add(arr[i]['date'] ?? "");
          liked.add(arr[i]['liked'] ?? "no");
          likes.add(arr[i]['likes']?.toString() ?? "0");
        }

        setState(() {
          id_ = id;
          name_ = name;
          image_ = image;
          post_ = post;
          date_ = date;
          liked_ = liked;
          likes_ = likes;
          textPost_ = textPost;
          caption_ = captions;
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching posts: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5), // Social media grey background
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFF125262),
        elevation: 0,
        title: Text(
          "Community Feed",
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF125262)))
          : RefreshIndicator(
        onRefresh: viewreply,
        color: const Color(0xFF125262),
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header: User Profile & Date
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.grey[300],
                      backgroundImage: CachedNetworkImageProvider(image_[index]),
                    ),
                    title: Text(
                      name_[index],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(date_[index], style: const TextStyle(fontSize: 12)),
                    trailing: const Icon(Icons.more_horiz),
                  ),

                  // Post Caption
                  if (caption_[index].isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      child: Text(
                        caption_[index],
                        style: const TextStyle(fontSize: 15, color: Colors.black87),
                      ),
                    ),

                  // Image Post OR Text Post
                  if (post_[index] != "Null")
                    CachedNetworkImage(
                      imageUrl: post_[index],
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 250,
                        color: Colors.grey[200],
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 100,
                        color: Colors.grey[100],
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [Icon(Icons.broken_image), Text("Image unavailable")],
                        ),
                      ),
                    )
                  else if (textPost_[index].isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.indigo.shade50, Colors.white],
                          begin: Alignment.topLeft,
                        ),
                      ),
                      child: Text(
                        textPost_[index],
                        style: GoogleFonts.poppins(fontSize: 17, color: Colors.indigo[900]),
                      ),
                    ),

                  // Interaction Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Row(
                      children: [
                        TextButton.icon(
                          onPressed: () async {
                            SharedPreferences sh = await SharedPreferences.getInstance();
                            String url = sh.getString('url').toString();
                            String lid = sh.getString('lid').toString();
                            final urls = Uri.parse('$url/likes/');
                            try {
                              final response = await http.post(urls, body: {'lid': lid, 'pid': id_[index]});
                              if (response.statusCode == 200) {
                                viewreply(); // Refresh UI to update like count/status
                              }
                            } catch (e) { debugPrint(e.toString()); }
                          },
                          icon: Icon(
                            liked_[index] == 'yes' ? Icons.thumb_up_rounded : Icons.thumb_up_off_alt_outlined,
                            color: liked_[index] == 'yes' ? Colors.blue : Colors.grey[700],
                          ),
                          label: Text(
                            likes_[index],
                            style: TextStyle(color: Colors.grey[800]),
                          ),
                        ),
                        const SizedBox(width: 15),
                        TextButton.icon(
                          onPressed: () async {
                            SharedPreferences sh = await SharedPreferences.getInstance();
                            sh.setString("pid", id_[index]);
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const MyViewCommetPage(title: 'Comments'))
                            );
                          },
                          icon: Icon(Icons.mode_comment_outlined, color: Colors.grey[700]),
                          label: Text("Comment", style: TextStyle(color: Colors.grey[800])),
                        ),
                      ],
                    ),
                  ),
                  const Divider(thickness: 0.5, height: 1),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}