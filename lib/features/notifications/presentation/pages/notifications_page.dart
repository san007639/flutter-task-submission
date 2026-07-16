import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  String _filter = 'All';

  static const _items = [
    _Notice('Maya liked your photo', 'A new connection is waiting for you.', '2m', 'https://randomuser.me/api/portraits/women/44.jpg', Icons.favorite_rounded),
    _Notice('A compliment from Ishita', '“You have such a warm smile.”', '1h', 'https://randomuser.me/api/portraits/women/32.jpg', Icons.auto_awesome_rounded),
    _Notice('Your profile is trending', 'More people are seeing you today.', 'Yesterday', '', Icons.trending_up_rounded),
    _Notice('New Date Now nearby', 'Dinner and honest chats, 3 km away.', 'Yesterday', 'https://randomuser.me/api/portraits/women/21.jpg', Icons.calendar_month_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.arrow_back_rounded)),
                const SizedBox(width: 4),
                const Text('Notifications', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
              ]),
              const SizedBox(height: 12),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final label = const ['All', 'Likes', 'Updates'][index];
                    final selected = label == _filter;
                    return ChoiceChip(
                      label: Text(label),
                      selected: selected,
                      onSelected: (_) => setState(() => _filter = label),
                      selectedColor: AppColors.accent,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.w700),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              const Text('Today', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.separated(
                  itemCount: _items.length,
                  separatorBuilder: (_, index) => index == 1
                      ? const Padding(padding: EdgeInsets.symmetric(vertical: 18), child: Text('Earlier', style: TextStyle(fontWeight: FontWeight.w800)))
                      : const SizedBox(height: 10),
                  itemBuilder: (context, index) => _NotificationTile(item: _items[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.item});
  final _Notice item;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
    child: Row(children: [
      item.image.isEmpty
          ? Container(width: 54, height: 54, decoration: const BoxDecoration(color: Color(0xFFFFE5F0), shape: BoxShape.circle), child: Icon(item.icon, color: AppColors.accent))
          : ClipOval(child: SafeNetworkImage(imageUrl: item.image, width: 54, height: 54, fit: BoxFit.cover)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(item.title, style: const TextStyle(fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(item.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textSecondary, height: 1.3)),
      ])),
      const SizedBox(width: 8),
      Text(item.time, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
    ]),
  );
}

class _Notice {
  const _Notice(this.title, this.subtitle, this.time, this.image, this.icon);
  final String title;
  final String subtitle;
  final String time;
  final String image;
  final IconData icon;
}
