enum PostKind { have, need }

class Post {
  const Post({
    required this.id,
    required this.kind,
    required this.title,
    required this.latitude,
    required this.longitude,
    required this.authorName,
    required this.createdAt,
    this.detail,
  });

  final String id;
  final PostKind kind;
  final String title;
  final String? detail;
  final double latitude;
  final double longitude;
  final String authorName;
  final DateTime createdAt;

  String get kindLabel => switch (kind) {
    PostKind.have => 'Have',
    PostKind.need => 'Need',
  };
}
