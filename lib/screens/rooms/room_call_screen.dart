import 'package:flutter/material.dart';
import 'package:football_voice_app/services/room_call_service.dart';
import 'package:provider/provider.dart';

class RoomCallScreen extends StatelessWidget {
  final String roomId;
  const RoomCallScreen({super.key, required this.roomId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final provider = RoomCallProvider(roomId);
        provider.initAgora();
        return provider;
      },
      child: Consumer<RoomCallProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            backgroundColor: Colors.grey[100],
            appBar: AppBar(
              title: Text("غرفة: $roomId"),
              elevation: 0,
              // backgroundColor: Colors.deepPurple,
              leading: Text(""),
              actions: [
                // if (provider.joined)
                  IconButton(
                    icon: const Icon(Icons.exit_to_app, color: Colors.black),
                    onPressed: () async {
                      await provider.leaveChannel();
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
            body: Center(
              child: provider.joined
                  ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: const Icon(Icons.mic,
                        size: 100, color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "🎙️ أنت داخل الغرفة",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "استمتع بالمحادثة الصوتية",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              )
                  : Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  CircularProgressIndicator(color: Colors.deepPurple),
                  SizedBox(height: 20),
                  Text(
                    "جارٍ الانضمام إلى الغرفة...",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
