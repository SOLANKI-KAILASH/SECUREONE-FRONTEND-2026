import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:secureone/IpPage.dart';
import 'package:secureone/news.dart';
import 'package:secureone/profile.dart';
import "package:shared_preferences/shared_preferences.dart";
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:secureone/quiz.dart';
import 'package:secureone/passwordbreach.dart';
import 'package:secureone/deviceinfo.dart';
import 'package:secureone/passwordstrength.dart';
import 'package:secureone/domaininfo.dart';
import 'package:secureone/ssl.dart';
import 'package:secureone/permission.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0; // track selected tab
  String name='';

  void initState() {
    super.initState();
    loadData();
    fetchPosts();
    loadedData();
  }
  Future<void> loadData() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      name=prefs.getString("name")??"";
    });
  }

  final TextEditingController _controller = TextEditingController();
  List<String> posts = [];
  bool isLoading = false;

  // ================= FETCH POSTS =================
  Future<void> fetchPosts() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(
        Uri.parse("http://127.0.0.1:8000/secureone/reports/"),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        setState(() {
          posts = data.map((e) => e['content'].toString()).toList();
          isLoading = false;
        });
      } else {
        isLoading = false;
      }
    } catch (e) {
      isLoading = false;
    }
  }

  // ================= POST CONTENT =================
  Future<void> postContent() async {
    if (_controller.text.trim().isEmpty) return;

    final response = await http.post(
      Uri.parse("http://127.0.0.1:8000/secureone/report/"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"content": _controller.text.trim()}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      _controller.clear();
      fetchPosts();
    }
  }

  bool isLoading2 = true;
  List<Map<String, dynamic>> hindiArticlesList = [];
  List<Map<String, dynamic>> englishArticlesList = [];

  Future<void> fetchHindiNews() async {
    final url = await http.get(
      Uri.parse(
        'https://gnews.io/api/v4/search?q=cyber%20security&lang=hi&token=15c6624717efc0b500612f9c563069ab',
      ),
    );
    var data = json.decode(url.body);

    hindiArticlesList.clear();
    for (int i = 0; i < data["articles"].length; i++) {
      hindiArticlesList.add({
        "title": data["articles"][i]["title"],
        "description": data["articles"][i]["description"],
        "image": data["articles"][i]["image"],
        "url": data["articles"][i]["url"],
      });
    }
  }

  Future<void> fetchEnglishNews() async {
    final url = await http.get(Uri.parse(
        "https://gnews.io/api/v4/search?q=cyber%20security&lang=en&token=15c6624717efc0b500612f9c563069ab"));
    var data = json.decode(url.body);

    englishArticlesList.clear();
    for (int i = 0; i < data["articles"].length; i++) {
      englishArticlesList.add({
        "title": data["articles"][i]["title"],
        "description": data["articles"][i]["description"],
        "image": data["articles"][i]["image"],
        "url": data["articles"][i]["url"],
      });
    }
  }

  Future<void> loadedData() async {
    await fetchHindiNews();
    await fetchEnglishNews();
    setState(() {
      isLoading2 = false;
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome, ${name}",style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 20, color: Colors.red)),
              Text("Security That Doesn’t Just Protect — It Educates.",style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 18,color: Colors.green )),
              SizedBox(height: 20),
              Text("Features ",style:TextStyle(fontSize: 20,fontFamily: 'Corpta'),),
              GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  padding: const EdgeInsets.all(16),
                  children: [
                    InkWell(
                      child: Card(
                        clipBehavior: Clip.antiAlias, // ensures rounded corners are respected
                        child: Ink.image(
                          image: AssetImage('assets/quiz.png'),
                          fit: BoxFit.cover, // fill entire card
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>CyberSecurityQuizPage())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 2 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/breach.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>PasswordCheckScreen())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 3 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/deviceinfo.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>DeviceInfoScreen())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 4 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/ipaddress.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>IpPage())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 5 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/domain.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>DomainInfoScreen())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 6 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/strength.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>PasswordStrengthPage())); },
                          ),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: () { print("Item 7 clicked"); },
                      child: Card(
                        clipBehavior: Clip.antiAlias,
                        child: Ink.image(
                          image: AssetImage('assets/ssltls.png'),
                          fit: BoxFit.cover,
                          child: InkWell(
                            onTap: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>SSLCheckScreen())); },
                          ),
                        ),
                      ),
                    ),


                    InkWell(
                      onTap: () {
                        print("Item 8 clicked");
                      },
                      child: Card(
                        clipBehavior: Clip.antiAlias, // ensures image is clipped to card shape
                        child: Ink.image(
                          image: AssetImage('assets/permissions.png'), // your asset
                          fit: BoxFit.cover, // fill the card
                          child: InkWell(
                            onTap: () {
                              Navigator.push(context,MaterialPageRoute(builder: (context)=>PermissionScannerPage()));
                            },
                          ),
                        ),
                      ),
                    ),

                  ]
              ),

              Text(
                "Report Here:",
                style: TextStyle(
                  fontFamily: "Corpta",
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _controller,
                maxLines: 3,
                style: const TextStyle(
                  fontFamily: "BitcountSingle",
                  fontSize: 16,
                ),
                decoration: const InputDecoration(
                  hintText: "Share a tip or report...",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 8),

              ElevatedButton(
                onPressed: postContent,
                child: const Text(
                  "Post",
                  style: TextStyle(
                    color: Colors.green,
                    fontFamily: "BitcountSingle",
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Text(
                "Community Posts:",
                style: TextStyle(
                  fontFamily: "Corpta",
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 8,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    child: isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : posts.isEmpty
                        ? const Text(
                      "No posts yet. Be the first to post!",
                      style: TextStyle(
                        fontFamily: 'BitcountSingle',
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    )
                        : ListView.builder(
                      shrinkWrap: true, // 🔥 FIX
                      physics: const NeverScrollableScrollPhysics(), // 🔥 FIX
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.person,
                                        size: 30, color: Colors.red),
                                    SizedBox(width: 8),
                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Responsible Citizen",
                                          style: TextStyle(
                                            fontFamily: 'BitcountSingle',
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        Text(
                                          "✔ Community Verified",
                                          style: TextStyle(
                                            fontFamily: 'BitcountSingle',
                                            fontSize: 12,
                                            color: Colors.green,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  posts[index],
                                  style: const TextStyle(
                                    fontFamily: 'BitcountSingle',
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(margin: EdgeInsets.zero,child:isLoading2
                      ? const Center(child: CircularProgressIndicator())
                      : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// 🔴 HINDI NEWS
                      Text(
                        "News in Hindi",
                        style: TextStyle(fontFamily: "Corpta", fontSize: 20),
                      ),
                      SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 450,
                        child: ListView.builder(
                          itemCount: hindiArticlesList.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    hindiArticlesList[index]["image"],
                                    height: 180,
                                    width: 320,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    hindiArticlesList[index]["title"],
                                    style: const TextStyle(
                                        fontFamily: "BitcountSingle", fontSize: 15),
                                  ),
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                                  child: Text(
                                    hindiArticlesList[index]["description"],
                                    style: const TextStyle(
                                        fontFamily: "BitcountSingle", fontSize: 14),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    final Uri url = Uri.parse(
                                        hindiArticlesList[index]["url"]);
                                    await launchUrl(url,
                                        mode:
                                        LaunchMode.externalApplication);
                                  },
                                  child: const Text("Read full article",style: const TextStyle(
                                      fontFamily: "BitcountSingle", fontSize: 16,color: Colors.green),),
                                ),
                                const Divider(height: 20),
                              ],
                            );
                          },
                        ),
                      ),

                      SizedBox(height: 20,),
                      /// 🔵 ENGLISH NEWS
                      Text(
                        "News in English",
                        style: TextStyle(fontFamily: "Corpta", fontSize: 20),
                      ),
                      SizedBox(height: 10,),

                      Container(
                        padding: const EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        height: 450,
                        child: ListView.builder(
                          itemCount: englishArticlesList.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    englishArticlesList[index]["image"],
                                    height: 180,
                                    width: 320,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    englishArticlesList[index]["title"],
                                    style: const TextStyle(
                                        fontFamily: "BitcountSingle", fontSize: 15),
                                  ),
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                                  child: Text(
                                    englishArticlesList[index]["description"],
                                    style: const TextStyle(
                                        fontFamily: "BitcountSingle", fontSize: 14),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    final Uri url = Uri.parse(
                                        englishArticlesList[index]["url"]);
                                    await launchUrl(url,
                                        mode:
                                        LaunchMode.externalApplication);
                                  },
                                  child: const Text("Read full article",style: const TextStyle(
                                      fontFamily: "BitcountSingle", fontSize: 16,color: Colors.green)),
                                ),
                                const Divider(height: 20),
                              ],
                            );
                          },
                        ),
                      ),

                    ],
                  ) ,)
                ],
              ),

              const SizedBox(height: 20),



            ],
          ),
        ),
      ),
    );
  }
}