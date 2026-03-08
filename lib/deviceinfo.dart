import 'dart:io';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoScreen extends StatefulWidget {
  @override
  _DeviceInfoScreenState createState() => _DeviceInfoScreenState();
}

class _DeviceInfoScreenState extends State<DeviceInfoScreen> {
  Map<String, dynamic> deviceData = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchDeviceInfo();
  }

  Future<void> fetchDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    Map<String, dynamic> data = {};

    try {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        data = {
          "Brand": androidInfo.brand,
          "Model": androidInfo.model,
          "Device": androidInfo.device,
          "Android Version": androidInfo.version.release,
          "SDK Int": androidInfo.version.sdkInt,
        };
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        data = {
          "Name": iosInfo.name,
          "Model": iosInfo.model,
          "System Name": iosInfo.systemName,
          "OS Version": iosInfo.systemVersion,
          "Identifier": iosInfo.identifierForVendor,
        };
      }
    } catch (e) {
      data = {"Error": e.toString()};
    }

    setState(() {
      deviceData = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black,title: Text("Device Info",style: TextStyle(fontFamily: "Corpta",fontSize: 20))),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: deviceData.entries.map((entry) {
            return Card(
              margin: EdgeInsets.symmetric(vertical: 5),
              child: ListTile(
                title: Text(entry.key,style: TextStyle(fontFamily: "BitcountSingle",fontSize: 16)),
                subtitle: Text(entry.value.toString(),style: TextStyle(fontFamily: "BitcountSingle",fontSize: 14)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
