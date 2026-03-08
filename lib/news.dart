import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
class NewsPage extends StatefulWidget {
  const NewsPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  bool isLoading = true;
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

  @override
  void initState() {
    super.initState();
    loadedData();
  }

  Future<void> loadedData() async {
    await fetchHindiNews();
    await fetchEnglishNews();
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
        children: [
          /// 🔴 HINDI NEWS
          const Padding(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "News in Hindi",
              style: TextStyle(fontFamily: "Corpta", fontSize: 20),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(15),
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

          /// 🔵 ENGLISH NEWS
          const Padding(
            padding: EdgeInsets.only(left: 15),
            child: Text(
              "News in English",
              style: TextStyle(fontFamily: "Corpta", fontSize: 20),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(15),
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
      ),
    );
  }
}
