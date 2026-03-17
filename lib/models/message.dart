class Message {

  final String author;
  final String message;
  final String timestamp;
  final int emotion;

  Message({
    required this.author,
    required this.message,
    required this.timestamp,
    required this.emotion,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      author: json["author"],
      message: json["message"],
      timestamp: json["timestamp"],
      emotion: json["emotion"] ?? 0,
    );
  }
}