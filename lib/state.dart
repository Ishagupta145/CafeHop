import 'package:flutter/material.dart' hide Badge;
import 'models.dart';

class AppState extends ChangeNotifier {
  // User Profile Data
  String userName = "Isha";
  String userLocation = "Exploring Mumbai";
  int userXp = 1240;
  int userInfluencerVisits = 4; // Starts at 4 (1 away from Explorer!)

  String get influencerRank {
    if (userInfluencerVisits < 5) return "Beginner";
    if (userInfluencerVisits < 10) return "Explorer";
    if (userInfluencerVisits < 30) return "Cafe Hunter";
    if (userInfluencerVisits < 50) return "Cafe Master";
    return "Cafe Legend";
  }

  int get nextRankTarget {
    if (userInfluencerVisits < 5) return 5;
    if (userInfluencerVisits < 10) return 10;
    if (userInfluencerVisits < 30) return 30;
    if (userInfluencerVisits < 50) return 50;
    return 100;
  }

  int get userLevel {
    if (userXp < 500) return 1; // Level 1 - Newbie
    if (userXp < 1000) return 2; // Level 2 - Cafe Regular
    if (userXp < 1500) return 3; // Level 3 - Cafe Hopper
    if (userXp < 2500) return 4; // Level 4 - Cafe Explorer
    return 5; // Level 5 - Cafe Connoisseur
  }

  String get userLevelName {
    switch (userLevel) {
      case 1:
        return "Newbie";
      case 2:
        return "Cafe Regular";
      case 3:
        return "Cafe Hopper";
      case 4:
        return "Cafe Explorer";
      case 5:
        default:
        return "Cafe Connoisseur";
    }
  }

  // Saved Cafe IDs
  final Set<String> _savedCafeIds = {};
  bool isCafeSaved(String id) => _savedCafeIds.contains(id);
  void toggleSaveCafe(String id) {
    if (_savedCafeIds.contains(id)) {
      _savedCafeIds.remove(id);
    } else {
      _savedCafeIds.add(id);
    }
    notifyListeners();
  }

  // Badges list
  List<Badge> badges = [
    Badge(id: "coffee_hunter", name: "Coffee Hunter", description: "Visit 5 specialty coffee cafes.", iconEmoji: "☕"),
    Badge(id: "night_owl", name: "Night Owl", description: "Visit 3 cafes after 6 PM.", iconEmoji: "🌙"),
    Badge(id: "aesthetic", name: "Aesthetic Explorer", description: "Visit 5 highly aesthetic cafes.", iconEmoji: "📸"),
    Badge(id: "weekend_warrior", name: "Weekend Warrior", description: "Complete a weekend cafe crawl.", iconEmoji: "🗺️"),
    Badge(id: "cafe_explorer", name: "Cafe Explorer", description: "Visit 15 different cafes.", iconEmoji: "🏆"),
  ];

  // User unlocked badges
  List<String> unlockedBadgeIds = ["coffee_hunter", "aesthetic"];

  // Cafes list
  List<Cafe> cafes = [
    Cafe(
      id: "blue_tokai",
      name: "Blue Tokai Coffee Roasters",
      location: "Bandra West, Mumbai",
      rating: 4.6,
      description: "Dedicated to sourcing and roasting the finest single-origin specialty coffees in India. A minimalistic, vibrant space perfect for workspace and great coffee.",
      tags: ["☕ Specialty Coffee", "🌿 Outdoor Seating", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800",
      eligibleQuestIds: ["weekend_crawl", "coffee_explorer"],
      reviews: [
        Review(authorName: "Rahul", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Rahul", rating: 5, comment: "Best flat white in Bandra!", date: "2 days ago"),
        Review(authorName: "Ananya", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Ananya", rating: 4, comment: "Cozy atmosphere but hard to find parking.", date: "5 days ago"),
      ],
    ),
    Cafe(
      id: "third_wave",
      name: "Third Wave Coffee",
      location: "Bandra West, Mumbai",
      rating: 4.5,
      description: "A popular spot featuring exceptional specialty coffees, artisanal sandwiches, and a warm atmosphere perfect for connecting with friends or reading a book.",
      tags: ["☕ Specialty Coffee", "🌿 Outdoor Seating", "📸 Instagrammable"],
      imageUrl: "https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=800",
      eligibleQuestIds: ["weekend_crawl", "coffee_explorer"],
      reviews: [
        Review(authorName: "Vikram", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Vikram", rating: 5, comment: "Amazing peppermint cold brew. Extremely spacious seating.", date: "1 day ago"),
      ],
    ),
    Cafe(
      id: "the_nutcracker",
      name: "The Nutcracker",
      location: "Bandra, Mumbai",
      rating: 4.4,
      description: "Well known for its cozy, vintage, warm aesthetic. Offers delicious brunches, egg dishes, desserts, and exceptional hot beverages in a charming setting.",
      tags: ["🍰 Brunch", "📸 Instagrammable", "🌿 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=800",
      eligibleQuestIds: ["weekend_crawl"],
      reviews: [
        Review(authorName: "Pooja", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Pooja", rating: 5, comment: "The Nutcracker buttermilk pancakes are fluffy and delicious!", date: "3 days ago"),
      ],
    ),
    Cafe(
      id: "subko",
      name: "Subko Coffee Roasters",
      location: "Bandra West, Mumbai",
      rating: 4.7,
      description: "A specialty coffee roastery and bakehouse hidden inside an old Goan-Portuguese style cottage. Known for its incredible sourdough croissants and experimental coffee.",
      tags: ["☕ Specialty Coffee", "🍰 Brunch", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=800",
      eligibleQuestIds: ["coffee_explorer"],
      reviews: [
        Review(authorName: "Karan", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Karan", rating: 5, comment: "Highly recommend the wood-fired pods and sourdough croissants!", date: "4 days ago"),
      ],
    ),
    Cafe(
      id: "nightingale",
      name: "Nightingale Cafe",
      location: "Colaba, Mumbai",
      rating: 4.3,
      description: "A gorgeous night café that stays open until midnight. Dim warm lighting, jazz music, and an amazing late-night menu.",
      tags: ["🌙 Open Late", "🎷 Jazz Vibe", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800",
      eligibleQuestIds: ["night_owl"],
      reviews: [
        Review(authorName: "Kabir", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Kabir", rating: 4, comment: "Love the jazz playlist here. Perfect for a late-night talk.", date: "1 week ago"),
      ],
    ),
    Cafe(
      id: "di_bella",
      name: "Coffee by Di Bella",
      location: "Juhu, Mumbai",
      rating: 4.3,
      description: "Renowned for its premium specialty coffee blends, loaded chocolate waffles, and gorgeous beachfront aesthetic.",
      tags: ["🍰 Brunch", "🌿 Outdoor Seating", "📸 Instagrammable"],
      imageUrl: "https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=800",
      eligibleQuestIds: ["weekend_crawl"],
      reviews: [
        Review(authorName: "Nikhil", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Nikhil", rating: 5, comment: "Loaded waffles are incredibly sweet and tasty!", date: "2 days ago"),
      ],
    ),
    Cafe(
      id: "starbucks_reserve",
      name: "Starbucks Reserve Roastery",
      location: "Fort, Mumbai",
      rating: 4.6,
      description: "An architectural marvel housing premium coffee brewing methods, custom roastery experiences, and vintage wood-carved interiors.",
      tags: ["☕ Specialty Coffee", "📸 Aesthetic", "🎷 Jazz Vibe"],
      imageUrl: "https://images.unsplash.com/photo-1521017432531-fbd92d768814?w=800",
      eligibleQuestIds: ["coffee_explorer"],
      reviews: [
        Review(authorName: "Aryan", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Aryan", rating: 5, comment: "Stunning environment and premium beans.", date: "6 days ago"),
      ],
    ),
    Cafe(
      id: "le15",
      name: "Le15 Cafe",
      location: "Colaba, Mumbai",
      rating: 4.5,
      description: "Chic French style café famous for its macarons, delicious hot chocolate, and cute pastel pink interiors.",
      tags: ["🍰 Brunch", "📸 Instagrammable", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1559925393-8be0ec4767c8?w=800",
      eligibleQuestIds: ["weekend_crawl"],
      reviews: [
        Review(authorName: "Anjali", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Anjali", rating: 4, comment: "Love the macarons and pastel themes.", date: "5 days ago"),
      ],
    ),
    Cafe(
      id: "kala_ghoda",
      name: "Kala Ghoda Cafe",
      location: "Fort, Mumbai",
      rating: 4.4,
      description: "A cozy neighborhood cafe inside an early 20th-century barn. Features local organic coffee, house-baked breads, and an indie art gallery vibe.",
      tags: ["☕ Specialty Coffee", "🍰 Brunch", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1453614512568-c4024d13c247?w=800",
      eligibleQuestIds: ["coffee_explorer"],
      reviews: [
        Review(authorName: "Meera", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Meera", rating: 5, comment: "Very quiet indie art atmosphere, perfect espresso.", date: "1 week ago"),
      ],
    ),
    Cafe(
      id: "yoga_house",
      name: "The Yoga House",
      location: "Bandra, Mumbai",
      rating: 4.2,
      description: "A wellness macrobiotic café in a gorgeous blue cottage. Quiet, serene garden seating serving organic teas and healthy brunch bowls.",
      tags: ["🌿 Outdoor Seating", "🍰 Brunch", "📸 Aesthetic"],
      imageUrl: "https://images.unsplash.com/photo-1498804103079-a6351b050096?w=800",
      eligibleQuestIds: ["night_owl"],
      reviews: [
        Review(authorName: "Shreya", authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Shreya", rating: 4, comment: "Serene garden setup, very refreshing organic juices.", date: "3 days ago"),
      ],
    ),
  ];

  // Quests list
  List<Quest> quests = [
    Quest(
      id: "weekend_crawl",
      name: "Weekend Cafe Crawl",
      description: "Visit 3 cafes this weekend.",
      targetCafesCount: 3,
      rewardXp: 300,
      rewardBadgeId: "weekend_warrior",
      visitedCafeIds: ["blue_tokai", "third_wave"], // Seeded: 2/3 complete
    ),
    Quest(
      id: "coffee_explorer",
      name: "Coffee Explorer",
      description: "Visit 5 cafes known for specialty coffee.",
      targetCafesCount: 5,
      rewardXp: 400,
      rewardBadgeId: "coffee_hunter",
      visitedCafeIds: ["blue_tokai", "third_wave", "subko"], // Seeded: 3/5 complete
    ),
    Quest(
      id: "night_owl",
      name: "Night Owl",
      description: "Visit 2 cafes after 6 PM.",
      targetCafesCount: 2,
      rewardXp: 250,
      rewardBadgeId: "night_owl",
      visitedCafeIds: [],
    ),
  ];

  // User check-ins
  List<CheckIn> checkIns = [
    CheckIn(
      id: "c1",
      cafeId: "blue_tokai",
      cafeName: "Blue Tokai Coffee Roasters",
      rating: 5,
      tags: ["Coffee", "Ambience", "Aesthetic"],
      comment: "Incredible flat white and carrot cake! Love the atmosphere here.",
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    CheckIn(
      id: "c2",
      cafeId: "third_wave",
      cafeName: "Third Wave Coffee",
      rating: 4,
      tags: ["Coffee", "Outdoor seating", "Great for work"],
      comment: "Super quiet workspace outside, perfect cold brew.",
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  // Friends Activity
  List<FriendActivity> friendActivities = [
    FriendActivity(
      id: "f1",
      friendName: "Rahul",
      actionText: "completed Coffee Explorer Quest",
      timeAgo: "2h ago",
      avatarUrl: "https://api.dicebear.com/7.x/initials/png?seed=Rahul",
    ),
    FriendActivity(
      id: "f2",
      friendName: "Ananya",
      actionText: "checked in at Blue Tokai Coffee Roasters",
      timeAgo: "4h ago",
      avatarUrl: "https://api.dicebear.com/7.x/initials/png?seed=Ananya",
    ),
  ];

  // Quest shared friends list for mock community invitation
  Map<String, List<String>> questParticipants = {
    "weekend_crawl": ["Isha", "Rahul"],
  };

  // Callback to trigger overlay animation in the UI
  Function(Quest completedQuest, Badge? unlockedBadge, Cafe checkedCafe)? onCheckInSuccess;

  // Perform Check In
  String? checkInCafe(String cafeId, double rating, List<String> selectedTags, String comment) {
    // 1. Check for duplicate check-in (already checked in recently / today)
    // For safety, allow checking in but check if it already counts for quest progression.
    final Cafe cafe = cafes.firstWhere((c) => c.id == cafeId);

    // Create the check-in object
    final checkIn = CheckIn(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      cafeId: cafeId,
      cafeName: cafe.name,
      rating: rating,
      tags: selectedTags,
      comment: comment,
      date: DateTime.now(),
    );

    // Create a new Review object and add to the cafe's list dynamically
    final newReview = Review(
      authorName: userName,
      authorAvatar: "https://api.dicebear.com/7.x/initials/png?seed=$userName",
      rating: rating,
      comment: comment.trim().isNotEmpty ? comment : "Checked in! Excellent experience.",
      date: "Just now",
    );
    cafe.reviews.insert(0, newReview);

    checkIns.insert(0, checkIn);
    userXp += 100; // Check-in reward

    Quest? completedQuest;
    Badge? unlockedBadge;

    // Update eligible quests
    for (int i = 0; i < quests.length; i++) {
      final quest = quests[i];
      if (cafe.eligibleQuestIds.contains(quest.id) && !quest.isCompleted) {
        if (!quest.visitedCafeIds.contains(cafeId)) {
          final updatedVisited = List<String>.from(quest.visitedCafeIds)..add(cafeId);
          bool isNowCompleted = updatedVisited.length >= quest.targetCafesCount;

          quests[i] = quest.copyWith(
            visitedCafeIds: updatedVisited,
            isCompleted: isNowCompleted,
          );

          if (isNowCompleted) {
            completedQuest = quests[i];
            userXp += quest.rewardXp;
            // Unlock badge
            if (!unlockedBadgeIds.contains(quest.rewardBadgeId)) {
              unlockedBadgeIds.add(quest.rewardBadgeId);
              unlockedBadge = badges.firstWhere((b) => b.id == quest.rewardBadgeId);
            }
          }
        }
      }
    }

    notifyListeners();

    // Trigger overlay callback
    if (onCheckInSuccess != null) {
      onCheckInSuccess!(completedQuest ?? Quest(
        id: "none",
        name: "",
        description: "",
        targetCafesCount: 0,
        rewardXp: 0,
        rewardBadgeId: "",
        visitedCafeIds: [],
      ), unlockedBadge, cafe);
    }

    return completedQuest?.name;
  }

  // Invite friend to a quest
  void inviteFriendToQuest(String questId, String friendName) {
    if (questParticipants[questId] == null) {
      questParticipants[questId] = ["Isha"];
    }
    if (!questParticipants[questId]!.contains(friendName)) {
      questParticipants[questId]!.add(friendName);
      notifyListeners();
    }
  }

  // Community Vibe Board requests
  List<VibeRequest> vibeRequests = [
    VibeRequest(
      id: "r1",
      requesterName: "Rahul",
      requesterAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Rahul",
      description: "Looking for a specialty coffee spot with a quiet outdoor space to work on my laptop this afternoon! 💻☕",
      tags: ["Specialty Coffee", "Outdoor Seating", "Great for work"],
    ),
    VibeRequest(
      id: "r2",
      requesterName: "Ananya",
      requesterAvatar: "https://api.dicebear.com/7.x/initials/png?seed=Ananya",
      description: "Guys! Suggest a highly aesthetic brunch café for a group photo shoot with friends this weekend! 📸🌿🥞",
      tags: ["Brunch", "Aesthetic", "Instagrammable"],
    ),
  ];

  // Suggest a cafe for a query
  void suggestCafe(String requestId, String cafeId) {
    final reqIndex = vibeRequests.indexWhere((r) => r.id == requestId);
    if (reqIndex != -1) {
      final cafe = cafes.firstWhere((c) => c.id == cafeId);
      vibeRequests[reqIndex] = vibeRequests[reqIndex].copyWith(
        suggestedCafeId: cafeId,
        suggestedCafeName: cafe.name,
      );
      notifyListeners();

      // Simulate the requester visiting and rewarding you after 1.5 seconds!
      Future.delayed(const Duration(milliseconds: 1500), () {
        vibeRequests[reqIndex] = vibeRequests[reqIndex].copyWith(isVisited: true);
        userInfluencerVisits += 1;
        userXp += 150; // Reward for successful referral
        notifyListeners();
      });
    }
  }

  // Create your own vibe query
  void addVibeRequest(String description, List<String> selectedTags) {
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    final newRequest = VibeRequest(
      id: newId,
      requesterName: userName,
      requesterAvatar: "https://api.dicebear.com/7.x/initials/png?seed=$userName",
      description: description,
      tags: selectedTags,
    );
    vibeRequests.insert(0, newRequest);
    notifyListeners();

    // Simulate Rahul/Ananya suggesting a cafe to your post after 2.5 seconds!
    Future.delayed(const Duration(milliseconds: 2500), () {
      final index = vibeRequests.indexWhere((r) => r.id == newId);
      if (index != -1) {
        vibeRequests[index] = vibeRequests[index].copyWith(
          suggestedCafeId: "the_nutcracker",
          suggestedCafeName: "The Nutcracker",
        );
        notifyListeners();
      }
    });
  }
}
