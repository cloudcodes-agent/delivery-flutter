import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../config.dart';

class RealtimeService {
  IO.Socket? _socket;

  void connect({void Function()? onConnected}) {
    if (_socket != null) return;
    final socket = IO.io(AppConfig.apiBase, IO.OptionBuilder().setTransports(['websocket']).build());
    socket.onConnect((_) => onConnected?.call());
    _socket = socket;
  }

  void on(String event, void Function(dynamic) handler) {
    _socket?.on(event, handler);
  }

  void dispose() {
    _socket?.dispose();
    _socket = null;
  }
}
