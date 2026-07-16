import 'package:flutter/material.dart';

import 'package:first/core/app_colors.dart';

class ComplimentComposerSheet extends StatefulWidget {
  const ComplimentComposerSheet({super.key, required this.onBrowseIdeas, required this.onSent});

  final Future<String?> Function() onBrowseIdeas;
  final ValueChanged<String> onSent;

  @override
  State<ComplimentComposerSheet> createState() => _ComplimentComposerSheetState();
}

class _ComplimentComposerSheetState extends State<ComplimentComposerSheet> {
  final _controller = TextEditingController();
  bool _roseSelected = true;
  bool _giftSelected = false;
  bool _liked = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() => setState(() {});

  @override
  void dispose() {
    _controller
      ..removeListener(_onTextChanged)
      ..dispose();
    super.dispose();
  }

  Future<void> _browseIdeas() async {
    final idea = await widget.onBrowseIdeas();
    if (!mounted || idea == null) return;
    _controller.value = TextEditingValue(text: idea, selection: TextSelection.collapsed(offset: idea.length));
  }

  void _send() {
    final message = _controller.text.trim();
    if (message.isEmpty) return;
    Navigator.of(context).pop();
    widget.onSent(message);
  }

  @override
  Widget build(BuildContext context) {
    final canSend = _controller.text.trim().isNotEmpty;
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFFFCFA),
          borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 48, height: 5, decoration: BoxDecoration(color: const Color(0xFFD9D7D5), borderRadius: BorderRadius.circular(10)))),
          const SizedBox(height: 23),
          const Text('COMPLIMENTING', style: TextStyle(color: Color(0xFF827C7E), letterSpacing: 1.45, fontSize: 12, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('Prompt', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.textPrimary)),
          const SizedBox(height: 19),
          const Row(children: [
            _BalanceLabel(icon: Icons.chat_bubble_outline_rounded, label: '3 comments'),
            SizedBox(width: 18),
            _BalanceLabel(icon: Icons.local_florist_rounded, label: '2 roses'),
            SizedBox(width: 18),
            _BalanceLabel(icon: Icons.monetization_on_rounded, label: '5,258 balance'),
          ]),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE6E2E0))),
            child: TextField(
              controller: _controller,
              minLines: 3,
              maxLines: 3,
              maxLength: 140,
              style: const TextStyle(fontSize: 16, color: AppColors.textPrimary),
              decoration: InputDecoration(
                counterText: '',
                hintText: 'Write a sweet compliment...',
                hintStyle: const TextStyle(color: Color(0xFFAAA5A5), fontSize: 16),
                filled: false,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.fromLTRB(18, 16, 12, 16),
                suffixIcon: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 70, 0, 8),
                  child: OutlinedButton.icon(
                    onPressed: _browseIdeas,
                    icon: const Text('💡', style: TextStyle(fontSize: 14)),
                    label: const Text('Try', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      side: const BorderSide(color: Color(0xFFF0C7D6)),
                      shape: const StadiumBorder(),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 13),
          Row(children: [
            Expanded(child: _ChoiceButton(label: '🌹  Rose', selected: _roseSelected, onTap: () => setState(() { _roseSelected = true; _giftSelected = false; }))),
            const SizedBox(width: 12),
            Expanded(child: _ChoiceButton(label: '🎁  Select Gift', selected: _giftSelected, onTap: () => setState(() { _giftSelected = true; _roseSelected = false; }))),
          ]),
          Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.only(top: 5), child: Text('${_controller.text.length}/140', style: const TextStyle(color: Color(0xFF858082), fontSize: 13)))),
          const SizedBox(height: 12),
          Row(children: [
            InkWell(
              onTap: () => setState(() => _liked = !_liked),
              borderRadius: BorderRadius.circular(17),
              child: Container(
                width: 94,
                height: 61,
                decoration: BoxDecoration(color: _liked ? const Color(0xFFFFE9F0) : Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFC8396B), width: 1.8)),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(_liked ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFC8396B), size: 22), const SizedBox(height: 2), const Text('Like', style: TextStyle(color: Color(0xFFC8396B), fontSize: 12, fontWeight: FontWeight.w800))]),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: SizedBox(
                height: 61,
                child: ElevatedButton(
                  onPressed: canSend ? _send : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDF4779),
                    disabledBackgroundColor: const Color(0xFFE8BDCE),
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
                  ),
                  child: const Text('Send Compliment', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                ),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _BalanceLabel extends StatelessWidget {
  const _BalanceLabel({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Flexible(child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 18, color: icon == Icons.monetization_on_rounded ? const Color(0xFFFFBA31) : const Color(0xFFC8396B)), const SizedBox(width: 5), Flexible(child: Text(label, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)))]));
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(22),
    child: Container(
      height: 51,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: selected ? const Color(0xFFC8396B) : const Color(0xFFE6E2E0), width: selected ? 1.7 : 1)),
      child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
    ),
  );
}
