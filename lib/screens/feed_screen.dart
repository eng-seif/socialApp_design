import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/social_models.dart';
import '../theme/app_theme.dart';
import '../widgets/post_card.dart';
import '../widgets/story_avatar.dart';
import 'comments_screen.dart';

class FeedScreen extends StatefulWidget {
  final VoidCallback onAddPostTap;

  const FeedScreen({
    super.key,
    required this.onAddPostTap,
  });

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<StoryItem> _stories = List.of(MockData.stories);
  final List<PostItem> _posts = List.of(MockData.posts);

  void _toggleLike(int index) {
    final post = _posts[index];
    final liked = !post.isLiked;
    setState(() {
      _posts[index] = post.copyWith(
        isLiked: liked,
        likesCount: (post.likesCount + (liked ? 1 : -1)).clamp(0, 999999),
      );
    });
  }

  void _toggleBookmark(int index) {
    final post = _posts[index];
    setState(() {
      _posts[index] = post.copyWith(isBookmarked: !post.isBookmarked);
    });
  }

  void _openComments(PostItem post) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CommentsScreen(post: post),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                gradient: AppTheme.storyGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            const Text('SocialVibe'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: widget.onAddPostTap,
            icon: const Icon(Icons.add_box_outlined),
            tooltip: 'Create Post',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: _posts.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildStoriesSection();
          }
          final postIndex = index - 1;
          final post = _posts[postIndex];
          return PostCard(
            post: post,
            onLike: () => _toggleLike(postIndex),
            onComment: () => _openComments(post),
            onBookmark: () => _toggleBookmark(postIndex),
          );
        },
      ),
    );
  }

  Widget _buildStoriesSection() {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 6),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(color: AppTheme.border),
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: SizedBox(
        height: 94,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          scrollDirection: Axis.horizontal,
          itemCount: _stories.length + 1,
          separatorBuilder: (_, _) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            if (index == 0) {
              return StoryAvatar(
                label: 'Your Story',
                avatarUrl: MockData.currentUser.avatarUrl,
                isAddStory: true,
                onTap: widget.onAddPostTap,
              );
            }
            final story = _stories[index - 1];
            return StoryAvatar(
              story: story,
              label: story.username,
              avatarUrl: story.userAvatarUrl,
              onTap: () {
                setState(() {
                  _stories[index - 1] = story.copyWith(isViewed: true);
                });
                showStoryViewer(context, story);
              },
            );
          },
        ),
      ),
    );
  }
}
