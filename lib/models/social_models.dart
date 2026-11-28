class UserProfile {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String coverUrl;
  final String bio;
  final String location;
  final int postsCount;
  final int followersCount;
  final int followingCount;
  final bool isFollowing;
  final bool isVerified;

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.coverUrl,
    required this.bio,
    required this.location,
    required this.postsCount,
    required this.followersCount,
    required this.followingCount,
    required this.isFollowing,
    required this.isVerified,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      avatarUrl: json['avatarUrl']?.toString() ?? '',
      coverUrl: json['coverUrl']?.toString() ?? '',
      bio: json['bio']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      postsCount: (json['postsCount'] as num?)?.toInt() ?? 0,
      followersCount: (json['followersCount'] as num?)?.toInt() ?? 0,
      followingCount: (json['followingCount'] as num?)?.toInt() ?? 0,
      isFollowing: json['isFollowing'] as bool? ?? false,
      isVerified: json['isVerified'] as bool? ?? false,
    );
  }

  UserProfile copyWith({
    String? name,
    String? bio,
    String? location,
    int? postsCount,
    int? followersCount,
    int? followingCount,
    bool? isFollowing,
  }) {
    return UserProfile(
      id: id,
      name: name ?? this.name,
      username: username,
      avatarUrl: avatarUrl,
      coverUrl: coverUrl,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      postsCount: postsCount ?? this.postsCount,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      isFollowing: isFollowing ?? this.isFollowing,
      isVerified: isVerified,
    );
  }
}

class StoryItem {
  final String id;
  final String userId;
  final String username;
  final String userAvatarUrl;
  final String imageUrl;
  final String caption;
  final DateTime createdAt;
  final bool isViewed;

  const StoryItem({
    required this.id,
    required this.userId,
    required this.username,
    required this.userAvatarUrl,
    required this.imageUrl,
    required this.caption,
    required this.createdAt,
    required this.isViewed,
  });

  factory StoryItem.fromJson(Map<String, dynamic> json) {
    return StoryItem(
      id: json['id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      userAvatarUrl: json['userAvatarUrl']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? '',
      caption: json['caption']?.toString() ?? '',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      isViewed: json['isViewed'] as bool? ?? false,
    );
  }

  StoryItem copyWith({bool? isViewed}) {
    return StoryItem(
      id: id,
      userId: userId,
      username: username,
      userAvatarUrl: userAvatarUrl,
      imageUrl: imageUrl,
      caption: caption,
      createdAt: createdAt,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}

class PostItem {
  final String id;
  final String userId;
  final String authorName;
  final String authorUsername;
  final String authorAvatarUrl;
  final bool authorVerified;
  final String caption;
  final String? imageUrl;
  final String? location;
  final String category;
  final List<String> tags;
  final DateTime createdAt;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool isBookmarked;

  const PostItem({
    required this.id,
    required this.userId,
    required this.authorName,
    required this.authorUsername,
    required this.authorAvatarUrl,
    required this.authorVerified,
    required this.caption,
    this.imageUrl,
    this.location,
    required this.category,
    required this.tags,
    required this.createdAt,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
    required this.isBookmarked,
  });

  factory PostItem.fromJson(Map<String, dynamic> json) {
    return PostItem(
      id: json['id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      authorName: json['authorName']?.toString() ?? '',
      authorUsername: json['authorUsername']?.toString() ?? '',
      authorAvatarUrl: json['authorAvatarUrl']?.toString() ?? '',
      authorVerified: json['authorVerified'] as bool? ?? false,
      caption: json['caption']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString(),
      location: json['location']?.toString(),
      category: json['category']?.toString() ?? 'General',
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      likesCount: (json['likesCount'] as num?)?.toInt() ?? 0,
      commentsCount: (json['commentsCount'] as num?)?.toInt() ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
    );
  }

  PostItem copyWith({
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
    bool? isBookmarked,
  }) {
    return PostItem(
      id: id,
      userId: userId,
      authorName: authorName,
      authorUsername: authorUsername,
      authorAvatarUrl: authorAvatarUrl,
      authorVerified: authorVerified,
      caption: caption,
      imageUrl: imageUrl,
      location: location,
      category: category,
      tags: tags,
      createdAt: createdAt,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}

class CommentItem {
  final String id;
  final String postId;
  final String userId;
  final String authorName;
  final String authorUsername;
  final String authorAvatarUrl;
  final String content;
  final DateTime createdAt;
  final int likesCount;
  final bool isLiked;

  const CommentItem({
    required this.id,
    required this.postId,
    required this.userId,
    required this.authorName,
    required this.authorUsername,
    required this.authorAvatarUrl,
    required this.content,
    required this.createdAt,
    required this.likesCount,
    required this.isLiked,
  });

  factory CommentItem.fromJson(Map<String, dynamic> json) {
    return CommentItem(
      id: json['id']?.toString() ?? '',
      postId: json['postId']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      authorName: json['authorName']?.toString() ?? '',
      authorUsername: json['authorUsername']?.toString() ?? '',
      authorAvatarUrl: json['authorAvatarUrl']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      likesCount: (json['likesCount'] as num?)?.toInt() ?? 0,
      isLiked: json['isLiked'] as bool? ?? false,
    );
  }

  CommentItem copyWith({int? likesCount, bool? isLiked}) {
    return CommentItem(
      id: id,
      postId: postId,
      userId: userId,
      authorName: authorName,
      authorUsername: authorUsername,
      authorAvatarUrl: authorAvatarUrl,
      content: content,
      createdAt: createdAt,
      likesCount: likesCount ?? this.likesCount,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}

class ExploreData {
  final List<String> categories;
  final List<UserProfile> suggestedUsers;
  final List<PostItem> trendingPosts;

  const ExploreData({
    required this.categories,
    required this.suggestedUsers,
    required this.trendingPosts,
  });

  factory ExploreData.fromJson(Map<String, dynamic> json) {
    return ExploreData(
      categories: (json['categories'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? ['All'],
      suggestedUsers: (json['suggestedUsers'] as List<dynamic>?)
              ?.map((e) => UserProfile.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      trendingPosts: (json['trendingPosts'] as List<dynamic>?)
              ?.map((e) => PostItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
