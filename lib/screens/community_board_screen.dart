import 'package:flutter/material.dart' hide Badge;
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';

class CommunityBoardScreen extends StatelessWidget {
  const CommunityBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    return Scaffold(
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Community Board",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: CafeQuestTheme.darkPlum,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Suggest cafes matching people's vibes & earn rewards!",
                      style: TextStyle(
                        fontSize: 13,
                        color: CafeQuestTheme.rose.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),

              // Booking streak promo reward card
              _buildBookingStreakPromo(state),

              // Requests List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  itemCount: state.vibeRequests.length,
                  itemBuilder: (context, index) {
                    final req = state.vibeRequests[index];
                    return _buildRequestCard(context, state, req);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAskDialog(context, state),
        backgroundColor: CafeQuestTheme.darkPlum,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.edit_note_rounded),
        label: const Text("Ask Vibe", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildBookingStreakPromo(AppState state) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [CafeQuestTheme.berry, CafeQuestTheme.rose],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Text("🎁", style: TextStyle(fontSize: 32)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Booking Reward Streak!",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 2),
                Text(
                  "Visit 3 spots from the app to unlock a FREE coffee coupon.",
                  style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 11),
                ),
                const SizedBox(height: 8),
                // Tiny custom progress indicators
                Row(
                  children: List.generate(3, (index) {
                    final isDone = index < (state.checkIns.length % 3);
                    return Container(
                      width: 32,
                      height: 6,
                      margin: const EdgeInsets.only(right: 6),
                      decoration: BoxDecoration(
                        color: isDone ? CafeQuestTheme.cream : Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestCard(BuildContext context, AppState state, VibeRequest req) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header of card (User avatar & info)
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(req.requesterAvatar),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      req.requesterName,
                      style: const TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      "Looking for recommendations",
                      style: TextStyle(fontSize: 11, color: CafeQuestTheme.rose.withOpacity(0.6)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Request text
          Text(
            req.description,
            style: const TextStyle(
              fontSize: 14,
              color: CafeQuestTheme.onBackground,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),

          // Tags list requested
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: req.tags.map((tag) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: CafeQuestTheme.cream.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "#$tag",
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: CafeQuestTheme.berry,
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFF3E5DE)),
          const SizedBox(height: 16),

          // Suggestion Action Area
          _buildActionArea(context, state, req),
        ],
      ),
    );
  }

  Widget _buildActionArea(BuildContext context, AppState state, VibeRequest req) {
    if (req.suggestedCafeId == null) {
      // Prompt user to suggest a spot
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _showSuggestDialog(context, state, req),
          style: ElevatedButton.styleFrom(
            backgroundColor: CafeQuestTheme.darkPlum,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Suggest Cafe", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              SizedBox(width: 6),
              Icon(Icons.arrow_forward_rounded, size: 16),
            ],
          ),
        ),
      );
    }

    if (!req.isVisited) {
      // Suggestion made, pending simulated visit
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: CafeQuestTheme.cream.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2, color: CafeQuestTheme.rose),
            ),
            const SizedBox(width: 10),
            Text(
              "${req.requesterName} is checking out ${req.suggestedCafeName}...",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: CafeQuestTheme.berry,
              ),
            ),
          ],
        ),
      );
    }

    // Requester visited! Reward claimed!
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Text("🎉", style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${req.requesterName} visited ${req.suggestedCafeName}!",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const Text(
                  "+150 XP Referrer Reward added!",
                  style: TextStyle(fontSize: 10, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showSuggestDialog(BuildContext context, AppState state, VibeRequest req) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Select Cafe suggestion", style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: state.cafes.length,
            itemBuilder: (context, index) {
              final cafe = state.cafes[index];
              return ListTile(
                title: Text(cafe.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(cafe.tags.join(" · "), maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: CafeQuestTheme.peach),
                onTap: () {
                  Navigator.pop(context);
                  state.suggestCafe(req.id, cafe.id);
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAskDialog(BuildContext context, AppState state) {
    final textController = TextEditingController();
    final List<String> tagOptions = ["Brunch", "Aesthetic", "Specialty Coffee", "Outdoor Seating", "Great for work", "Open Late"];
    final Set<String> selectedTags = {};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey.withOpacity(0.3), borderRadius: BorderRadius.circular(10))),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Ask the Cafehop Community",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Describe the exact vibe you need. People will suggest the perfect cafes!",
                    style: TextStyle(fontSize: 13, color: CafeQuestTheme.rose.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      hintText: "E.g., Looking for a cute date spot in Bandra West with great desserts! 🍰✨",
                      hintStyle: TextStyle(color: CafeQuestTheme.rose.withOpacity(0.4), fontSize: 13),
                      filled: true,
                      fillColor: CafeQuestTheme.cream.withOpacity(0.1),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: CafeQuestTheme.peach.withOpacity(0.3))),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: CafeQuestTheme.peach.withOpacity(0.3))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: CafeQuestTheme.darkPlum)),
                    ),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),
                  const Text("Select Vibe Tags", style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: tagOptions.map((tag) {
                      final isSel = selectedTags.contains(tag);
                      return FilterChip(
                        label: Text(tag, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: isSel ? Colors.white : CafeQuestTheme.darkPlum)),
                        selected: isSel,
                        selectedColor: CafeQuestTheme.darkPlum,
                        backgroundColor: CafeQuestTheme.cream.withOpacity(0.1),
                        checkmarkColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: isSel ? Colors.transparent : CafeQuestTheme.peach.withOpacity(0.3))),
                        onSelected: (selected) {
                          setModalState(() {
                            if (selected) {
                              selectedTags.add(tag);
                            } else {
                              selectedTags.remove(tag);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      if (textController.text.trim().isNotEmpty) {
                        state.addVibeRequest(textController.text, selectedTags.toList());
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CafeQuestTheme.darkPlum,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text("Post Query", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
