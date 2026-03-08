import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionScannerPage extends StatefulWidget {
  @override
  State<PermissionScannerPage> createState() => _PermissionScannerPageState();
}

class _PermissionScannerPageState extends State<PermissionScannerPage> {
  final List<Map<String, dynamic>> permissionList = [
    {
      "name": "Camera",
      "permission": Permission.camera,
      "risk": "Can capture photos and videos"
    },
    {
      "name": "Microphone",
      "permission": Permission.microphone,
      "risk": "Can record audio"
    },
    {
      "name": "Location",
      "permission": Permission.location,
      "risk": "Can track your location"
    },
    {
      "name": "Storage",
      "permission": Permission.storage,
      "risk": "Can access files and media"
    },
  ];

  Map<String, bool> permissionStatus = {};

  Future<void> scanPermissions() async {
    for (var item in permissionList) {
      final status = await item["permission"].isGranted;
      permissionStatus[item["name"]] = status;
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    scanPermissions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Permission Scanner",style: TextStyle(
          fontSize: 20,
          fontFamily: 'Corpta',
        ),),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Sensitive Permissions (SecureOne)",
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'BitcountSingle',
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),

          ...permissionList.map((item) {
            final isGranted = permissionStatus[item["name"]] ?? false;

            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: ListTile(
                leading: Icon(
                  isGranted ? Icons.warning : Icons.check_circle,
                  color: isGranted ? Colors.red : Colors.green,
                ),
                title: Text(item["name"],style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'BitcountSingle',
                  color: Colors.white,
                ),),
                subtitle: Text(
                  isGranted
                      ? "Granted • ${item["risk"]}"
                      : "Not Granted • Safe",style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'BitcountSingle',
                  color: Colors.white,
                ),
                ),
              ),
            );
          }).toList(),

          const SizedBox(height: 20),

          const Text(
            "⚠️ Security Tip",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: 'BitcountSingle',
              color: Colors.green,
            ),
          ),
          const Text(
            "Only grant permissions when required. Apps with excessive permissions may pose privacy risks.",style: TextStyle(
            fontSize: 16,
            fontFamily: 'BitcountSingle',

          ),
          ),
        ],
      ),
    );
  }
}
