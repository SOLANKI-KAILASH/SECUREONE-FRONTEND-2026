import 'package:flutter/material.dart';
import '../services/ip_service.dart';
import 'package:url_launcher/url_launcher.dart';


class IpPage extends StatefulWidget {
  @override
  State<IpPage> createState() => _IpPageState();
}

class _IpPageState extends State<IpPage> {
  late Future<Map<String, dynamic>> ipData;

  @override
  void initState() {
    super.initState();
    _loadIpData();
  }

  void _loadIpData() {
    ipData = IpService.fetchIpInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("IP Address Scan",style: TextStyle(fontFamily: 'Corpta',fontSize: 20, )),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: ipData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ ERROR STATE + RETRY
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Failed to load IP info",
                style: TextStyle(fontFamily: 'BitcountSingle',fontSize: 16,)
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _loadIpData();
                      });
                    },
                    child: const Text("Retry",style: TextStyle(fontFamily: 'BitcountSingle')),
                  ),
                ],
              ),
            );
          }
          Future<void> openGoogleMaps(String? loc) async {
            if (loc == null || loc.trim().isEmpty) return;

            final parts = loc.split(',');
            if (parts.length != 2) return;

            final lat = parts[0].trim();
            final lng = parts[1].trim();

            final Uri googleMapsUrl = Uri.parse(
              "https://www.google.com/maps/search/?api=1&query=$lat,$lng",
            );

            try {
              await launchUrl(
                googleMapsUrl,
                mode: LaunchMode.externalApplication,
              );
            } catch (e) {
              debugPrint("Could not open Google Maps: $e");
            }
          }


          // ✅ SUCCESS STATE
          final data = snapshot.data!;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                infoTile("IP Address", data["ip"]),
                infoTile("City", data["city"]),
                infoTile("Region", data["region"]),
                infoTile("Country", data["country"]),
                infoTile("Location", data["loc"]),
                infoTile("ISP", data["org"]),
                SizedBox(height: 20,),
                ElevatedButton.icon(
                  onPressed: () => openGoogleMaps(data["loc"]),
                  icon:Icon(Icons.map, color: Colors.green,size: 20,),
                  label: const Text(
                    "View on Google Maps",
                    style: TextStyle(fontFamily: 'BitcountSingle',color: Colors.green,fontSize: 20),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }


  Widget infoTile(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        "$label: ${value ?? 'N/A'}",
        style: const TextStyle(fontFamily: 'BitcountSingle',fontSize: 16),
      ),
    );
  }
}
