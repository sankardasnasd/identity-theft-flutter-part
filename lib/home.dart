// import 'package:cybercrime/chatbot.dart';
// import 'package:cybercrime/sendcommentreply.dart';
// import 'package:cybercrime/sss.dart';
// import 'package:cybercrime/uerviewownpost.dart';
// import 'package:cybercrime/user_review.dart';
// import 'package:cybercrime/view_complaintp.dart';
// import 'package:cybercrime/view_friends_post.dart';
// import 'package:cybercrime/view_prof_new.dart';
// import 'package:cybercrime/viewapprovedrequest.dart';
// import 'package:cybercrime/viewcomment.dart';
// import 'package:cybercrime/viewfriendlist.dart';
// import 'package:cybercrime/viewfriendrequestandaccept.dart';
// import 'package:cybercrime/viewnotification.dart';
// import 'package:cybercrime/viewotheruserandsendrequest.dart';
// import 'package:cybercrime/viewpost.dart';
// import 'package:cybercrime/viewprofile.dart';
// import 'package:cybercrime/viewprofilenew.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:cached_network_image/cached_network_image.dart';
//
// import 'Loginmain.dart';
// import 'addpost.dart';
// import 'changepassword.dart';
// import 'chatfromfriends.dart';
// import 'login.dart';
// import 'sendcomplaint.dart';
// import 'viewreply.dart';
//
// class HomeNewPage extends StatefulWidget {
//   const HomeNewPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<HomeNewPage> createState() => _HomeNewPageState();
// }
//
// class _HomeNewPageState extends State<HomeNewPage> {
//   List<String> id_ = [];
//   List<String> name_ = [];
//   List<String> image_ = [];
//   List<String> post_ = [];
//   List<String> date_ = [];
//   List<String> liked_ = [];
//   List<String> likes_ = [];
//   List<String> textPost_ = [];
//
//   String pname_ = "";
//   String pphoto_ = "";
//   String email_ = "";
//
//   @override
//   void initState() {
//     super.initState();
//     viewreply();
//     _fetchProfileData();
//   }
//
//   Future<void> viewreply() async {
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String imgBase = sh.getString('img_url').toString();
//       String url = '$urls/user_viewotherspost/';
//
//       var response = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(response.body);
//       var arr = jsondata["data"];
//       print("#####################################################################################");
//       print(arr);
//       print(arr);
//       print(arr);
//       print(arr);
//       print(arr);
//       print(arr);
//       print("#####################################################################################");
//
//       List<String> id = [];
//       List<String> name = [];
//       List<String> image = [];
//       List<String> post = [];
//       List<String> date = [];
//       List<String> liked = [];
//       List<String> likes = [];
//       List<String> textPost = [];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         name.add(arr[i]['name'] ?? "User");
//         image.add(imgBase + (arr[i]['image'] ?? ""));
//
//         // Match with your Python: i.post and i.text_post
//         String postImg = arr[i]['post'].toString();
//         if (postImg != "null" && postImg != "" && postImg != "Null") {
//           post.add(imgBase + postImg);
//         } else {
//           post.add("Null");
//         }
//
//         textPost.add(arr[i]['text_post']?.toString() ?? "");
//         date.add(arr[i]['date'] ?? "");
//         liked.add(arr[i]['liked'] ?? "no");
//         likes.add(arr[i]['likes']?.toString() ?? "0");
//       }
//
//       setState(() {
//         id_ = id;
//         name_ = name;
//         image_ = image;
//         post_ = post;
//         date_ = date;
//         liked_ = liked;
//         likes_ = likes;
//         textPost_ = textPost;
//       });
//     } catch (e) {
//       print("Error: $e");
//     }
//   }
//
//   void _fetchProfileData() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     try {
//       final response = await http.post(Uri.parse('$url/user_viewprofile/'), body: {'lid': lid});
//       if (response.statusCode == 200) {
//         var data = jsonDecode(response.body);
//         if (data['status'] == 'ok') {
//           setState(() {
//             pname_ = data['name'];
//             email_ = data['email'];
//             pphoto_ = sh.getString("img_url").toString() + data['image'];
//           });
//         }
//       }
//     } catch (e) { print(e); }
//   }
//
//   void _showLogoutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Logout'),
//         content: const Text('Are you sure you want to log out?'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text('No')),
//           TextButton(
//             onPressed: () => Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(builder: (context) => login_new_full()),
//                     (route) => false
//             ),
//             child: const Text('Yes'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF125262),
//         title: const Text("Identity Theft", style: TextStyle(color: Colors.white)),
//         iconTheme: const IconThemeData(color: Colors.white),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () => _showLogoutDialog(context),
//           ),
//         ],
//       ),
//       body: RefreshIndicator(
//         onRefresh: viewreply,
//         child: ListView.builder(
//           physics: const BouncingScrollPhysics(),
//           itemCount: id_.length,
//           itemBuilder: (context, index) {
//             return Card(
//               color: Colors.white,
//               elevation: 5,
//               margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ListTile(
//                     leading: CircleAvatar(
//                       backgroundImage: CachedNetworkImageProvider(image_[index]),
//                     ),
//                     title: Text(name_[index], style: const TextStyle(fontWeight: FontWeight.bold)),
//                     subtitle: Text(date_[index]),
//                   ),
//
//                   // CONTENT SWITCHING LOGIC
//                   if (post_[index] != "Null")
//                     CachedNetworkImage(
//                       imageUrl: post_[index],
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                       placeholder: (context, url) => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
//                       errorWidget: (context, url, error) => const Icon(Icons.broken_image, size: 50),
//                     )
//                   else
//                     Padding(
//                       padding: const EdgeInsets.all(15),
//                       child: Text(
//                         textPost_[index],
//                         style: const TextStyle(fontSize: 16, color: Colors.black87),
//                       ),
//                     ),
//
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8),
//                     child: Row(
//                       children: [
//                         IconButton(
//                           icon: Icon(
//                             liked_[index] == 'yes' ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
//                             color: liked_[index] == 'yes' ? Colors.blue : Colors.grey,
//                           ),
//                           onPressed: () async {
//                             // Liked Logic Here
//                             SharedPreferences sh = await SharedPreferences.getInstance();
//                             String url = sh.getString('url').toString();
//                             String lid = sh.getString('lid').toString();
//                             final urls = Uri.parse('$url/likes/');
//                             try {
//                               final response = await http.post(urls, body: {'lid': lid, 'pid': id_[index]});
//                               if (response.statusCode == 200 && jsonDecode(response.body)['status'] == 'ok') {
//                                 viewreply();
//                               }
//                             } catch (e) { print(e); }
//                             viewreply(); // Refresh after like
//                           },
//                         ),
//                         Text(likes_[index]),
//                         IconButton(
//                           icon: const Icon(Icons.comment_outlined),
//                           onPressed: () async{
//                             SharedPreferences sh = await SharedPreferences.getInstance();
//                             sh.setString("pid", id_[index]);
//                             Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewCommetPage(title: 'comments')));
//                             // Navigate to comments
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             DrawerHeader(
//               decoration: const BoxDecoration(color: Color.fromARGB(255, 18, 82, 98)),
//               child: Column(children: [
//                 CircleAvatar(radius: 29, backgroundImage: CachedNetworkImageProvider(pphoto_)),
//                 Text(pname_, style: const TextStyle(color: Colors.white)),
//                 Text(email_, style: const TextStyle(color: Colors.white)),
//               ]),
//             ),
//             // [All ListTiles remain exactly as in your original code...]
//             ListTile(
//               leading: const Icon(Icons.home),
//               title: const Text('Home'),
//               onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeNewPage(title: "Toxic Comment"))); },
//             ),
//             // ListTile(
//             //   leading: const Icon(Icons.contact_page_outlined),
//             //   title: const Text('Profile'),
//             //   onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const userProfile_new1(title: ''))); },
//             // ),
//             ListTile(
//               leading: const Icon(Icons.password),
//               title: const Text('Change Password'),
//               onTap: () {
//                 print("*************************************************");
//                 Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const Mychangepasswordpage(title: ""))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.post_add),
//               title: const Text('My Friends Post'),
//               onTap: () {
//                 print("*************************************************");
//                 Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewFriendsPostPage(title: 'My Friends Post',))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.people_alt_outlined),
//               title: const Text('Search user'),
//               onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const Myotheruserandsendrequestpage(title: " "))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.add_alert),
//               title: const Text('Notification'),
//               onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const Viewnotification(title: "Notification"))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.request_page),
//               title: const Text('Friend Request'),
//               onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewfriendrequestandAcceptPage(title: ""))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.list_alt_outlined),
//               title: const Text('View friend list'),
//               onTap: () { Navigator.pop(context); Navigator.push(context, MaterialPageRoute(builder: (context) => const MyFriendlistpage(title: ""))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.comment),
//               title: const Text('Complaint'),
//               onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const view_complaint(title: ''))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.star),
//               title: const Text('Review And Rating'),
//               onTap: () { Navigator.push(context, MaterialPageRoute(builder: (context) => const MyReviewPageIns(title: 'Review'))); },
//             ),
//             ListTile(
//               leading: const Icon(Icons.logout),
//               title: const Text('Logout'),
//               onTap: () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login_new_full())); },
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 0,
//         onTap: (index) {
//           if (index == 1) Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewOwnPostPage()));
//           if (index == 2) Navigator.push(context, MaterialPageRoute(builder: (context) => userProfile_new1(title: "")));
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'My Posts'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }








import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// Keep all your existing imports unchanged
import 'package:cybercrime/chatbot.dart';
import 'package:cybercrime/sendcommentreply.dart';
import 'package:cybercrime/sss.dart';
import 'package:cybercrime/uerviewownpost.dart';
import 'package:cybercrime/user_review.dart';
import 'package:cybercrime/view_complaintp.dart';
import 'package:cybercrime/view_friends_post.dart';
import 'package:cybercrime/view_prof_new.dart';
import 'package:cybercrime/viewapprovedrequest.dart';
import 'package:cybercrime/viewcomment.dart';
import 'package:cybercrime/viewfriendlist.dart';
import 'package:cybercrime/viewfriendrequestandaccept.dart';
import 'package:cybercrime/viewnotification.dart';
import 'package:cybercrime/viewotheruserandsendrequest.dart';
import 'package:cybercrime/viewpost.dart';
import 'package:cybercrime/viewprofile.dart';
import 'package:cybercrime/viewprofilenew.dart';

import 'Loginmain.dart';
import 'addpost.dart';
import 'changepassword.dart';
import 'chatfromfriends.dart';
import 'login.dart';
import 'sendcomplaint.dart';
import 'viewreply.dart';

class HomeNewPage extends StatefulWidget {
  const HomeNewPage({super.key, required this.title});
  final String title;

  @override
  State<HomeNewPage> createState() => _HomeNewPageState();
}

class _HomeNewPageState extends State<HomeNewPage> {
  List<String> id_ = [];
  List<String> name_ = [];
  List<String> image_ = [];
  List<String> post_ = [];
  List<String> date_ = [];
  List<String> liked_ = [];
  List<String> likes_ = [];
  List<String> textPost_ = [];

  String pname_ = "";
  String pphoto_ = "";
  String email_ = "";

  @override
  void initState() {
    super.initState();
    viewreply();
    _fetchProfileData();
  }

  // ====================== EXISTING BACKEND FUNCTIONS (UNCHANGED) ======================
  Future<void> viewreply() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String imgBase = sh.getString('img_url').toString();
      String url = '$urls/user_viewotherspost/';

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);
      var arr = jsondata["data"];

      List<String> id = [], name = [], image = [], post = [], date = [], liked = [], likes = [], textPost = [];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name'] ?? "User");
        image.add(imgBase + (arr[i]['image'] ?? ""));

        String postImg = arr[i]['post'].toString();
        post.add((postImg != "null" && postImg != "" && postImg != "Null")
            ? imgBase + postImg
            : "Null");

        textPost.add(arr[i]['text_post']?.toString() ?? "");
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
      });
    } catch (e) {
      print("Error: $e");
    }
  }

  void _fetchProfileData() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String url = sh.getString('url').toString();
    String lid = sh.getString('lid').toString();
    try {
      final response = await http.post(Uri.parse('$url/user_viewprofile/'), body: {'lid': lid});
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        if (data['status'] == 'ok') {
          setState(() {
            pname_ = data['name'];
            email_ = data['email'];
            pphoto_ = sh.getString("img_url").toString() + (data['image'] ?? '');
          });
        }
      }
    } catch (e) {
      print(e);
    }
  }

  // ====================== WHITE + PINK INSTAGRAM THEME ======================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), // Soft white background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 1,
        title: const Text(
          "Identity Theft",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white, // Pink
            letterSpacing: -0.5,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined, size: 28),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const MyAddpostPage(title: '',)));
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),

      body: RefreshIndicator(
        color:  Colors.black,
        onRefresh: viewreply,
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          itemCount: id_.length,
          itemBuilder: (context, index) {
            final bool hasImage = post_[index] != "Null";

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post Header
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundImage: CachedNetworkImageProvider(image_[index]),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            name_[index],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.more_horiz, color: Colors.grey),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),

                  // Post Content
                  if (hasImage)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                      child: GestureDetector(
                        onDoubleTap: () async {
                          // Double tap to like
                          SharedPreferences sh = await SharedPreferences.getInstance();
                          String url = sh.getString('url').toString();
                          String lid = sh.getString('lid').toString();
                          final response = await http.post(
                            Uri.parse('$url/likes/'),
                            body: {'lid': lid, 'pid': id_[index]},
                          );
                          if (response.statusCode == 200) viewreply();
                        },
                        child: CachedNetworkImage(
                          imageUrl: post_[index],
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const SizedBox(
                            height: 380,
                            child: Center(child: CircularProgressIndicator(color: Colors.black)),
                          ),
                          errorWidget: (context, url, error) => Container(
                            height: 380,
                            color: Colors.grey[200],
                            child: const Icon(Icons.broken_image, size: 60, color: Colors.grey),
                          ),
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        textPost_[index],
                        style: const TextStyle(fontSize: 17, height: 1.5, color: Colors.black87),
                      ),
                    ),

                  // Action Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            liked_[index] == 'yes' ? Icons.favorite : Icons.favorite_border,
                            color: liked_[index] == 'yes' ?  Colors.red: Colors.black87,
                            size: 32,
                          ),
                          onPressed: () async {
                            SharedPreferences sh = await SharedPreferences.getInstance();
                            String url = sh.getString('url').toString();
                            String lid = sh.getString('lid').toString();
                            final response = await http.post(
                              Uri.parse('$url/likes/'),
                              body: {'lid': lid, 'pid': id_[index]},
                            );
                            if (response.statusCode == 200) {
                              viewreply();
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.chat_bubble_outline, size: 30, color: Colors.black87),
                          onPressed: () async{
                            SharedPreferences sh = await SharedPreferences.getInstance();
                            sh.setString("pid", id_[index]);
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const MyViewCommetPage(title: 'comments')),
                            );
                          },
                        ),
                        const Spacer(),
                        Text(
                          "${likes_[index]} likes",
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Caption
                  if (hasImage && textPost_[index].isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(fontSize: 15.5, color: Colors.black87),
                          children: [
                            TextSpan(
                              text: "${name_[index]} ",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            // TextSpan(text: textPost_[index]),
                          ],
                        ),
                      ),
                    ),

                  // Date
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 14),
                    child: Text(
                      date_[index],
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),

      // ====================== DRAWER (Pink Accent) ======================
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.black),
              currentAccountPicture: CircleAvatar(
                radius: 45,
                backgroundImage: CachedNetworkImageProvider(pphoto_),
              ),
              accountName: Text(
                pname_,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              accountEmail: Text(email_, style: const TextStyle(color: Colors.white70)),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.white),
              title: const Text('Home',style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.password, color: Colors.white),
              title: const Text('Change Password',style: TextStyle(color: Colors.white),),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Mychangepasswordpage(title: "")));
              },
            ),
            ListTile(
              leading: const Icon(Icons.people, color: Colors.white),
              title: const Text('My Friends Post',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewFriendsPostPage(title: 'My Friends Post')));
              },
            ),
            ListTile(
              leading: const Icon(Icons.search, color: Colors.white),
              title: const Text('Search User',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Myotheruserandsendrequestpage(title: " ")));
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white),
              title: const Text('Notification',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Viewnotification(title: "Notification")));
              },
            ),
            ListTile(
              leading: const Icon(Icons.request_page, color: Colors.white),
              title: const Text('Friend Request',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewfriendrequestandAcceptPage(title: "")));
              },
            ),
            ListTile(
              leading: const Icon(Icons.list_alt, color: Colors.white),
              title: const Text('View Friend List',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const MyFriendlistpage(title: "")));
              },
            ),
            ListTile(
              leading: const Icon(Icons.report_problem, color: Colors.white),
              title: const Text('Complaint',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const view_complaint(title: '')));
              },
            ),
            ListTile(
              leading: const Icon(Icons.star, color: Colors.white),
              title: const Text('Review And Rating',style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const MyReviewPageIns(title: 'Review')));
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout',style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => login_new_full())),
            ),
          ],
        ),
      ),

      // ====================== BOTTOM NAVIGATION (Pink Theme) ======================
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFE91E63),
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 8,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const MyViewOwnPostPage()));
          }
          if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => userProfile_new1(title: "")));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 30), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box, size: 30), label: 'My Posts'),
          BottomNavigationBarItem(icon: Icon(Icons.person, size: 30), label: 'Profile'),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('No')),
          TextButton(
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => login_new_full()),
                  (route) => false,
            ),
            child: const Text('Yes', style: TextStyle(color: Color(0xFFE91E63))),
          ),
        ],
      ),
    );
  }
}