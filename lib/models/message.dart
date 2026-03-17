class Message {

  final String author;
  final String message;

  Message({
    required this.author,
    required this.message,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      author: json["author"],
      message: json["message"],
    );
  }
}