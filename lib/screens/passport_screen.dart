import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';

class PassportScreen extends StatelessWidget {
  const PassportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    return Scaffold(
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const Text(
                  "Cafe Passport",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.darkPlum,
                  ),
                ),
                const SizedBox(height: 20),

                // Passport Card Profile
                _buildPassportProfileCard(state),
                const SizedBox(height: 20),

                // Influencer Rank Card
                _buildInfluencerRankCard(state),
                const SizedBox(height: 28),

                // Badges Section
                const Text(
                  "Collected Badges",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.darkPlum,
                  ),
                ),
                const SizedBox(height: 12),
                _buildBadgesGrid(state),
                const SizedBox(height: 28),

                // Visited Stamps Section
                const Text(
                  "Passport Stamps",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.darkPlum,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Every check-in stamps your passport",
                  style: TextStyle(
                    fontSize: 12,
                    color: CafeQuestTheme.rose.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 14),
                _buildPassportStamps(state),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPassportProfileCard(AppState state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: CafeQuestTheme.darkPlum,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: CafeQuestTheme.darkPlum.withOpacity(0.2),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: CafeQuestTheme.cream,
            backgroundImage: NetworkImage("https://api.dicebear.com/7.x/initials/png?seed=Isha"),
          ),
          const SizedBox(height: 16),
          Text(
            "${state.userName}'s Passport",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Level ${state.userLevel} · ${state.userLevelName}",
            style: const TextStyle(
              color: CafeQuestTheme.cream,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1, color: Colors.white24),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPassportStat("12", "Visited"),
              _buildPassportStat(
                state.quests.where((q) => q.isCompleted).length.toString(),
                "Quests",
              ),
              _buildPassportStat(state.unlockedBadgeIds.length.toString(), "Badges"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPassportStat(String val, String label) {
    return Column(
      children: [
        Text(
          val,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildBadgesGrid(AppState state) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: state.badges.length,
      itemBuilder: (context, index) {
        final badge = state.badges[index];
        final isUnlocked = state.unlockedBadgeIds.contains(badge.id);

        return Container(
          decoration: BoxDecoration(
            color: isUnlocked ? Colors.white : Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isUnlocked ? CafeQuestTheme.cream.withOpacity(0.3) : Colors.transparent,
            ),
            boxShadow: isUnlocked
                ? [
                    BoxShadow(
                      color: CafeQuestTheme.darkPlum.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                badge.iconEmoji,
                style: TextStyle(
                  fontSize: 28,
                  color: isUnlocked ? null : Colors.grey.withOpacity(0.5),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                badge.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isUnlocked ? CafeQuestTheme.darkPlum : Colors.grey.withOpacity(0.7),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPassportStamps(AppState state) {
    if (state.checkIns.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),
        decoration: CafeQuestTheme.premiumCardDecoration(),
        child: const Column(
          children: [
            Text("🗺️", style: TextStyle(fontSize: 32)),
            SizedBox(height: 12),
            Text(
              "Your cafe passport is waiting.",
              style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.1,
      ),
      itemCount: state.checkIns.length,
      itemBuilder: (context, index) {
        final checkIn = state.checkIns[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFAF2EE),
            shape: BoxShape.circle,
            border: Border.all(color: CafeQuestTheme.rose.withOpacity(0.4), width: 2, style: BorderStyle.solid),
            boxShadow: [
              BoxShadow(
                color: CafeQuestTheme.darkPlum.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("☕", style: TextStyle(fontSize: 20)),
              const SizedBox(height: 6),
              Text(
                checkIn.cafeName.split(' ')[0], // Short name
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: CafeQuestTheme.darkPlum,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                "${checkIn.date.day}/${checkIn.date.month}/${checkIn.date.year}",
                style: TextStyle(
                  fontSize: 10,
                  color: CafeQuestTheme.rose.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (starIndex) {
                  return Icon(
                    Icons.star_rounded,
                    color: starIndex < checkIn.rating ? Colors.amber : Colors.grey.withOpacity(0.3),
                    size: 10,
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfluencerRankCard(AppState state) {
    final progress = state.userInfluencerVisits / state.nextRankTarget;
    
    String rankEmoji = "🎖️";
    if (state.influencerRank == "Explorer") rankEmoji = "🛡️";
    if (state.influencerRank == "Cafe Hunter") rankEmoji = "⚔️";
    if (state.influencerRank == "Cafe Master") rankEmoji = "👑";
    if (state.influencerRank == "Cafe Legend") rankEmoji = "🔥";

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(rankEmoji, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${state.influencerRank} Rank",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: CafeQuestTheme.darkPlum,
                        ),
                      ),
                      Text(
                        "Influencer Tier Level",
                        style: TextStyle(
                          fontSize: 11,
                          color: CafeQuestTheme.rose.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: CafeQuestTheme.salmon.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "${state.userInfluencerVisits} referrals",
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.berry,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress > 1.0 ? 1.0 : progress,
              backgroundColor: CafeQuestTheme.cream.withOpacity(0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(CafeQuestTheme.salmon),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Level Progress",
                style: TextStyle(fontSize: 11, color: CafeQuestTheme.rose.withOpacity(0.7)),
              ),
              Text(
                "${state.userInfluencerVisits} / ${state.nextRankTarget} visits for next rank",
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
