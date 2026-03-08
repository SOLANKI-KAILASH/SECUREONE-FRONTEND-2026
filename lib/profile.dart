import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

import "package:shared_preferences/shared_preferences.dart";
import 'package:http/http.dart' as http;

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name='';
  String email='';
  String mobile='';
  String profile_image='';
  String deviceModel = "";
  String androidVersion = "";
  String manufacturer = "";
  String appVersion = "";

  Map<String, dynamic>? ipData;

  Future<void> loadData() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      name=prefs.getString("name")??"";
      email=prefs.getString("email")??"";
      mobile=prefs.getString("mobile")??"";
      profile_image=prefs.getString("profile_image")??"";
    });
  }

  @override
  void initState() {
    super.initState();
    loadDeviceInfo();
    loadIpInfo();
    loadData();
  }

  Future<void> loadDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    final packageInfo = await PackageInfo.fromPlatform();

    setState(() {
      deviceModel = androidInfo.model;
      manufacturer = androidInfo.manufacturer;
      androidVersion = androidInfo.version.release;
      appVersion = packageInfo.version;
    });
  }

  Future<void> loadIpInfo() async {
    final response = await http.get(Uri.parse("https://ipinfo.io/json"));
    if (response.statusCode == 200) {
      setState(() {
        ipData = json.decode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          /// 🔹 PROFILE HEADER
          Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/dp.jpg"),
              ),
              SizedBox(height: 10),
              Text(
                "${name}",
                style: TextStyle(fontFamily: 'Corpta', fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text("${email}",
                  style: TextStyle(fontFamily: 'BitcountSingle', fontSize: 16)),
              SizedBox(height: 2),
              Text("${mobile}",
                  style: TextStyle(fontFamily: 'BitcountSingle', fontSize: 16)),
            ],
          ),

          const SizedBox(height: 25),

          /// 🔹 DEVICE INFO CARD
          Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "📱 Device Information",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: 'BitcountSingle',
                        fontWeight: FontWeight.bold),
                  ),
                  const Divider(),
                  infoRow("Model", deviceModel),
                  infoRow("Manufacturer", manufacturer),
                  infoRow("Android Version", androidVersion),
                  infoRow("App Version", appVersion),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          /// 🔹 IP INFO CARD
          Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "🌐 Network & IP Information",
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'BitcountSingle',
                        fontWeight: FontWeight.bold),
                  ),
                  const Divider(),
                  infoRow("IP Address", ipData?["ip"]),
                  infoRow("City", ipData?["city"]),
                  infoRow("Region", ipData?["region"]),
                  infoRow("Country", ipData?["country"]),
                  infoRow("Location", ipData?["loc"]),
                  infoRow("ISP", ipData?["org"]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
              flex: 6,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w500, fontFamily: 'BitcountSingle'))),
          Expanded(
              flex: 6,
              child: Text(
                value ?? "Loading...",
                style: const TextStyle(fontSize: 16, fontFamily: 'BitcountSingle'),
              )),
        ],
      ),
    );
  }
}
