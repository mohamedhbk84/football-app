
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class RoomCallProvider extends ChangeNotifier {
  RtcEngine? _engine;
  bool joined = false;
  final String roomId;

  RoomCallProvider(this.roomId);

  Future<void> initAgora() async {
    if (_engine != null && joined) {
      debugPrint("Already joined channel, no need to join again.");
      return;
    }

    var status = await Permission.microphone.request();
    if (!status.isGranted) return;

    if (_engine == null) {
      _engine = createAgoraRtcEngine();
      await _engine!.initialize(const RtcEngineContext(
        appId: "89eccba8185b400984aabdcfea3b8b6b",
      ));

      _engine!.registerEventHandler(
        RtcEngineEventHandler(
          onJoinChannelSuccess: (connection, elapsed) {
            joined = true;
            notifyListeners();
          },
          onUserJoined: (connection, remoteUid, elapsed) {
            debugPrint("مستخدم انضم: $remoteUid");
          },
          onUserOffline: (connection, remoteUid, reason) {
            debugPrint("مستخدم خرج: $remoteUid");
          },
        ),
      );

      await _engine!.enableAudio();
    }

    if (!joined) {
      await _engine!.joinChannel(
        token: "",
        channelId: roomId,
        uid: 0,
        options: const ChannelMediaOptions(
          clientRoleType: ClientRoleType.clientRoleBroadcaster,
        ),
      );
    }
  }

  Future<void> leaveChannel() async {
    if (_engine != null && joined) {
      await _engine!.leaveChannel();
      joined = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    if (_engine != null) {
      if (joined) {
        _engine!.leaveChannel();
      }
      _engine!.release();
      _engine = null;
      joined = false;
    }
    super.dispose();
  }
}
