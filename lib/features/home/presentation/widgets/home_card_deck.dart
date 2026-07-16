import 'package:flutter/material.dart';

import '../../domain/entities/user_profile.dart';
import 'home_profile_card.dart';

class HomeCardDeck extends StatefulWidget {
  const HomeCardDeck({
    super.key,
    required this.profiles,
    required this.onSwipe,
    required this.onTapProfile,
  });

  final List<UserProfile> profiles;
  final ValueChanged<bool> onSwipe;
  final ValueChanged<UserProfile> onTapProfile;

  @override
  State<HomeCardDeck> createState() => _HomeCardDeckState();
}

class _HomeCardDeckState extends State<HomeCardDeck>
    with SingleTickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;
  bool get _isPositive => _dragOffset.dx > 0;
  late AnimationController _animationController;
  Animation<Offset>? _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _dragOffset += details.delta;
      _isDragging = true;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    final threshold = 120;
    if (_dragOffset.dx.abs() > threshold) {
      final target = Offset(_dragOffset.dx.sign * 1000, _dragOffset.dy);
      _animation =
          Tween<Offset>(begin: _dragOffset, end: target).animate(
              CurvedAnimation(
                parent: _animationController,
                curve: Curves.easeOutQuart,
              ),
            )
            ..addListener(() {
              setState(() {
                _dragOffset = _animation!.value;
              });
            })
            ..addStatusListener((status) {
              if (status == AnimationStatus.completed) {
                widget.onSwipe(_isPositive);
                _reset();
              }
            });
      _animationController.forward(from: 0);
      return;
    }

    _animation =
        Tween<Offset>(begin: _dragOffset, end: Offset.zero).animate(
            CurvedAnimation(
              parent: _animationController,
              curve: Curves.easeOutCubic,
            ),
          )
          ..addListener(() {
            setState(() {
              _dragOffset = _animation!.value;
            });
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _reset();
            }
          });
    _animationController.forward(from: 0);
  }

  void _reset() {
    setState(() {
      _dragOffset = Offset.zero;
      _isDragging = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.profiles.isEmpty) {
      return SizedBox(
        height: 540,
        child: Center(
          child: Text(
            'No profiles to display',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    final stackProfiles = widget.profiles.take(3).toList().reversed.toList();
    return SizedBox(
      // Match the card's full image height so the feed can continue below it
      // instead of clipping the profile summary before vertical scrolling.
      height: 580,
      child: Stack(
        clipBehavior: Clip.none,
        children: stackProfiles.asMap().entries.map((entry) {
          final index = entry.key;
          final profile = entry.value;
          final isTop = index == stackProfiles.length - 1;
          final positionOffset = Offset(0, index * 12.0);
          final scale = 1.0 - index * 0.04;
          return Positioned(
            left: positionOffset.dx,
            top: positionOffset.dy,
            right: positionOffset.dx,
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.topCenter,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 220),
                opacity: 1.0,
                child: Transform.translate(
                  offset: isTop ? _dragOffset : Offset.zero,
                  child: Transform.rotate(
                    angle: isTop ? _dragOffset.dx / 400 : 0,
                    child: GestureDetector(
                      onTap: isTop ? () => widget.onTapProfile(profile) : null,
                      onPanUpdate: isTop ? _onPanUpdate : null,
                      onPanEnd: isTop ? _onPanEnd : null,
                      child: Stack(
                        children: [
                          HomeProfileCard(
                            profile: profile,
                            onTap: () => widget.onTapProfile(profile),
                          ),
                          if (isTop && _isDragging)
                            Positioned(
                              top: 30,
                              left: _isPositive ? 24 : null,
                              right: _isPositive ? null : 24,
                              child: Transform.rotate(
                                angle: _isPositive ? -0.4 : 0.4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _isPositive
                                        ? Colors.green.withValues(alpha: 0.9)
                                        : Colors.grey.withValues(alpha: 0.9),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(
                                    _isPositive ? 'LIKE' : 'PASS',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
