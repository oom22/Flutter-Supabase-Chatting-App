import 'package:flutter/material.dart';

PreferredSizeWidget buildAppBar() {
  return AppBar(
    elevation: 0,
    backgroundColor: Colors.white,
    leading: IconButton(
      icon: const Icon(Icons.more_vert, color: Colors.black),
      onPressed: () {},
    ),
    title: const Text(
      'المحادثات',
      style: TextStyle(
        color: Colors.black,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      textDirection: TextDirection.rtl,
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.camera_alt_outlined, color: Colors.black),
        onPressed: () {},
      ),
    ],
  );
}

Widget buildSearchBar() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: const TextField(
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: 'اسأل Meta AI أو ابحث',
          hintStyle: TextStyle(fontSize: 14),
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 10),
        ),
      ),
    ),
  );
}

Widget buildFilterTabs() {
  final List<String> filters = ['الكل', 'غير مقروء', 'المفضلة', 'المجموعات'];

  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    child: Row(
      children: [
        ...filters.map((filter) => buildFilterButton(filter)).toList(),
        Padding(padding: const EdgeInsets.only(left: 8.0)),
      ],
    ),
  );
}

Widget buildFilterButton(String text) {
  final bool isSelected = text == 'الكل';
  return Padding(
    padding: const EdgeInsets.only(right: 8.0),
    child: Chip(
      label: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      backgroundColor: isSelected ? Colors.green[600] : Colors.grey[200],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    ),
  );
}
