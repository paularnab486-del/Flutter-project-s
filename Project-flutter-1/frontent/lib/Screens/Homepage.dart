import 'package:flutter/material.dart';
import 'package:frontent/Screens/Chat/chatmainpage.dart';
import 'package:frontent/Screens/Explore/main_explore.dart';
import 'package:frontent/Screens/Notification/notificationpage.dart';
import 'package:frontent/Screens/market%20place/local_place.dart';
import 'package:frontent/Screens/post/create_post_page.dart';
import 'package:frontent/Screens/profile/mainprofilepage.dart';
import 'package:frontent/Screens/searchBox/mainsearchpage.dart';
import 'package:frontent/Screens/setting/mainsettionpage.dart';
import 'package:frontent/Screens/side_nav_bar.dart';
import 'dart:ui';

void main() {
  runApp(HomeScreen());
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => Homescripts();
}

class Homescripts extends State<HomeScreen> {
  int currentIndex = 0;
  final List<Widget> pages = [
    HomeScreen(),
    Explore(),
    Mainsearchpage(),
    person(),
    setting(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      drawer: navBar(),

      //Top portion of the App this is called AppBar
      appBar: AppBar(
        toolbarHeight: 200,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,

        flexibleSpace: ClipRRect(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), // 👈 blur strength
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1), // 👈 glass effect
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2), // 👈 glass border
                ),
              ),

              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Builder(
                        builder: (context) => IconButton(
                          icon: Icon(Icons.menu, color: Colors.white),
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                        ),
                      ),

                      Expanded(
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Text(
                            "My App",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),

                      IconButton(
                        icon: Icon(Icons.search, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),

      //This is the body portion of the app this called body
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://images.pexels.com/photos/27024517/pexels-photo-27024517.jpeg",
            ),
            fit: BoxFit.cover, // 👈 fills entire screen
          ),
        ),

        child: Column(
          children: [
            SizedBox(height: 150), // space below AppBar
            Text(
              "Your Content",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ],
        ),
      ),

      //floationg action button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPost()),
          );
        },
        child: Icon(Icons.add),
      ),

      //The footer portion of the app This is called Navigation Bar
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (currentIndex) {
          if (currentIndex == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          } else if (currentIndex == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Explore()),
            );
          } else if (currentIndex == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Mainsearchpage()),
            );
          } else if (currentIndex == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => person()),
            );
          } else if (currentIndex == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => setting()),
            );
          }
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.explore), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(
            icon: Icon(Icons.settings_rounded),
            label: 'Setting',
          ),
        ],
      ),
    );
  }
}
