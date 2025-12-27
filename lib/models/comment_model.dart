class Comment {
  final String message;
  final String user;

  Comment({
    required this.message,
    required this.user,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      message: json['body'],
      user: json['user']['username'],
    );
  }
}
