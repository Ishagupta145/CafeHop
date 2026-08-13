import 'package:flutter/material.dart' hide Badge;
import '../theme.dart';
import '../models.dart';

class CheckInSuccessDialog extends StatefulWidget {
  final Quest completedQuest;
  final Badge? unlockedBadge;
  final Cafe checkedCafe;
  final VoidCallback onExploreNext;

  const CheckInSuccessDialog({
    super.key,
    required this.completedQuest,
    this.unlockedBadge,
    required this.checkedCafe,
    required this.onExploreNext,
  });

  @override
  State<CheckInSuccessDialog> createState() => _CheckInSuccessDialogState();
}

class _CheckInSuccessDialogState extends State<CheckInSuccessDialog> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // If it completed the quest, animate from 2/3 (0.66) to 3/3 (1.0)
    // If it's a general check-in, animate a generic scale or progress
    double startVal = 0.66;
    double endVal = 1.0;

    _progressAnim = Tween<double>(begin: startVal, end: endVal).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOutCubic),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final questCompleted = widget.completedQuest.id != "none";

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: CafeQuestTheme.darkPlum.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success Icon
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 48),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              "Check-in Successful!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: CafeQuestTheme.darkPlum,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "You checked in at ${widget.checkedCafe.name}",
              style: TextStyle(
                fontSize: 13,
                color: CafeQuestTheme.rose.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            // XP Rewards info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: CafeQuestTheme.cream.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("⚡", style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    "+100 XP (Visit)${questCompleted ? ' +${widget.completedQuest.rewardXp} XP (Quest Completed!)' : ''}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: CafeQuestTheme.berry,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Animated Quest Progress / Completion
            if (questCompleted) ...[
              const Divider(height: 1, color: Color(0xFFF3E5DE)),
              const SizedBox(height: 16),
              const Text(
                "Quest Completed 🎉",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: CafeQuestTheme.darkPlum,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.completedQuest.name,
                style: TextStyle(fontSize: 13, color: CafeQuestTheme.rose.withOpacity(0.8)),
              ),
              const SizedBox(height: 12),
              AnimatedBuilder(
                animation: _progressAnim,
                builder: (context, child) {
                  return Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: _progressAnim.value,
                          backgroundColor: CafeQuestTheme.cream.withOpacity(0.2),
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "${(_progressAnim.value * widget.completedQuest.targetCafesCount).round()} / ${widget.completedQuest.targetCafesCount} Cafes completed",
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
            ],

            // Badge Unlock panel
            if (widget.unlockedBadge != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [CafeQuestTheme.berry, CafeQuestTheme.rose],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Text(widget.unlockedBadge!.iconEmoji, style: const TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "NEW BADGE UNLOCKED!",
                            style: TextStyle(
                              color: CafeQuestTheme.cream,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            widget.unlockedBadge!.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],

            // Next Recommendation section
            const Divider(height: 1, color: Color(0xFFF3E5DE)),
            const SizedBox(height: 16),
            const Text(
              "One more cafe to complete your next quest!",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: CafeQuestTheme.rose),
            ),
            const SizedBox(height: 8),
            const Text(
              "Recommended next: Blue Tokai — Bandra",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
            ),
            const SizedBox(height: 20),

            // Actions
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Back to Home", style: TextStyle(color: CafeQuestTheme.rose)),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      widget.onExploreNext();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CafeQuestTheme.darkPlum,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Explore Next", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
