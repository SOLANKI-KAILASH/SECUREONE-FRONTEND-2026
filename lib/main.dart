import "package:flutter/material.dart";
import "package:secureone/basicdetails.dart";
import "package:secureone/home.dart";
import "package:secureone/news.dart";
import "package:secureone/profile.dart";
import "package:secureone/report.dart";
import "package:secureone/scan.dart";
import "package:shared_preferences/shared_preferences.dart";

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool isFirstTime = prefs.getBool("isFirstTime")??true;
  runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      // home: MyApp()));
      home: isFirstTime? BasicDetails() : MyApp()));
}

class MyApp extends StatefulWidget{
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>{
  int _currentIndex = 0; // track which tab is selected

  // List of pages for each tab
  final List<Widget> _pages = [
    HomePage(),
    ScanPage(),
    ReportPage(),
    NewsPage(),
    ProfilePage(),
  ];



  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("SECURE ONE",style: TextStyle(fontFamily: 'Corpta'),),backgroundColor: Colors.black,foregroundColor: Colors.white,),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: TextStyle(
          fontFamily: 'Corpta',
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: 'Corpta',
          fontSize: 11,
        ),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // switch page on same screen
          });
        },
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.scanner),label: "Scan"),
        BottomNavigationBarItem(icon: Icon(Icons.report_gmailerrorred),label: "Report"),
        BottomNavigationBarItem(icon: Icon(Icons.newspaper),label: "News"),
        BottomNavigationBarItem(icon: Icon(Icons.person_2),label: "Profile"),
      ],
      ),
      body: _pages[_currentIndex]
    );
  }

}