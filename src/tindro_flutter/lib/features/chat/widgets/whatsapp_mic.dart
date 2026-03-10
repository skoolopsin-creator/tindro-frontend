import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

class WhatsAppMic extends StatefulWidget {
  final void Function(String filePath) onSend;

  const WhatsAppMic({super.key, required this.onSend});

  @override
  State<WhatsAppMic> createState() => _WhatsAppMicState();
}

class _WhatsAppMicState extends State<WhatsAppMic> {
  final AudioRecorder _record = AudioRecorder();
  bool recording = false;
  bool locked = false;
bool cancelled = false;

  int seconds = 0;
  Timer? timer;
  Timer? waveTimer;

  double wave = 1.0;
  Offset startPos = Offset.zero;

@override
void dispose() {
  timer?.cancel();
  waveTimer?.cancel();
  _record.dispose();
  super.dispose();
}

  // ---------- TIMER ----------
  void startTimer() {
    seconds = 0;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => seconds++);
    });
  }

  void stopTimer() {
    timer?.cancel();
  }

  // ---------- WAVE ----------
  void startWave() {
    waveTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      setState(() => wave = Random().nextDouble() * 1.5 + 0.5);
    });
  }

  void stopWave() {
    waveTimer?.cancel();
  }

Future<String> _getAudioPath() async {
  final dir = await getTemporaryDirectory();
  return '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
}

  // ---------- RECORD ----------
  Future<void> startRecording() async {
  if (!await _record.hasPermission()) return;

  final path = await _getAudioPath();

  await _record.start(
    const RecordConfig(
      encoder: AudioEncoder.aacLc,
      bitRate: 96000,
      sampleRate: 16000,
    ),
    path: path, // ✅ REQUIRED
  );

  setState(() => recording = true);
  startTimer();
  startWave();
}


 


Future<void> stopRecording({bool send = false}) async {
  stopTimer();
  stopWave();

  final path = await _record.stop();

  setState(() {
    recording = false;
    locked = false;
  });

  if (send && path != null && seconds >= 1) {
    widget.onSend(path);
  }
}


  // ---------- GESTURES ----------
  void onStart(DragStartDetails d) {
    startPos = d.globalPosition;
    startRecording();
  }

  void onUpdate(DragUpdateDetails d) {
    if (!recording) return;

    final dx = d.globalPosition.dx - startPos.dx;
    final dy = d.globalPosition.dy - startPos.dy;

    // slide left → cancel
    if (dx < -80 && !locked) {
  cancelled = true;
  stopRecording(send: false);
}


    // slide up → lock
    if (dy < -100 && !locked) {
      setState(() => locked = true);
    }
  }

  void onEnd(DragEndDetails d) {
  if (!locked && !cancelled) {
    stopRecording(send: true);
  }
  cancelled = false;
}


  String formatTime() {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return "$m:${s.toString().padLeft(2, "0")}";
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (recording)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                // waveform
                Row(
                  children: List.generate(
                    10,
                    (_) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: 3,
                      height: Random().nextInt(10) * wave + 6,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 6),
                Text(
                  formatTime(),
                  style: const TextStyle(
                      color: Colors.red, fontWeight: FontWeight.bold),
                ),

                if (locked) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.lock, size: 16, color: Colors.green),
                  const Text(" Locked",
                      style: TextStyle(color: Colors.green)),
                ],
              ],
            ),
          ),

        const SizedBox(width: 8),

        GestureDetector(
          onPanStart: onStart,
          onPanUpdate: onUpdate,
          onPanEnd: onEnd,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: recording ? Colors.red : Colors.pink,
              shape: BoxShape.circle,
            ),
            child: Icon(
              recording ? Icons.stop : Icons.mic,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
