import 'package:flutter/material.dart';
import 'package:sao/common/fake_data.dart';
import 'package:sao/feature/chat/screens/home_screen/widgets/hero_details.dart';

class ChatTile extends StatelessWidget {
  final HeroInfo hero;

  const ChatTile({Key? key, required this.hero}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool hasUnread = hero.title == 'محمد '; // مثال على غير مقروء
    final String lastTime = '09:41 PM'; // وقت وهمي

    return ListTile(
      onTap: null,

      leading: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HeroDetails(items: hero)),
          );
        },

        child: Hero(
          tag: hero.image,
          child: CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage(hero.image),
          ),
        ),
      ),

      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hero.title.trim(),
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
          const Icon(Icons.done_all, color: Colors.blue, size: 16),
          const SizedBox(width: 4),

          Expanded(
            child: Text(
              hero.subtitle.trim(),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: hasUnread ? Colors.black : Colors.grey[600],
                fontWeight: hasUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
