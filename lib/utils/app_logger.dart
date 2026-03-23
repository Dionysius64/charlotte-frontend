import 'package:logger/logger.dart';
import '../models/message.dart';

class InMemoryLogStore {
  static final List<Message> logs = [];
}

class AppLogger {

  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      colors: true,
      printEmojis: false,
    ),
  );

  void info(String msg) {
    _logger.i(msg);

    InMemoryLogStore.logs.add(
      Message(
        author: "INFO",
        message: msg,
        timestamp: DateTime.now().toIso8601String(),
        emotion: 0,
      ),
    );
  }

  void error(String msg) {
    _logger.e(msg);

    InMemoryLogStore.logs.add(
      Message(
        author: "ERROR",
        message: msg,
        timestamp: DateTime.now().toIso8601String(),
        emotion: 0,
      ),
    );
  }
}

final logger = AppLogger();