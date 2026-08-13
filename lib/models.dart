class Review {
  final String authorName;
  final String authorAvatar;
  final double rating;
  final String comment;
  final String date;

  Review({
    required this.authorName,
    required this.authorAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });
}

class Cafe {
  final String id;
  final String name;
  final String location;
  final double rating;
  final String description;
  final List<String> tags;
  final String imageUrl;
  final List<String> eligibleQuestIds;
  final List<Review> reviews;

  Cafe({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.description,
    required this.tags,
    required this.imageUrl,
    required this.eligibleQuestIds,
    required this.reviews,
  });
}

class Quest {
  final String id;
  final String name;
  final String description;
  final int targetCafesCount;
  final int rewardXp;
  final String rewardBadgeId;
  final List<String> visitedCafeIds;
  final bool isCompleted;

  Quest({
    required this.id,
    required this.name,
    required this.description,
    required this.targetCafesCount,
    required this.rewardXp,
    required this.rewardBadgeId,
    required this.visitedCafeIds,
    this.isCompleted = false,
  });

  Quest copyWith({
    List<String>? visitedCafeIds,
    bool? isCompleted,
  }) {
    return Quest(
      id: id,
      name: name,
      description: description,
      targetCafesCount: targetCafesCount,
      rewardXp: rewardXp,
      rewardBadgeId: rewardBadgeId,
      visitedCafeIds: visitedCafeIds ?? this.visitedCafeIds,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class Badge {
  final String id;
  final String name;
  final String description;
  final String iconEmoji;

  Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconEmoji,
  });
}

class CheckIn {
  final String id;
  final String cafeId;
  final String cafeName;
  final double rating;
  final List<String> tags;
  final String comment;
  final DateTime date;
  final String? photoPath;

  CheckIn({
    required this.id,
    required this.cafeId,
    required this.cafeName,
    required this.rating,
    required this.tags,
    required this.comment,
    required this.date,
    this.photoPath,
  });
}

class FriendActivity {
  final String id;
  final String friendName;
  final String actionText;
  final String timeAgo;
  final String avatarUrl;

  FriendActivity({
    required this.id,
    required this.friendName,
    required this.actionText,
    required this.timeAgo,
    required this.avatarUrl,
  });
}

class VibeRequest {
  final String id;
  final String requesterName;
  final String requesterAvatar;
  final String description;
  final List<String> tags;
  final String? suggestedCafeId;
  final String? suggestedCafeName;
  final bool isVisited;

  VibeRequest({
    required this.id,
    required this.requesterName,
    required this.requesterAvatar,
    required this.description,
    required this.tags,
    this.suggestedCafeId,
    this.suggestedCafeName,
    this.isVisited = false,
  });

  VibeRequest copyWith({
    String? suggestedCafeId,
    String? suggestedCafeName,
    bool? isVisited,
  }) {
    return VibeRequest(
      id: id,
      requesterName: requesterName,
      requesterAvatar: requesterAvatar,
      description: description,
      tags: tags,
      suggestedCafeId: suggestedCafeId ?? this.suggestedCafeId,
      suggestedCafeName: suggestedCafeName ?? this.suggestedCafeName,
      isVisited: isVisited ?? this.isVisited,
    );
  }
}
