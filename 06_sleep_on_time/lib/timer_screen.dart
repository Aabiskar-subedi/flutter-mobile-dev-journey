// import 'dart:async';
// import 'package:flutter/material.dart';

// class TimerScreen extends StatefulWidget {
//   const TimerScreen({super.key});

//   @override
//   State<TimerScreen> createState() => _TimerScreenState();
// }

// class _TimerScreenState extends State<TimerScreen> {
//   Duration _selected = const Duration(minutes: 20);
//   Duration _remaining = Duration.zero;

//   Timer? _timer;
//   bool _running = false;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   void _start() {
//     if (_selected.inSeconds <= 0) return;

//     _timer?.cancel();
//     setState(() {
//       _remaining = _selected;
//       _running = true;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       if (!mounted) return;

//       if (_remaining.inSeconds <= 1) {
//         t.cancel();
//         setState(() {
//           _remaining = Duration.zero;
//           _running = false;
//         });

//         //  here you will stop audio playback (later)
//         // For now we just show a message.
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Timer finished. Stop playback now.")),
//         );
//       } else {
//         setState(() {
//           _remaining = Duration(seconds: _remaining.inSeconds - 1);
//         });
//       }
//     });
//   }

//   void _stop() {
//     _timer?.cancel();
//     setState(() {
//       _running = false;
//       _remaining = Duration.zero;
//     });
//   }

//   Future<void> _pickTime() async {
//     // shows a native-looking Material time picker (hours/minutes)
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay(
//         hour: _selected.inHours.clamp(0, 23),
//         minute: _selected.inMinutes.remainder(60),
//       ),
//       helpText: "Select timer duration (HH:MM)",
//     );

//     if (picked == null) return;

//     final dur = Duration(hours: picked.hour, minutes: picked.minute);

//     setState(() {
//       _selected = dur;
//       if (!_running) _remaining = Duration.zero;
//     });
//   }

//   String _fmt(Duration d) {
//     final h = d.inHours;
//     final m = d.inMinutes.remainder(60);
//     final s = d.inSeconds.remainder(60);

//     if (h > 0) {
//       return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
//     }
//     return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
//     }

//   @override
//   Widget build(BuildContext context) {
//     const bg = Color(0xFF0B0E12);
//     const card = Color(0xFF121722);
//     const green = Color(0xFF2ECC71);

//     final showRemaining = _running ? _remaining : _selected;

//     return Scaffold(
//       backgroundColor: bg,
//       appBar: AppBar(
//         backgroundColor: bg,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         title: const Text("Sleep Timer"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(18),
//               decoration: BoxDecoration(
//                 color: card,
//                 borderRadius: BorderRadius.circular(22),
//                 border: Border.all(color: const Color(0xFF2B2F39)),
//               ),
//               child: Column(
//                 children: [
//                   const Text(
//                     "Timer duration",
//                     style: TextStyle(color: Color(0xFFB8BCC4)),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     _fmt(showRemaining),
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 48,
//                       fontWeight: FontWeight.w900,
//                       letterSpacing: 1.0,
//                     ),
//                   ),
//                   const SizedBox(height: 14),
//                   SizedBox(
//                     width: double.infinity,
//                     child: OutlinedButton.icon(
//                       onPressed: _running ? null : _pickTime,
//                       icon: const Icon(Icons.edit_rounded),
//                       label: const Text("Change time"),
//                       style: OutlinedButton.styleFrom(
//                         foregroundColor: Colors.white,
//                         side: const BorderSide(color: Color(0xFF2B2F39)),
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: _running ? null : _start,
//                     icon: const Icon(Icons.play_arrow_rounded),
//                     label: const Text("Start"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: green,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: _running ? _stop : null,
//                     icon: const Icon(Icons.stop_rounded),
//                     label: const Text("Stop"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF2B2F39),
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: card,
//                 borderRadius: BorderRadius.circular(18),
//                 border: Border.all(color: const Color(0xFF2B2F39)),
//               ),
           
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';

class SleepTimerController {
  Timer? _timer;

  bool get isRunning => _timer != null;

  void start({
    required Duration duration,
    required void Function(Duration remaining) onTick,
    required VoidCallback onFinished,
  }) {
    stop();

    var remaining = duration;
    onTick(remaining);

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      remaining = Duration(seconds: remaining.inSeconds - 1);

      if (remaining.inSeconds <= 0) {
        stop();
        onTick(Duration.zero);
        onFinished();
      } else {
        onTick(remaining);
      }
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  void dispose() => stop();
}