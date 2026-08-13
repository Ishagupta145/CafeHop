import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';
import 'cafe_details_screen.dart';

class QuestDetailsScreen extends StatelessWidget {
  final Quest quest;

  const QuestDetailsScreen({super.key, required this.quest});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);
    // Find the current live state of this quest in case it has been updated
    final liveQuest = state.quests.firstWhere((q) => q.id == quest.id, orElse: () => quest);
    final completed = liveQuest.isCompleted;

    // Find the cafes that count towards this quest
    final eligibleCafes = state.cafes.where((c) => c.eligibleQuestIds.contains(quest.id)).toList();

    // Reward badge
    final rewardBadge = state.badges.firstWhere((b) => b.id == liveQuest.rewardBadgeId, orElse: () => state.badges.first);

    // Friend participants (mock)
    final participants = state.questParticipants[quest.id] ?? ["Isha"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Quest Details", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Quest Header Panel
              _buildQuestHeader(liveQuest),
              const SizedBox(height: 24),

              // Checklist Section
              const Text(
                "Cafes Checklist",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CafeQuestTheme.darkPlum,
                ),
              ),
              const SizedBox(height: 12),
              _buildChecklist(context, state, liveQuest, eligibleCafes),
              const SizedBox(height: 24),

              // Reward Panel
              _buildRewardPanel(liveQuest, rewardBadge),
              const SizedBox(height: 24),

              // Social Co-op Quest panel (mock community feature)
              _buildCommunitySection(state, liveQuest, participants),
              const SizedBox(height: 100), // Spacing for CTA
            ],
          ),
        ),
      ),
      bottomSheet: completed
          ? null
          : Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: ElevatedButton(
                onPressed: () {
                  // Find first incomplete cafe in this quest and open details
                  final nextCafe = eligibleCafes.firstWhere(
                    (c) => !liveQuest.visitedCafeIds.contains(c.id),
                    orElse: () => eligibleCafes.first,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CafeDetailsScreen(cafe: nextCafe),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: CafeQuestTheme.darkPlum,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Find Next Cafe", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(Icons.search_rounded, size: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildQuestHeader(Quest q) {
    final progressVal = q.visitedCafeIds.length / q.targetCafesCount;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                q.isCompleted ? "Completed 🎉" : "Active Quest",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: q.isCompleted ? Colors.green : CafeQuestTheme.rose,
                ),
              ),
              Text(
                "${q.visitedCafeIds.length}/${q.targetCafesCount} Cafes",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: CafeQuestTheme.darkPlum,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            q.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: CafeQuestTheme.darkPlum,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            q.description,
            style: TextStyle(
              fontSize: 14,
              color: CafeQuestTheme.rose.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progressVal,
              backgroundColor: CafeQuestTheme.cream.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(CafeQuestTheme.salmon),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklist(BuildContext context, AppState state, Quest q, List<Cafe> eligibleCafes) {
    return Column(
      children: eligibleCafes.map((cafe) {
        final isVisited = q.visitedCafeIds.contains(cafe.id);

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: CafeQuestTheme.cream.withOpacity(0.25)),
          ),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CafeDetailsScreen(cafe: cafe),
                ),
              );
            },
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                cafe.imageUrl,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              cafe.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                decoration: isVisited ? TextDecoration.lineThrough : null,
                color: isVisited ? CafeQuestTheme.rose.withOpacity(0.5) : CafeQuestTheme.darkPlum,
              ),
            ),
            subtitle: Text(
              cafe.location,
              style: TextStyle(fontSize: 12, color: CafeQuestTheme.rose.withOpacity(0.7)),
            ),
            trailing: isVisited
                ? const Icon(Icons.check_circle_rounded, color: Colors.green)
                : const Icon(Icons.circle_outlined, color: CafeQuestTheme.peach),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRewardPanel(Quest q, Badge badge) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: CafeQuestTheme.cream.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quest Rewards",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: CafeQuestTheme.darkPlum,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text("⚡", style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(
                "+${q.rewardXp} XP",
                style: const TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.berry),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Text(badge.iconEmoji),
                    const SizedBox(width: 6),
                    Text(
                      badge.name,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: CafeQuestTheme.darkPlum,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommunitySection(AppState state, Quest q, List<String> participants) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Quest With Friends",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
          ),
          const SizedBox(height: 4),
          Text(
            "Earn progress together and unlock bonus rewards.",
            style: TextStyle(fontSize: 12, color: CafeQuestTheme.rose.withOpacity(0.7)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              ...participants.map((p) => Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Chip(
                  avatar: CircleAvatar(
                    child: Text(p[0].toUpperCase(), style: const TextStyle(fontSize: 10)),
                  ),
                  label: Text(p, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  backgroundColor: CafeQuestTheme.cream.withOpacity(0.15),
                  side: BorderSide.none,
                ),
              )),
              IconButton(
                icon: const Icon(Icons.add_circle_outline_rounded, color: CafeQuestTheme.rose),
                onPressed: () {
                  state.inviteFriendToQuest(q.id, "Ananya");
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
