import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:first/core/app_colors.dart';
import 'package:first/core/safe_network_image.dart';

import '../../domain/entities/user_profile.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/home_card_deck.dart';
import '../widgets/home_profile_feed.dart';
import '../widgets/status_chip.dart';
import 'compliment_ideas_page.dart';
import '../../../notifications/presentation/pages/notifications_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _refresh(BuildContext context) async {
    context.read<HomeBloc>().add(HomeRefreshed());
    await Future<void>.delayed(const Duration(milliseconds: 450));
  }

  void _showComplimentSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.52,
          minChildSize: 0.35,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
              child: ListView(
                controller: scrollController,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.black26,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Send a compliment', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      Icon(Icons.close, size: 24),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _MetricChip(label: '3 comments'),
                      _MetricChip(label: '2 roses'),
                      _MetricChip(label: '5,258 balance'),
                    ],
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Type a compliment...',                      
                      suffixIcon: Container(
                        margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Text('Try', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ),
                    maxLines: 4,
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ComplimentIdeasPage()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      minimumSize: const Size.fromHeight(56),
                    ),
                    child: const Text('Pick ideas', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(builder: (context, state) {
      return RefreshIndicator(
        onRefresh: () => _refresh(context),
        edgeOffset: 100,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          children: [
            const _HomeTopBar(),
            const SizedBox(height: 18),
            if (state is HomeLoading) ...[
              const SizedBox(height: 120),
              const Center(child: CircularProgressIndicator()),
            ] else if (state is HomeError) ...[
              const SizedBox(height: 120),
              Center(child: Text(state.message, style: Theme.of(context).textTheme.bodyLarge)),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: () => context.read<HomeBloc>().add(HomeRequested()),
                child: const Text('Retry'),
              ),
            ] else if (state is HomeLoaded) ...[
              HomeCardDeck(
                profiles: state.profiles,
                onSwipe: (liked) => context.read<HomeBloc>().add(HomeCardSwiped(liked: liked)),
                // The recording keeps the current profile on one continuous
                // feed. Its details are rendered immediately below the deck.
                onTapProfile: (_) {},
              ),
              const SizedBox(height: 26),
              if (state.profiles.isNotEmpty) ...[
                HomeProfileFeed(
                  profile: state.profiles.first,
                  onCompliment: () => _showComplimentSheet(context),
                ),
              ] else ...[
                const SizedBox(height: 60),
                const Center(child: Text('No more profiles available.', style: TextStyle(fontSize: 16))),
              ],
            ],
          ],
        ),
      );
    });
  }
}

class ScrollableProfileSection extends StatelessWidget {
  const ScrollableProfileSection({required this.profile, required this.onCompliment});

  final UserProfile profile;
  final VoidCallback onCompliment;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${profile.firstName} in a nutshell', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            StatusChip(label: '${profile.matchPercent}% Match', backgroundColor: const Color(0xFFECE8FF), icon: Icons.bolt_rounded),
            StatusChip(label: '${profile.trustPercent}% Trust', backgroundColor: const Color(0xFFE3F1FF), icon: Icons.verified_rounded),
            StatusChip(label: profile.replyTime, backgroundColor: const Color(0xFFFFE6F1), icon: Icons.schedule_rounded),
          ],
        ),
        const SizedBox(height: 18),
        _ProfileSection(
          title: 'A little about ${profile.firstName}',
          child: Text(profile.bio, style: const TextStyle(fontSize: 16, height: 1.55, color: Color(0xFF414141))),
        ),
        _PromptCard(
          prompt: 'My ideal Sunday looks like',
          answer: '${profile.interests.take(2).join(', ')}, good conversation and no rush.',
          icon: Icons.wb_sunny_outlined,
        ),
        _ProfileSection(
          title: 'Career & ambition',
          child: Column(
            children: [
              _ProfileRow(icon: Icons.work_outline_rounded, label: 'Works as', value: profile.jobTitle),
              const SizedBox(height: 14),
              _ProfileRow(icon: Icons.school_outlined, label: 'Education', value: profile.education),
              const SizedBox(height: 14),
              _ProfileRow(icon: Icons.rocket_launch_outlined, label: 'Ambition', value: profile.ambitionLevel),
            ],
          ),
        ),
        _PromptCard(
          prompt: 'The way to win me over is',
          answer: 'Being kind, curious, and making ${profile.firstName} laugh.',
          icon: Icons.auto_awesome_outlined,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(
              children: [
                SafeNetworkImage(imageUrl: profile.imageUrl, width: double.infinity, height: 370, fit: BoxFit.cover),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.black.withValues(alpha: .54), borderRadius: BorderRadius.circular(18)),
                    child: Text('“Big dreams, soft heart, and a passport ready for the next story.”', style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.4, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
        ),
        _ProfileSection(
          title: 'Interests & lifestyle',
          child: Wrap(
            spacing: 9,
            runSpacing: 9,
            children: profile.interests
                .map((interest) => _InterestPill(label: interest))
                .toList(),
          ),
        ),
        _ProfileSection(
          title: 'Looking for',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(profile.relationshipGoal, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 7),
              const Text('Something meaningful, with someone who is ready to show up.', style: TextStyle(color: AppColors.textSecondary, height: 1.4)),
            ],
          ),
        ),
        _ProfileSection(
          title: 'The basics',
          child: Column(
            children: [
              _ProfileRow(icon: Icons.location_on_outlined, label: 'Lives in', value: '${profile.city}, ${profile.country}'),
              const SizedBox(height: 14),
              _ProfileRow(icon: Icons.height_rounded, label: 'Height', value: profile.height),
              const SizedBox(height: 14),
              _ProfileRow(icon: Icons.favorite_border_rounded, label: 'Love language', value: profile.loveLanguage),
              const SizedBox(height: 14),
              _ProfileRow(icon: Icons.star_outline_rounded, label: 'Zodiac', value: profile.zodiac),
            ],
          ),
        ),
        const SizedBox(height: 4),
        ElevatedButton.icon(
          onPressed: onCompliment,
          icon: const Icon(Icons.auto_awesome_rounded),
          label: Text('Send ${profile.firstName} a compliment'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
        ),
        const SizedBox(height: 28),
      ],
    );
  }
}

class _ProfileSection extends StatelessWidget {
  const _ProfileSection({required this.title, required this.child});
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .035), blurRadius: 12, offset: const Offset(0, 5))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
        const SizedBox(height: 13),
        child,
      ]),
    ),
  );
}

class _PromptCard extends StatelessWidget {
  const _PromptCard({required this.prompt, required this.answer, required this.icon});
  final String prompt;
  final String answer;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE7F0),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 38,
          height: 38,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Icon(icon, size: 20, color: AppColors.accent),
        ),
        const SizedBox(height: 18),
        Text(prompt, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.w800)),
        const SizedBox(height: 7),
        Text(answer, style: const TextStyle(fontSize: 19, height: 1.35, fontWeight: FontWeight.w700)),
      ]),
    ),
  );
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(children: [
    Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(color: Color(0xFFF8F1F4), shape: BoxShape.circle),
      child: Icon(icon, size: 19, color: AppColors.accent),
    ),
    const SizedBox(width: 11),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
      const SizedBox(height: 2),
      Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
    ])),
  ]);
}

class _InterestPill extends StatelessWidget {
  const _InterestPill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
    decoration: BoxDecoration(color: const Color(0xFFFFEFF6), borderRadius: BorderRadius.circular(18)),
    child: Text(label, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.w700)),
  );
}

class _HomeTopBar extends StatelessWidget {
  const _HomeTopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const _IconCard(icon: Icons.menu),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.accentSoft.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text('Daily 25', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            ],
          ),
        ),
        Row(
          children: [
            _IconCard(icon: Icons.flash_on),
            SizedBox(width: 10),
            _IconCard(icon: Icons.filter_alt_outlined),
            SizedBox(width: 10),
            _IconCard(
              icon: Icons.notifications_none,
              badge: true,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsPage())),
            ),
          ],
        ),
      ],
    );
  }
}

class _IconCard extends StatelessWidget {
  const _IconCard({required this.icon, this.badge = false, this.onTap});

  final IconData icon;
  final bool badge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4)),
              ],
            ),
            child: Icon(icon, color: AppColors.textPrimary, size: 22),
          ),
          if (badge)
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              ),
            ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}
