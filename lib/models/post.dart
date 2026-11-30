class Post {
  final int? id; // nullable: the server generates it
  final int userId;
  final String title;
  final String body;

  Post({
    this.id, // not required: we do not send an ID when creating a post
    required this.userId,
    required this.title,
    required this.body,
  });

  // JSON from the server -> Post object
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      userId: json['userId'],
      title: json['title'],
      body: json['body'],
    );
  }

  // Post object -> JSON to send to the server (no id)
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': title,
      'body': body,
    };
  }
}