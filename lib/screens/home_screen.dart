import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';
import 'quest_details_screen.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    // Find the primary featured quest (active and incomplete)
    final featuredQuest = state.quests.firstWhere(
      (q) => !q.isCompleted,
      orElse: () => state.quests.first,
    );

    return Scaffold(
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                _buildHeader(state),
                const SizedBox(height: 24),

                // Continue your quest card (visually dominant)
                _buildFeaturedQuestCard(context, featuredQuest),
                const SizedBox(height: 28),

                // Progress dashboard
                _buildProgressDashboard(state),
                const SizedBox(height: 28),

                // Nearby Quests header & list
                _buildSectionHeader("Nearby Quests", () => onNavigate(2)),
                const SizedBox(height: 12),
                _buildNearbyQuests(context, state),
                const SizedBox(height: 28),

                // Friends Activity section
                _buildSectionHeader("Friends are Exploring", null),
                const SizedBox(height: 12),
                _buildFriendsActivity(state),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppState state) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Good evening, ${state.userName}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.darkPlum,
                  ),
                ),
                const SizedBox(width: 6),
                const Text("👋", style: TextStyle(fontSize: 22)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 14, color: CafeQuestTheme.rose),
                const SizedBox(width: 4),
                Text(
                  state.userLocation,
                  style: TextStyle(
                    fontSize: 14,
                    color: CafeQuestTheme.rose.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: CafeQuestTheme.peach, width: 2),
          ),
          child: const CircleAvatar(
            radius: 24,
            backgroundColor: CafeQuestTheme.cream,
            backgroundImage: NetworkImage("https://api.dicebear.com/7.x/initials/png?seed=Isha"),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedQuestCard(BuildContext context, Quest quest) {
    final progressVal = quest.visitedCafeIds.length / quest.targetCafesCount;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [CafeQuestTheme.darkPlum, CafeQuestTheme.berry],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: CafeQuestTheme.darkPlum.withOpacity(0.3),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: CafeQuestTheme.salmon.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: CafeQuestTheme.peach.withOpacity(0.3)),
                ),
                child: const Row(
                  children: [
                    Text("🔥", style: TextStyle(fontSize: 14)),
                    SizedBox(width: 4),
                    Text(
                      "ACTIVE QUEST",
                      style: TextStyle(
                        color: CafeQuestTheme.cream,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "${quest.visitedCafeIds.length}/${quest.targetCafesCount} Cafes",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            quest.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            quest.description,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progressVal,
              backgroundColor: Colors.white.withOpacity(0.15),
              valueColor: const AlwaysStoppedAnimation<Color>(CafeQuestTheme.cream),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Reward: +${quest.rewardXp} XP",
                style: const TextStyle(
                  color: CafeQuestTheme.cream,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => QuestDetailsScreen(quest: quest),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: CafeQuestTheme.darkPlum,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                child: const Row(
                  children: [
                    Text("Continue Quest", style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward_rounded, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDashboard(AppState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: CafeQuestTheme.cream.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Text("🏆", style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Level ${state.userLevel} · ${state.userLevelName}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: CafeQuestTheme.darkPlum,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "${state.userXp} XP total",
                      style: TextStyle(
                        fontSize: 13,
                        color: CafeQuestTheme.rose.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFF3E5DE)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(state.checkIns.length.toString(), "Cafes Visited"),
              _buildStatItem(state.quests.where((q) => q.isCompleted).length.toString(), "Quests Done"),
              _buildStatItem(state.unlockedBadgeIds.length.toString(), "Badges"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: CafeQuestTheme.darkPlum,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: CafeQuestTheme.rose.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback? onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: CafeQuestTheme.darkPlum,
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: const Text(
              "See all",
              style: TextStyle(
                color: CafeQuestTheme.rose,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildNearbyQuests(BuildContext context, AppState state) {
    final availableQuests = state.quests;

    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: availableQuests.length,
        itemBuilder: (context, index) {
          final q = availableQuests[index];
          final completed = q.isCompleted;
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QuestDetailsScreen(quest: q)),
              );
            },
            child: Container(
              width: 250,
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.all(16),
              decoration: CafeQuestTheme.premiumCardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          q.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: CafeQuestTheme.darkPlum,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (completed)
                        const Icon(Icons.check_circle, color: Colors.green, size: 18)
                      else
                        Text(
                          "${q.visitedCafeIds.length}/${q.targetCafesCount}",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: CafeQuestTheme.rose.withOpacity(0.8),
                          ),
                        ),
                    ],
                  ),
                  Text(
                    q.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: CafeQuestTheme.rose.withOpacity(0.7),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        completed ? "Completed 🎉" : "+${q.rewardXp} XP",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: completed ? Colors.green : CafeQuestTheme.salmon,
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: CafeQuestTheme.peach),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFriendsActivity(AppState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: state.friendActivities.length,
        separatorBuilder: (context, index) => const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Divider(height: 1, color: Color(0xFFF3E5DE)),
        ),
        itemBuilder: (context, index) {
          final act = state.friendActivities[index];
          return Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(act.avatarUrl),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(color: CafeQuestTheme.onBackground, fontSize: 13),
                        children: [
                          TextSpan(
                            text: act.friendName,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
                          ),
                          const TextSpan(text: " "),
                          TextSpan(text: act.actionText),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      act.timeAgo,
                      style: TextStyle(
                        fontSize: 11,
                        color: CafeQuestTheme.rose.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
