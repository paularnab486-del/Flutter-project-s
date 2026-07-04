import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:frontent/Screens/Homepage.dart';
import 'package:frontent/Screens/profile/mainprofilepage.dart';
import 'package:frontent/Screens/searchBox/mainsearchpage.dart';
import 'package:frontent/Screens/setting/mainsettionpage.dart';
import 'package:frontent/Screens/Explore/main_explore.dart';

void main() {
  runApp(Mainsearchpage());
}

class Mainsearchpage extends StatefulWidget {
  const Mainsearchpage({super.key});

  @override
  State<Mainsearchpage> createState() => searchBox();
}

class searchBox extends State<Mainsearchpage> {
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
      appBar: AppBar(
        title: Text('Search'),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: coustomSearch());
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),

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

class coustomSearch extends SearchDelegate {
  List<String> allData = ['Arnab', 'Pratim', 'Pritam', 'Debopriya', 'Anubhab'];
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in allData) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(title: Text(result));
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in allData) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var result = matchQuery[index];
        return ListTile(title: Text(result));
      },
    );
  }
}
