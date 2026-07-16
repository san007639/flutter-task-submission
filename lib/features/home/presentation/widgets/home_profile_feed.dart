import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';
import 'package:first/features/home/domain/entities/user_profile.dart';

/// The profile continues directly under the swipe card, as in the reference.
class HomeProfileFeed extends StatelessWidget {
  const HomeProfileFeed({super.key, required this.profile, required this.onCompliment});

  final UserProfile profile;
  final VoidCallback onCompliment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _MetricStrip(profile: profile),
        const SizedBox(height: 24),
        const _SectionLabel('ABOUT'),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Text(
            profile.bio,
            style: const TextStyle(fontSize: 19, height: 1.5, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
          ),
        ),
        _RoseButton(onTap: onCompliment),
        const _SectionLabel('THE BASICS'),
        _InfoCard(children: [
          _InfoRow(icon: Icons.cake_outlined, label: 'Age', value: '${profile.age} years old', detail: 'Born to stand out'),
          _InfoRow(icon: Icons.straighten_rounded, label: 'Height', value: profile.height),
          _InfoRow(icon: Icons.location_on_outlined, label: 'Lives in', value: profile.city, detail: profile.country),
          _InfoRow(icon: Icons.favorite_border_rounded, label: 'Love language', value: profile.loveLanguage),
        ]),
        const SizedBox(height: 18),
        _MediaCard(profile: profile, height: 190, label: 'Video intro · 0:28'),
        _RoseButton(onTap: onCompliment),
        _PromptCard(question: 'The way to win me over is...', answer: 'A good book rec and a strong chai opinion.', onCompliment: onCompliment),
        const _SectionLabel('CAREER & AMBITION'),
        _InfoCard(children: [
          _InfoRow(icon: Icons.school_outlined, label: 'Education', value: profile.education, detail: 'Creative and curious'),
          _InfoRow(icon: Icons.business_center_outlined, label: 'Work as', value: profile.jobTitle, detail: 'Making things happen'),
          _InfoRow(icon: Icons.auto_awesome_outlined, label: 'Work style', value: profile.workStyle),
          _InfoRow(icon: Icons.trending_up_rounded, label: 'Ambition level', value: profile.ambitionLevel.toUpperCase()),
          const _DreamText(),
        ]),
        _RoseButton(onTap: onCompliment),
        _MediaCard(profile: profile, height: 370),
        _RoseButton(onTap: onCompliment),
        _PromptCard(question: 'My simple pleasures...', answer: 'Roadside chai after a long trek, no signal, good company.', onCompliment: onCompliment),
        const _SectionLabel('INTERESTS & HOBBIES'),
        Wrap(spacing: 10, runSpacing: 12, children: profile.interests.map((interest) => _InterestChip(label: interest)).toList()),
        _RoseButton(onTap: onCompliment),
        const _SectionLabel('LIFESTYLE'),
        const _InfoCard(children: [
          _InfoRow(icon: Icons.restaurant_outlined, label: 'Diet', value: 'Vegetarian'),
          _InfoRow(icon: Icons.wine_bar_outlined, label: 'Drinking', value: 'Socially'),
          _InfoRow(icon: Icons.nightlight_outlined, label: 'Sleep', value: 'Night Owl'),
        ]),
        _RoseButton(onTap: onCompliment),
        _DatingGoal(goal: profile.relationshipGoal),
        const SizedBox(height: 18),
        _MediaCard(profile: profile, height: 390),
        _RoseButton(onTap: onCompliment),
        _PromptCard(question: 'One thing you should know about me...', answer: 'I am here for real conversations and something that feels easy.', onCompliment: onCompliment),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _MetricStrip extends StatelessWidget {
  const _MetricStrip({required this.profile});
  final UserProfile profile;
  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: [
    _MetricChip(color: const Color(0xFF56AFE8), label: '${profile.matchPercent}% Match'),
    _MetricChip(color: const Color(0xFF42BF78), label: '${profile.trustPercent}% Trust'),
    _MetricChip(color: const Color(0xFFFFB63F), label: profile.replyTime.replaceAll('Reply', 'Replies')),
  ]);
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .035), blurRadius: 7, offset: const Offset(0, 3))]),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 9, height: 9, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 7),
      Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
    ]),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Text(label, style: const TextStyle(color: Color(0xFFC65B7B), fontSize: 13, letterSpacing: 1.5, fontWeight: FontWeight.w900));
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 13),
    padding: const EdgeInsets.symmetric(horizontal: 18),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .035), blurRadius: 12, offset: const Offset(0, 5))]),
    child: Column(children: children),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value, this.detail});
  final IconData icon;
  final String label;
  final String value;
  final String? detail;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFEEECE9)))),
    child: Row(children: [
      Icon(icon, color: const Color(0xFFBF3D68), size: 23),
      const SizedBox(width: 15),
      Expanded(child: Text(label, style: const TextStyle(fontSize: 17, color: Color(0xFF6C6869)))),
      Flexible(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(value, textAlign: TextAlign.right, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        if (detail != null) ...[const SizedBox(height: 2), Text(detail!, textAlign: TextAlign.right, style: const TextStyle(fontSize: 13, color: Color(0xFF9A9698)))],
      ])),
    ]),
  );
}

class _DreamText extends StatelessWidget {
  const _DreamText();
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.fromLTRB(0, 18, 0, 20),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _SectionLabel('HER BIG DREAM'),
      SizedBox(height: 9),
      Text('Build a life full of creativity, meaningful work, and enough travel to collect stories everywhere.', style: TextStyle(fontSize: 17, height: 1.45)),
    ]),
  );
}

class _MediaCard extends StatelessWidget {
  const _MediaCard({required this.profile, required this.height, this.label});
  final UserProfile profile;
  final double height;
  final String? label;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(27),
    child: Stack(children: [
      SafeNetworkImage(imageUrl: profile.imageUrl, width: double.infinity, height: height, fit: BoxFit.cover),
      if (label != null) Positioned(left: 0, right: 0, bottom: 0, child: Container(
        padding: const EdgeInsets.fromLTRB(20, 26, 20, 14),
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withValues(alpha: .72)])),
        child: Text(label!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
      )),
    ]),
  );
}

class _PromptCard extends StatelessWidget {
  const _PromptCard({required this.question, required this.answer, required this.onCompliment});
  final String question;
  final String answer;
  final VoidCallback onCompliment;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 25),
    padding: const EdgeInsets.fromLTRB(22, 22, 18, 18),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .035), blurRadius: 12, offset: const Offset(0, 5))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(question, style: const TextStyle(color: Color(0xFFC65B7B), fontWeight: FontWeight.w800, fontSize: 15)),
      const SizedBox(height: 10),
      Text(answer, style: const TextStyle(fontSize: 20, height: 1.35, fontWeight: FontWeight.w600)),
      const SizedBox(height: 16),
      _SmallRoseButton(onTap: onCompliment),
    ]),
  );
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.favorite_outline_rounded, color: Color(0xFFBE3D68), size: 18), const SizedBox(width: 8), Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))]),
  );
}

class _DatingGoal extends StatelessWidget {
  const _DatingGoal({required this.goal});
  final String goal;
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(color: const Color(0xFFDC4378), borderRadius: BorderRadius.circular(27), boxShadow: [BoxShadow(color: const Color(0xFFDC4378).withValues(alpha: .2), blurRadius: 16, offset: const Offset(0, 8))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('DATING GOAL', style: TextStyle(color: Color(0xFFFFDAE6), letterSpacing: 1.4, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      Text(goal, style: const TextStyle(color: Colors.white, fontSize: 26, height: 1.15, fontWeight: FontWeight.w800)),
      const SizedBox(height: 10),
      const Text('No pressure, no timelines — just looking for the right person to build something real with.', style: TextStyle(color: Color(0xFFFFE8F0), fontSize: 16, height: 1.4)),
    ]),
  );
}

class _RoseButton extends StatelessWidget {
  const _RoseButton({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.symmetric(vertical: 18), child: _SmallRoseButton(onTap: onTap)));
}

class _SmallRoseButton extends StatelessWidget {
  const _SmallRoseButton({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(28),
    child: Container(width: 47, height: 47, decoration: BoxDecoration(color: const Color(0xFFFFE8F0), shape: BoxShape.circle, border: Border.all(color: const Color(0xFFF7C7D8))), child: const Center(child: Text('🌹', style: TextStyle(fontSize: 20)))),
  );
}
