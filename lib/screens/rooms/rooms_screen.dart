import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/room_service.dart';
import '../../models/room.dart';
import '../rooms/room_call_screen.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  final _titleCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final roomService = context.watch<RoomService>();
    final rooms = roomService.rooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('غرف التعليق الصوتي'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // TextFormField + Create Button
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _titleCtrl,
                    decoration: InputDecoration(
                      hintText: 'اكتب عنوان الغرفة...',
                      prefixIcon: const Icon(Icons.edit),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: roomService.loading
                      ? null
                      : () async {
                    if (_titleCtrl.text.trim().isEmpty) return;
                    final room = await roomService
                        .createRoom(_titleCtrl.text.trim());
                    if (!mounted || room == null) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('تم إنشاء غرفة: ${room.title}')),
                    );
                    _titleCtrl.clear();
                  },
                  style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: roomService.loading
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text('إنشاء'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Rooms List
            Expanded(
              child: roomService.loading && rooms.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : rooms.isEmpty
                  ? const Center(
                child: Text(
                  'لا توجد غرف حالياً',
                  style: TextStyle(fontSize: 16),
                ),
              )
                  : ListView.builder(
                itemCount: rooms.length,
                itemBuilder: (_, i) => _RoomTile(room: rooms[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoomTile extends StatelessWidget {
  final Room room;
  const _RoomTile({required this.room});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(room.title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          'المستمعون: ${room.listeners} • ${room.live ? 'مباشر' : 'منتهي'}',
        ),
        trailing: Wrap(
          spacing: 8,
          children: [
            TextButton(
              onPressed: () async {
                await context.read<RoomService>().joinRoom(room.id);
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RoomCallScreen(roomId: room.id),
                    ),
                  );
                }
              },
              child: const Text('انضمام'),
            ),
            if (room.live)
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () =>
                    context.read<RoomService>().endRoom(room.id),
              ),
          ],
        ),
      ),
    );
  }
}
