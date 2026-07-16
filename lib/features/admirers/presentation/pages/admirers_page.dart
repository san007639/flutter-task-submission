import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

class AdmirersPage extends StatelessWidget {
  const AdmirersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final admirers = const [
      {'name': 'Tara', 'age': 24, 'distance': '2 km', 'image': 'https://randomuser.me/api/portraits/women/11.jpg'},
      {'name': 'Nisha', 'age': 29, 'distance': '3.5 km', 'image': 'https://randomuser.me/api/portraits/women/12.jpg'},
      {'name': 'Priya', 'age': 27, 'distance': '1.8 km', 'image': 'https://randomuser.me/api/portraits/women/13.jpg'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Admirers', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.separated(
                itemCount: admirers.length,
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final admirer = admirers[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 14, offset: const Offset(0, 8))],
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        ClipOval(
                          child: SafeNetworkImage(
                            imageUrl: admirer['image'] as String,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${admirer['name']}, ${admirer['age']}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                              const SizedBox(height: 6),
                              Text('${admirer['distance']} away', style: const TextStyle(color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            side: const BorderSide(color: AppColors.accent),
                          ),
                          child: const Text('View', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.w700)),
                        ),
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
