import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../constants/app_colors.dart';

class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;
  bool isSaved = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(widget.post.profileImage),
            ),
            title: Text(
              widget.post.userName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Text(widget.post.date),
                const SizedBox(width: 5),
                const Icon(Icons.public, size: 14),
              ],
            ),
            trailing: const Icon(Icons.more_horiz),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(widget.post.description),
          ),

          const SizedBox(height: 10),

          Image.asset(
            widget.post.postImage,
            width: double.infinity,
            height: 230,
            fit: BoxFit.cover,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
                icon: Icon(
                  isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  color: isLiked ? AppColors.blue : AppColors.gray,
                ),
                label: Text(
                  'Like',
                  style: TextStyle(
                    color: isLiked ? AppColors.blue : AppColors.gray,
                  ),
                ),
              ),

              TextButton.icon(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text('Comments'),
                    ),
                  );
                },
                icon: const Icon(Icons.comment_outlined, color: AppColors.gray),
                label: const Text(
                  'Comment',
                  style: TextStyle(color: AppColors.gray),
                ),
              ),

              TextButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Post shared')));
                },
                icon: const Icon(Icons.share_outlined, color: AppColors.gray),
                label: const Text(
                  'Share',
                  style: TextStyle(color: AppColors.gray),
                ),
              ),

              IconButton(
                onPressed: () {
                  setState(() {
                    isSaved = !isSaved;
                  });
                },
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? AppColors.blue : AppColors.gray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

