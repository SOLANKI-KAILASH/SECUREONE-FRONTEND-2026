import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:secureone/IpPage.dart';
import 'package:secureone/passwordbreach.dart';
import 'package:secureone/deviceinfo.dart';
import 'package:secureone/domaininfo.dart';
import 'package:secureone/ssl.dart';
import 'package:secureone/passwordstrength.dart';
import 'package:secureone/permission.dart';
import 'package:secureone/quiz.dart';

class ScanPage extends StatefulWidget{
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage>{
  Widget build(BuildContext context){ return Scaffold(
    backgroundColor: Colors.black,
    body: SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(top: 5,left: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Text("Scan, analyze, and protect yourself from cyber threats with instant results and clear guidance.",style:TextStyle(fontSize: 17,fontFamily: 'BitcountSingle'),),
            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>CyberSecurityQuizPage())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.quiz_outlined, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Play. Learn. Stay Secure.", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'BitcountSingle',
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 10), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>PasswordCheckScreen())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.password, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Password Breach Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                                fontFamily: 'BitcountSingle',
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>DeviceInfoScreen()));  // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.device_hub, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Device Info Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'BitcountSingle',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>IpPage())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_city, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "IP Address Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'BitcountSingle',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>PasswordStrengthPage())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.password_rounded, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Password Strength Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'BitcountSingle',
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>DomainInfoScreen())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.view_agenda, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Domain & Website Age Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'BitcountSingle',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>SSLCheckScreen())); // replace with your navigation or action
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.checklist_rtl, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "SSL/TSL Certificate Checker", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'BitcountSingle',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 5,bottom: 15), // top margin of 5
              child: InkWell(
                onTap: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>PermissionScannerPage()));
                },
                borderRadius: BorderRadius.circular(12), // ripple effect radius
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  color: Colors.grey[900], // card background color
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.document_scanner, // replace with your logo/icon
                          size: 40,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            "Permission Scanner", // replace with your title
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: 'BitcountSingle',
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }
}