import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';
import '../widgets/check_in_flow.dart';

class CafeDetailsScreen extends StatelessWidget {
  final Cafe cafe;

  const CafeDetailsScreen({super.key, required this.cafe});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    final isSaved = state.isCafeSaved(cafe.id);

    // Get the actual quests this cafe is part of
    final eligibleQuests = state.quests.where((q) => cafe.eligibleQuestIds.contains(q.id)).toList();

    return Scaffold(
      body: Stack(
        children: [
          // Scrollable details content
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Image with smooth top curve
                Hero(
                  tag: 'cafe_img_${cafe.id}',
                  child: Image.network(
                    cafe.imageUrl,
                    height: 320,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Rating & Name
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: CafeQuestTheme.cream.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  cafe.rating.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: CafeQuestTheme.darkPlum,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Text(
                            "📍 Bandra West",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: CafeQuestTheme.rose,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        cafe.name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: CafeQuestTheme.darkPlum,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cafe.location,
                        style: TextStyle(
                          fontSize: 14,
                          color: CafeQuestTheme.rose.withOpacity(0.8),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tags List
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: cafe.tags.map((tag) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.4)),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              fontSize: 12,
                              color: CafeQuestTheme.berry,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Description
                      const Text(
                        "About this Spot",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: CafeQuestTheme.darkPlum,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        cafe.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: CafeQuestTheme.onBackground,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Helps you complete quests
                      if (eligibleQuests.isNotEmpty) ...[
                        const Text(
                          "Helps you complete",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: CafeQuestTheme.darkPlum,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...eligibleQuests.map((quest) {
                          final completed = quest.isCompleted;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.25)),
                            ),
                            child: Row(
                              children: [
                                const Text("🗺️", style: TextStyle(fontSize: 16)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        quest.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: CafeQuestTheme.darkPlum,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        completed
                                            ? "Completed! 🎉"
                                            : "Progress: ${quest.visitedCafeIds.length}/${quest.targetCafesCount} cafes",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: completed ? Colors.green : CafeQuestTheme.rose,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (completed)
                                  const Icon(Icons.check_circle, color: Colors.green)
                                else
                                  const Icon(Icons.chevron_right_rounded, color: CafeQuestTheme.peach),
                              ],
                            ),
                          );
                        }).toList(),
                      ],

                      // Reviews List
                      const SizedBox(height: 28),
                      const Text(
                        "Reviews & Experiences",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: CafeQuestTheme.darkPlum,
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (cafe.reviews.isEmpty)
                        Text(
                          "No reviews yet. Be the first to check in and leave a review!",
                          style: TextStyle(fontSize: 13, color: CafeQuestTheme.rose.withOpacity(0.6)),
                        )
                      else
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: cafe.reviews.length,
                          itemBuilder: (context, index) {
                            final review = cafe.reviews[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundImage: NetworkImage(review.authorAvatar),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              review.authorName,
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: CafeQuestTheme.darkPlum),
                                            ),
                                            Text(
                                              review.date,
                                              style: TextStyle(fontSize: 10, color: CafeQuestTheme.rose.withOpacity(0.6)),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 2),
                                        Row(
                                          children: List.generate(5, (starIndex) {
                                            return Icon(
                                              Icons.star_rounded,
                                              color: starIndex < review.rating ? Colors.amber : Colors.grey.withOpacity(0.3),
                                              size: 12,
                                            );
                                          }),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          review.comment,
                                          style: const TextStyle(fontSize: 13, color: CafeQuestTheme.onBackground, height: 1.4),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Floating header buttons (Back & Save)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.9),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_rounded, color: CafeQuestTheme.darkPlum),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.9),
                  child: IconButton(
                    icon: Icon(
                      isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      color: isSaved ? CafeQuestTheme.rose : CafeQuestTheme.darkPlum,
                    ),
                    onPressed: () => state.toggleSaveCafe(cafe.id),
                  ),
                ),
              ],
            ),
          ),

          // Bottom CTA Banner
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: CafeQuestTheme.darkPlum.withOpacity(0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -6),
                  ),
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (context) => CheckInFlowSheet(cafe: cafe),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CafeQuestTheme.darkPlum,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_outline_rounded, size: 20),
                          SizedBox(width: 8),
                          Text(
                            "Check In here",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
