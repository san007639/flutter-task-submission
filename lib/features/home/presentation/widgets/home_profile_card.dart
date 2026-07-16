import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

import '../../domain/entities/user_profile.dart';

class HomeProfileCard extends StatelessWidget {
  const HomeProfileCard({super.key, required this.profile, required this.onTap});

  final UserProfile profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: profile.id,
        child: Container(
          height: 580,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(29),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .10), blurRadius: 18, offset: const Offset(0, 9))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(29),
            child: Stack(children: [
              SafeNetworkImage(imageUrl: profile.imageUrl, width: double.infinity, height: 580, fit: BoxFit.cover),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.transparent, Colors.black.withValues(alpha: .79)],
                      stops: const [.31, .47, 1],
                    ),
                  ),
                ),
              ),
              const Positioned(left: 18, top: 18, child: _CardCircleIcon(icon: Icons.undo_rounded)),
              const Positioned(right: 18, top: 18, child: _CardCircleIcon(icon: Icons.more_vert_rounded)),
              Positioned(
                left: 18,
                right: 18,
                bottom: 152,
                child: Wrap(spacing: 8, runSpacing: 8, children: [
                  _DarkMetric(color: const Color(0xFF53B5EE), label: '${profile.matchPercent}% Match'),
                  _DarkMetric(color: const Color(0xFF45C57A), label: '${profile.trustPercent}% Trust'),
                  _DarkMetric(color: const Color(0xFFFFBE4D), label: profile.replyTime.replaceAll('Reply', 'Replies')),
                ]),
              ),
              Positioned(
                left: 18,
                right: 76,
                bottom: 27,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.circle, color: Color(0xFF42C875), size: 16),
                    const SizedBox(width: 8),
                    Expanded(child: Text('${profile.name} ${profile.age}', overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900))),
                    const SizedBox(width: 6),
                    const Icon(Icons.verified, color: Color(0xFFE74782), size: 25),
                  ]),
                  const SizedBox(height: 8),
                  _CardLine(icon: Icons.location_on, text: '${profile.city} · ${profile.distanceKm} km away'),
                  const SizedBox(height: 6),
                  _CardLine(icon: Icons.work_outline_rounded, text: '${profile.jobTitle} · ${profile.height}'),
                  const SizedBox(height: 6),
                  _CardLine(icon: Icons.favorite, text: profile.relationshipGoal),
                ]),
              ),
              Positioned(
                right: -3,
                bottom: 40,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .20), blurRadius: 13)]),
                  child: const Center(child: Text('🌹', style: TextStyle(fontSize: 31))),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _CardCircleIcon extends StatelessWidget {
  const _CardCircleIcon({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    width: 48,
    height: 48,
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: .96), shape: BoxShape.circle),
    child: Icon(icon, size: 25, color: AppColors.textPrimary),
  );
}

class _DarkMetric extends StatelessWidget {
  const _DarkMetric({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(color: const Color(0xFF303440).withValues(alpha: .92), borderRadius: BorderRadius.circular(22), border: Border.all(color: Colors.white.withValues(alpha: .11))),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 9, height: 9, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 7),
      Text(label, style: const TextStyle(color: Colors.white, fontSize: 14.5, fontWeight: FontWeight.w800)),
    ]),
  );
}

class _CardLine extends StatelessWidget {
  const _CardLine({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: Colors.white, size: 17),
    const SizedBox(width: 8),
    Expanded(child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 15.5, fontWeight: FontWeight.w600))),
  ]);
}
