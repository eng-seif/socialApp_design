import 'package:flutter/material.dart';
import '../models/social_models.dart';
import '../theme/app_theme.dart';

class StoryAvatar extends StatelessWidget {
  final StoryItem? story;
  final String label;
  final String avatarUrl;
  final bool isAddStory;
  final VoidCallback onTap;

  const StoryAvatar({
    super.key,
    this.story,
    required this.label,
    required this.avatarUrl,
    this.isAddStory = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isViewed = story?.isViewed ?? false;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 76,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isAddStory || isViewed ? null : AppTheme.storyGradient,
                    border: isViewed
                        ? Border.all(color: Colors.grey.shade300, width: 2)
                        : isAddStory
                            ? Border.all(color: AppTheme.border, width: 2)
                            : null,
                  ),
                  child: CircleAvatar(
                    radius: 29,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: NetworkImage(avatarUrl),
                  ),
                ),
                if (isAddStory)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.add, size: 14, color: Colors.white),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isViewed ? FontWeight.w400 : FontWeight.w600,
                color: isViewed ? AppTheme.textSecondary : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void showStoryViewer(BuildContext context, StoryItem story) {
  showDialog(
    context: context,
    barrierColor: Colors.black87,
    builder: (context) => Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            story.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Center(
              child: Icon(Icons.broken_image, color: Colors.white54, size: 48),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black54, Colors.transparent, Colors.black87],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(
                    value: 0.75,
                    backgroundColor: Colors.white30,
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage(story.userAvatarUrl),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          story.username,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (story.caption.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        story.caption,
                        style: const TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
