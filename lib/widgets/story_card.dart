import 'package:flutter/material.dart';
import '../models/story_model.dart';
import '../constants/app_colors.dart';

class StoryCard extends StatelessWidget {
  final StoryModel story;

  const StoryCard({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 125,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(
          image: AssetImage(story.image),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          if (!story.isCreateStory)
            Positioned(
              top: 10,
              left: 10,
              child: CircleAvatar(
                radius: 19,
                backgroundColor: AppColors.blue,
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage(story.profileImage),
                ),
              ),
            ),

          if (story.isCreateStory)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  const SizedBox(height: 145),
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.add_circle,
                      color: AppColors.blue,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

          Positioned(
            bottom: 10,
            left: 8,
            right: 8,
            child: Text(
              story.name,
              maxLines: 2,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(color: Colors.black, blurRadius: 5)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

