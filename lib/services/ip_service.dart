import 'dart:convert';
import 'package:http/http.dart' as http;

class IpService {
  static const String apiUrl = "https://ipinfo.io/json";

  static Future<Map<String, dynamic>> fetchIpInfo() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load IP info");
    }
  }
}
