import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ReportPage extends StatefulWidget {
  @override
  _ReportPageState createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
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

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================= CYBERCRIME INFO =================
            Row(
              children: const [
                Icon(Icons.security, size: 22, color: Colors.red),
                SizedBox(width: 6),
                Text(
                  "Report Cybercrime",
                  style: TextStyle(
                    fontFamily: 'Corpta',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            const Text(
              "📞 Helpline: 1930\n🌐 cybercrime.gov.in",
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'BitcountSingle',
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            // ================= POST INPUT =================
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

            const SizedBox(height: 20),

            // ================= TITLE =================
            const Text(
              "Community Posts:",
              style: TextStyle(
                fontFamily: "Corpta",
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 14),

            // ================= FEED =================
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : posts.isEmpty
                  ? const Text("No posts yet. Be the first to post!",style: TextStyle(
                fontFamily:
                'BitcountSingle',
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),)
                  : ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin:
                    const EdgeInsets.symmetric(vertical: 6),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          // Header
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
                                      fontFamily:
                                      'BitcountSingle',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "✔ Community Verified",
                                    style: TextStyle(
                                      fontFamily:
                                      'BitcountSingle',
                                      fontSize: 12,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Content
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
          ],
        ),
      ),
    );
  }
}
