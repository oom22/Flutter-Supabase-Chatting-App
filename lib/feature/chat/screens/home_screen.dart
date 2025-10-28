import 'package:flutter/material.dart';
import 'package:sao/common/fake_data.dart';
import 'package:sao/feature/chat/screens/hero_details.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          _buildFilterTabs(),

          const Divider(height: 1),

          // القائمة الرئيسية للمحادثات
          Expanded(
            child: ListView.builder(
              // استخدام البيانات من الكلاس الذي أرسلته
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

  // -----------------------------------------------------------------
  // Widgets Helper Functions
  // -----------------------------------------------------------------

  PreferredSizeWidget _buildAppBar() {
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
        textDirection: TextDirection.rtl, // لضبط اتجاه النص إذا كان التطبيق RTL
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.camera_alt_outlined, color: Colors.black),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(25.0),
        ),
        child: const TextField(
          textAlign: TextAlign.right, // لضبط محاذاة الكتابة داخل حقل البحث
          decoration: InputDecoration(
            hintText: 'اسأل Meta AI أو ابحث',
            hintStyle: TextStyle(fontSize: 14),
            prefixIcon: Icon(Icons.search, color: Colors.grey),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              vertical: 14.0,
              horizontal: 10,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    final List<String> filters = ['All', 'Unread', 'Favourites', 'Groups'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          ...filters.map((filter) => _buildFilterButton(filter)).toList(),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey[200],
              child: const Icon(Icons.add, color: Colors.black, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String text) {
    final bool isSelected = text == 'All';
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
}

// -----------------------------------------------------------------
// ويدجيت ChatTile لتمثيل صف المحادثة
// -----------------------------------------------------------------

class ChatTile extends StatelessWidget {
  final HeroInfo hero;

  const ChatTile({Key? key, required this.hero}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // يمكنك هنا إضافة منطق لتحديد الحدود الخضراء، والوقت، وعداد الرسائل
    // سنستخدم قيم ثابتة مؤقتة للمحاكاة
    final bool hasUnread = hero.title == 'محمد '; // مثال على غير مقروء
    final String lastTime = '09:41 PM'; // وقت وهمي

    return ListTile(
      // الصورة الشخصية
      leading: CircleAvatar(
        radius: 28,
        // يجب أن تكون الصور موجودة فعلاً في مجلد assets/
        backgroundImage: AssetImage(hero.image),
      ),

      // اسم المستخدم والرسالة
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hero.title.trim(), // إزالة المسافات الزائدة
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            lastTime,
            style: TextStyle(
              fontSize: 12,
              color: hasUnread ? Colors.green : Colors.grey,
              fontWeight: hasUnread ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),

      subtitle: Row(
        children: [
          // محاكاة رمز حالة القراءة (صحين أزرق)
          const Icon(Icons.done_all, color: Colors.blue, size: 16),
          const SizedBox(width: 4),

          Expanded(
            child: Text(
              hero.subtitle.trim(), // إزالة المسافات الزائدة
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: hasUnread ? Colors.black : Colors.grey[600],
                fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),

      onTap: () {
        // إجراء عند الضغط لفتح المحادثة
        print('Opening chat with ${hero.title.trim()}');
      },
    );
  }
}
