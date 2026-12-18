class StoryModel {
  final String name;
  final String image;
  final String profileImage;
  final bool isCreateStory;

  StoryModel({
    required this.name,
    required this.image,
    required this.profileImage,
    this.isCreateStory = false,
  });
}

