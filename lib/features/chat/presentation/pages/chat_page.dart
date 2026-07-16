import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  final List<Map<String, dynamic>> _matches = const [
    {'name': 'Lina', 'image': 'https://randomuser.me/api/portraits/women/65.jpg'},
    {'name': 'Mira', 'image': 'https://randomuser.me/api/portraits/women/66.jpg'},
    {'name': 'Nina', 'image': 'https://randomuser.me/api/portraits/women/67.jpg'},
    {'name': 'Sara', 'image': 'https://randomuser.me/api/portraits/women/68.jpg'},
  ];

  final List<Map<String, dynamic>> _threads = const [
    {'name': 'Aisha', 'message': 'Typing...', 'time': 'Now', 'active': true, 'image': 'https://randomuser.me/api/portraits/women/41.jpg'},
    {'name': 'Riya', 'message': 'Can we catch up this week?', 'time': '8:22', 'active': false, 'image': 'https://randomuser.me/api/portraits/women/16.jpg'},
    {'name': 'Sara', 'message': 'Loved your last message!', 'time': 'Yesterday', 'active': false, 'image': 'https://randomuser.me/api/portraits/women/19.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F2F4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search, size: 22, color: AppColors.textSecondary),
                  SizedBox(width: 12),
                  Expanded(child: Text('Search matches or messages', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500))),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _matches.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final match = _matches[index];
                  return Column(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(colors: [Color(0xFFEC407A), Color(0xFFF06292)]),
                        ),
                        padding: const EdgeInsets.all(4),
                        child: ClipOval(
                          child: SafeNetworkImage(
                            imageUrl: match['image'] as String,
                            width: 64,
                            height: 64,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(match['name'], style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                itemCount: _threads.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final thread = _threads[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 6))],
                    ),
                    child: Row(
                      children: [
                        ClipOval(
                          child: SafeNetworkImage(
                            imageUrl: thread['image'] as String,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(thread['name'], style: const TextStyle(fontWeight: FontWeight.w700)),
                                  const SizedBox(width: 8),
                                  if (thread['active'] as bool)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.accentSoft.withValues(alpha: 0.25),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Text('Typing...', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w700)),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(thread['message'], style: const TextStyle(color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        Text(thread['time'], style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
