import 'package:flutter/material.dart';
import 'package:sao/common/fake_data.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/hero_details.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/chat_tile.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/helper_functions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSearchBar(),
          buildFilterTabs(),

          const Divider(height: 1),

          // القائمة الرئيسية للمحادثات
          Expanded(
            child: ListView.builder(
              // استخدام البيانات من الكلاس اللي  أرسلته
              itemCount: HeroInfo.items.length,
              itemBuilder: (context, index) {
                // تمرير بيانات كل محادثة إلى ويدجيت ChatTile
                return ChatTile(hero: HeroInfo.items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
