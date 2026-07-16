import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';

class ComplimentIdeasPage extends StatefulWidget {
  const ComplimentIdeasPage({super.key});

  @override
  State<ComplimentIdeasPage> createState() => _ComplimentIdeasPageState();
}

class _ComplimentIdeasPageState extends State<ComplimentIdeasPage> {
  final List<String> categories = ['Sweet', 'Playful', 'Admiring', 'Flirty'];
  String selectedCategory = 'Sweet';
  final Map<String, List<String>> ideas = {
    'Sweet': ['Your smile brightens my day.', 'You have a beautiful energy.', 'I love how genuine you feel.'],
    'Playful': ['You must be a magician—you just made my day.', 'Is it hot in here or is it just your profile?', 'Too cute to handle.'],
    'Admiring': ['You have a stunning confidence.', 'Your style is unmatched.', 'You are the kind of person someone remembers.'],
    'Flirty': ['Can I steal you for a coffee?', 'I’m not a photographer, but I can picture us together.', 'You just made my heart skip a beat.'],
  };
  String? selectedIdea;

  @override
  Widget build(BuildContext context) {
    final currentIdeas = ideas[selectedCategory] ?? [];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compliment Ideas'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Column(
          children: [
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = category == selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() {
                      selectedCategory = category;
                      selectedIdea = null;
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.accent : Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: AppColors.accentSoft.withValues(alpha: 0.35)),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: currentIdeas.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final idea = currentIdeas[index];
                  final isSelected = idea == selectedIdea;
                  return GestureDetector(
                    onTap: () => setState(() {
                      selectedIdea = idea;
                    }),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.accent.withValues(alpha: 0.12) : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: isSelected ? AppColors.accent : const Color(0xFFE8E8E8)),
                      ),
                      child: Row(
                        children: [
                          Expanded(child: Text(idea, style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w600))),
                          if (isSelected)
                            const Icon(Icons.check_circle, color: AppColors.accent),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            if (selectedIdea != null)
              Padding(
                padding: const EdgeInsets.only(top: 18),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    minimumSize: const Size.fromHeight(56),
                  ),
                  child: const Text('Use this compliment', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
