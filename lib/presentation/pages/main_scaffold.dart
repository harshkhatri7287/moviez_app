import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_page.dart';
import 'bookmarks_page.dart';
import 'search_page.dart';
import '../../src/settings/settings_view.dart';
import '../../src/settings/settings_controller.dart';
import '../viewmodels/bookmarks_viewmodel.dart';

class MainScaffold extends StatefulWidget {
  final SettingsController settingsController;
  const MainScaffold({super.key, required this.settingsController});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(),
      Consumer<BookmarksViewModel>(
        builder: (context, vm, _) {
          vm.loadBookmarks();
          return BookmarksPage();
        },
      ),
      SearchPage(),
      SettingsView(controller: widget.settingsController),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          ["Home", "Bookmarks", "Search", "Settings"][_selectedIndex],
        ),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.bookmark), label: "Bookmarks"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
