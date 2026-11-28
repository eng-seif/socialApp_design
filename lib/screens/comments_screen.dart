import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/social_models.dart';
import '../theme/app_theme.dart';

class CommentsScreen extends StatefulWidget {
  final PostItem post;

  const CommentsScreen({
    super.key,
    required this.post,
  });

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  final _commentController = TextEditingController();
  late final List<CommentItem> _comments = List.of(
    MockData.commentsByPost[widget.post.id] ?? MockData.commentsByPost['p1'] ?? [],
  );

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addLocalComment([String? quickText]) {
    final text = (quickText ?? _commentController.text).trim();
    if (text.isEmpty) return;
    if (quickText == null) _commentController.clear();
    setState(() {
      _comments.add(
        CommentItem(
          id: 'static_${DateTime.now().millisecondsSinceEpoch}',
          postId: widget.post.id,
          userId: MockData.currentUser.id,
          authorName: MockData.currentUser.name,
          authorUsername: MockData.currentUser.username,
          authorAvatarUrl: MockData.currentUser.avatarUrl,
          content: text,
          createdAt: DateTime.now(),
          likesCount: 0,
          isLiked: false,
        ),
      );
    });
  }

  void _toggleCommentLike(int index) {
    final c = _comments[index];
    final liked = !c.isLiked;
    setState(() {
      _comments[index] = c.copyWith(
        isLiked: liked,
        likesCount: (c.likesCount + (liked ? 1 : -1)).clamp(0, 999999),
      );
    });
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    return '${diff.inDays}d';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Comments (${_comments.length})'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppTheme.surface,
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(widget.post.authorAvatarUrl),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.post.authorName,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.post.caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _comments.length,
              separatorBuilder: (_, _) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final c = _comments[index];
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(c.authorAvatarUrl),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  c.authorName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _timeAgo(c.createdAt),
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              c.content,
                              style: const TextStyle(fontSize: 14, height: 1.35),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Column(
                      children: [
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => _toggleCommentLike(index),
                          icon: Icon(
                            c.isLiked ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: c.isLiked ? AppTheme.secondary : AppTheme.textSecondary,
                          ),
                        ),
                        if (c.likesCount > 0)
                          Text(
                            '${c.likesCount}',
                            style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                          ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            decoration: const BoxDecoration(
              color: AppTheme.surface,
              border: Border(top: BorderSide(color: AppTheme.border)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: ['🔥', '❤️', '👏', '😍', '🚀', '💯']
                        .map(
                          (emoji) => InkWell(
                            onTap: () => _addLocalComment(emoji),
                            borderRadius: BorderRadius.circular(12),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              child: Text(emoji, style: const TextStyle(fontSize: 20)),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 17,
                        backgroundImage: NetworkImage(MockData.currentUser.avatarUrl),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _commentController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _addLocalComment(),
                          decoration: const InputDecoration(
                            hintText: 'Write a comment...',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        onPressed: () => _addLocalComment(),
                        style: IconButton.styleFrom(backgroundColor: AppTheme.primary),
                        icon: const Icon(Icons.send_rounded, size: 19),
                      ),
                    ],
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
