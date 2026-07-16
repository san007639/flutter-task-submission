import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final events = const [
      {'title': 'Sunset Rooftop', 'subtitle': 'Cocktails & Chill', 'time': '7:30 PM', 'match': '78%', 'image': 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80'},
      {'title': 'Sunday Brunch', 'subtitle': 'Bottomless mimosas', 'time': '11:00 AM', 'match': '92%', 'image': 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=800&q=80'},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Events', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 18),
            Expanded(
              child: ListView.separated(
                itemCount: events.length,
                separatorBuilder: (_, _) => const SizedBox(height: 18),
                itemBuilder: (context, index) {
                  final event = events[index];
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      color: Colors.white,
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 18, offset: const Offset(0, 10))],
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SafeNetworkImage(
                          imageUrl: event['image'] as String,
                          height: 190,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(child: Text(event['title'] as String, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800))),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(color: AppColors.accentSoft.withValues(alpha: 0.24), borderRadius: BorderRadius.circular(16)),
                                    child: Text(event['match'] as String, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.accent)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(event['subtitle'] as String, style: const TextStyle(color: AppColors.textSecondary)),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  const Icon(Icons.access_time, size: 18, color: AppColors.textSecondary),
                                  const SizedBox(width: 8),
                                  Text(event['time'] as String, style: const TextStyle(fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ],
                          ),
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
