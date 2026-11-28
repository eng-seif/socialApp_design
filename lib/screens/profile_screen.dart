import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/social_models.dart';
import '../theme/app_theme.dart';
import 'comments_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final UserProfile _profile = MockData.currentUser;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myPosts = MockData.posts.where((p) => p.userId == _profile.id).toList();
    final savedPosts = MockData.posts.where((p) => p.isBookmarked).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('@${_profile.username}'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Static UI: Edit Profile action')),
              );
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SizedBox(
                      height: 140,
                      width: double.infinity,
                      child: Image.network(
                        _profile.coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(color: AppTheme.primary),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: -36,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(_profile.avatarUrl),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      label: const Text('Edit Profile'),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            _profile.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                          ),
                          if (_profile.isVerified) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.verified, color: AppTheme.primary, size: 19),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _profile.bio,
                        style: const TextStyle(fontSize: 14, height: 1.4, color: AppTheme.textPrimary),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 15, color: AppTheme.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            _profile.location,
                            style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatTile(label: 'Posts', value: '${_profile.postsCount}'),
                      _StatTile(label: 'Followers', value: '${_profile.followersCount}'),
                      _StatTile(label: 'Following', value: '${_profile.followingCount}'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TabBar(
                  controller: _tabController,
                  labelColor: AppTheme.primary,
                  unselectedLabelColor: AppTheme.textSecondary,
                  indicatorColor: AppTheme.primary,
                  tabs: const [
                    Tab(icon: Icon(Icons.grid_on_rounded), text: 'Posts'),
                    Tab(icon: Icon(Icons.bookmark_border_rounded), text: 'Saved'),
                  ],
                ),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _PostsGrid(posts: myPosts),
            _PostsGrid(posts: savedPosts),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textPrimary),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12.5, color: AppTheme.textSecondary),
        ),
      ],
    );
  }
}

class _PostsGrid extends StatelessWidget {
  final List<PostItem> posts;

  const _PostsGrid({required this.posts});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 6,
        mainAxisSpacing: 6,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CommentsScreen(post: post)),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: post.imageUrl != null && post.imageUrl!.isNotEmpty
                ? Image.network(post.imageUrl!, fit: BoxFit.cover)
                : Container(
                    color: AppTheme.primary.withValues(alpha: 0.12),
                    padding: const EdgeInsets.all(6),
                    child: Center(
                      child: Text(
                        post.caption,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }
}
