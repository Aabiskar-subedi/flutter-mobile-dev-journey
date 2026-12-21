// // import 'package:flutter/material.dart';
// // import 'timer_screen.dart';
// // import 'audiocontroller.dart';

// // void main() => runApp(const MyApp());

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Sleep App',
// //       theme: ThemeData(
// //         useMaterial3: true,
// //         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
// //       ),
// //       home: const SleepHome(),
// //     );
// //   }
// // }

// // class SleepHome extends StatelessWidget {
// //   const SleepHome({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     const green = Color(0xFF2ECC71);

// //     return Scaffold(
// //       body: Stack(
// //         children: [
// //           Positioned.fill(
// //             child: Image.asset('assets/image/sleep_bg.jpg', fit: BoxFit.cover),
// //           ),
// //           Positioned.fill(
// //             child: Container(
// //               decoration: const BoxDecoration(
// //                 gradient: LinearGradient(
// //                   begin: Alignment.topCenter,
// //                   end: Alignment.bottomCenter,
// //                   colors: [
// //                     Color(0xAA000000),
// //                     Color(0x55000000),
// //                     Color(0xCC000000),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //           SafeArea(
// //             child: Padding(
// //               padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
// //               child: Column(
// //                 children: [
// //                   const SizedBox(height: 12),
// //                   const Text(
// //                     "Fall asleep fast",
// //                     textAlign: TextAlign.center,
// //                     style: TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 44,
// //                       fontWeight: FontWeight.w800,
// //                       height: 1.1,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 10),
// //                   const Text(
// //                     "Pick an audiobook and set a timer.\nWe’ll stop playback when you’re asleep.",
// //                     textAlign: TextAlign.center,
// //                     style: TextStyle(
// //                       color: Color(0xFFE6E6E6),
// //                       fontSize: 14,
// //                       height: 1.4,
// //                     ),
// //                   ),
// //                   const Spacer(),

// //                   Column(
// //                     children: [
// //                       _BottomCard(
// //                         child: _GreenActionButton(
// //                           icon: Icons.headphones_rounded,
// //                           title: "Set audiobook",
// //                           subtitle: "Choose what you'll listen to",
// //                           green: green,
// //                           onTap: () {
// //                             Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                 builder: (_) => const AudiobookScreen(),
// //                               ),
// //                             );
// //                           },
// //                         ),
// //                       ),
// //                       const SizedBox(height: 14),
// //                       _BottomCard(
// //                         child: _GreenActionButton(
// //                           icon: Icons.timer_rounded,
// //                           title: "Set timer",
// //                           subtitle: "Stop after a chosen time",
// //                           green: green,
// //                           onTap: () {
// //                             Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                 builder: (_) => const TimerScreen(),
// //                               ),
// //                             );
// //                           },
// //                         ),
// //                       ),
// //                       const SizedBox(height: 10),
// //                       const Text(
// //                         "Tip: Keep volume low for faster sleep.",
// //                         style: TextStyle(color: Color(0xFFB8BCC4)),
// //                       ),
// //                     ],
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class _BottomCard extends StatelessWidget {
// //   final Widget child;
// //   const _BottomCard({required this.child});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       padding: const EdgeInsets.all(12),
// //       decoration: BoxDecoration(
// //         color: const Color(0xFF0F1115).withValues(alpha: 0.75),
// //         borderRadius: BorderRadius.circular(22),
// //         border: Border.all(color: const Color(0xFF2B2F39)),
// //       ),
// //       child: child,
// //     );
// //   }
// // }

// // class _GreenActionButton extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String subtitle;
// //   final Color green;
// //   final VoidCallback onTap;

// //   const _GreenActionButton({
// //     required this.icon,
// //     required this.title,
// //     required this.subtitle,
// //     required this.green,
// //     required this.onTap,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return InkWell(
// //       onTap: onTap,
// //       borderRadius: BorderRadius.circular(18),
// //       child: Ink(
// //         height: 78,
// //         decoration: BoxDecoration(
// //           color: green,
// //           borderRadius: BorderRadius.circular(18),
// //           border: Border.all(color: green),
// //         ),
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 14),
// //           child: Row(
// //             children: [
// //               Container(
// //                 width: 48,
// //                 height: 48,
// //                 decoration: BoxDecoration(
// //                   color: Colors.white.withValues(alpha: 0.18),
// //                   borderRadius: BorderRadius.circular(14),
// //                 ),
// //                 child: Icon(icon, color: Colors.white, size: 26),
// //               ),
// //               const SizedBox(width: 12),
// //               Expanded(
// //                 child: Column(
// //                   mainAxisAlignment: MainAxisAlignment.center,
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     Text(
// //                       title,
// //                       style: const TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.w800,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 4),
// //                     Text(
// //                       subtitle,
// //                       style: TextStyle(
// //                         color: Colors.white.withValues(alpha: 0.92),
// //                         fontSize: 13,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               Icon(
// //                 Icons.chevron_right_rounded,
// //                 color: Colors.white.withValues(alpha: 0.95),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';

// void main() => runApp(const MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: SleepSessionScreen(),
//     );
//   }
// }

// /// ✅ Audio controller (singleton)
// class Audiocontroller {
//   Audiocontroller._();
//   static final Audiocontroller I = Audiocontroller._();

//   final AudioPlayer _player = AudioPlayer();
//   bool _configured = false;

//   Future<void> _ensureConfigured() async {
//     if (_configured) return;
//     await _player.setReleaseMode(ReleaseMode.stop);
//     _configured = true;
//   }

//   Future<void> playAsset(String assetPath, {double volume = 1.0}) async {
//     await _ensureConfigured();
//     await _player.setVolume(volume);

//     final normalized = assetPath.startsWith('assets/')
//         ? assetPath.replaceFirst('assets/', '')
//         : assetPath;

//     await _player.play(AssetSource(normalized));
//   }

//   Future<void> pause() async {
//     await _ensureConfigured();
//     await _player.pause();
//   }

//   Future<void> stop() async {
//     await _ensureConfigured();
//     await _player.stop();
//   }

//   Future<void> setVolume(double v) async {
//     await _ensureConfigured();
//     await _player.setVolume(v);
//   }
// }

// /// ✅ ONE SCREEN: Timer + Audio together
// class SleepSessionScreen extends StatefulWidget {
//   const SleepSessionScreen({super.key});

//   @override
//   State<SleepSessionScreen> createState() => _SleepSessionScreenState();
// }

// class _SleepSessionScreenState extends State<SleepSessionScreen> {
//   // your asset (controller normalizes it)
//   static const String assetPath = 'assets/audio/sleep.mp3';

//   // audio
//   bool _isPlaying = false;
//   String _audioStatus = "Paused/Stopped";
//   double _volume = 0.6;

//   // timer
//   Duration _selected = const Duration(minutes: 20);
//   Duration _remaining = Duration.zero;
//   Timer? _timer;
//   bool _running = false;

//   @override
//   void dispose() {
//     _timer?.cancel();
//     Audiocontroller.I.stop();
//     super.dispose();
//   }

//   // ---------- AUDIO ----------
//   Future<void> _play() async {
//     try {
//       await Audiocontroller.I.playAsset(assetPath, volume: _volume);
//       setState(() {
//         _isPlaying = true;
//         _audioStatus = "Playing";
//       });
//     } catch (e) {
//       setState(() {
//         _isPlaying = false;
//         _audioStatus = "ERROR (see console)";
//       });
//     }
//   }

//   Future<void> _pause() async {
//     await Audiocontroller.I.pause();
//     setState(() {
//       _isPlaying = false;
//       _audioStatus = "Paused";
//     });
//   }

//   Future<void> _stopAudio() async {
//     await Audiocontroller.I.stop();
//     setState(() {
//       _isPlaying = false;
//       _audioStatus = "Stopped";
//     });
//   }

//   // ---------- TIMER ----------
//   void _startTimer() {
//     if (_selected.inSeconds <= 0) return;

//     _timer?.cancel();
//     setState(() {
//       _remaining = _selected;
//       _running = true;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (t) async {
//       if (!mounted) return;

//       if (_remaining.inSeconds <= 1) {
//         t.cancel();
//         setState(() {
//           _remaining = Duration.zero;
//           _running = false;
//         });

//         // ✅ IMPORTANT: stop audio when timer finishes
//         await _stopAudio();

//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("Timer finished — playback stopped.")),
//           );
//         }
//       } else {
//         setState(() {
//           _remaining = Duration(seconds: _remaining.inSeconds - 1);
//         });
//       }
//     });
//   }

//   void _stopTimer() {
//     _timer?.cancel();
//     setState(() {
//       _running = false;
//       _remaining = Duration.zero;
//     });
//   }

//   Future<void> _pickTime() async {
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay(
//         hour: _selected.inHours.clamp(0, 23),
//         minute: _selected.inMinutes.remainder(60),
//       ),
//       helpText: "Select timer duration (HH:MM)",
//     );
//     if (picked == null) return;

//     setState(() {
//       _selected = Duration(hours: picked.hour, minutes: picked.minute);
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
//   }

//   @override
//   Widget build(BuildContext context) {
//     const green = Color(0xFF2ECC71);
//     const border = Color(0xFF2B2F39);

//     final showTime = _running ? _remaining : _selected;

//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               'assets/image/sleep_bg.jpg',
//               fit: BoxFit.cover,
//             ),
//           ),
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Color(0xAA000000),
//                     Color(0x55000000),
//                     Color(0xCC000000),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 6),
//                   const Text(
//                     "Fall asleep fast",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 42,
//                       fontWeight: FontWeight.w800,
//                       height: 1.1,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     "Set audiobook + timer on the same screen.\nTimer ends = playback stops.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Color(0xFFE6E6E6),
//                       fontSize: 14,
//                       height: 1.4,
//                     ),
//                   ),
//                   const SizedBox(height: 18),

//                   // ✅ AUDIO CARD
//                   _GlassCard(
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               width: 48,
//                               height: 48,
//                               decoration: BoxDecoration(

//                                 borderRadius: BorderRadius.circular(14),
//                                 border: Border.all(color: border),
//                               ),
//                               child: const Icon(
//                                 Icons.nightlight_round,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             const Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     "Sleep.mp3",
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w900,
//                                     ),
//                                   ),
//                                   SizedBox(height: 2),
//                                   Text(
//                                     "assets/audio/sleep.mp3",
//                                     style: TextStyle(
//                                       color: Color(0xFFB8BCC4),
//                                       fontSize: 12,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         Row(
//                           children: [
//                             const Text("Audio:", style: TextStyle(color: Color(0xFFB8BCC4))),
//                             const SizedBox(width: 8),
//                             Text(_audioStatus, style: const TextStyle(color: Colors.white)),
//                           ],
//                         ),
//                         const SizedBox(height: 8),

//                         Row(
//                           children: [
//                             const Icon(Icons.volume_down_rounded, color: Color(0xFFB8BCC4)),
//                             Expanded(
//                               child: Slider(
//                                 value: _volume,
//                                 min: 0,
//                                 max: 1,
//                                 onChanged: (v) async {
//                                   setState(() => _volume = v);
//                                   await Audiocontroller.I.setVolume(v);
//                                 },
//                               ),
//                             ),
//                             const Icon(Icons.volume_up_rounded, color: Color(0xFFB8BCC4)),
//                           ],
//                         ),
//                         const SizedBox(height: 6),

//                         Row(
//                           children: [
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: _isPlaying ? null : _play,
//                                 icon: const Icon(Icons.play_arrow_rounded),
//                                 label: const Text("Play"),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: green,
//                                   foregroundColor: Colors.white,
//                                   padding: const EdgeInsets.symmetric(vertical: 14),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: _isPlaying ? _pause : null,
//                                 icon: const Icon(Icons.pause_rounded),
//                                 label: const Text("Pause"),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: const Color(0xFF2B2F39),
//                                   foregroundColor: Colors.white,
//                                   padding: const EdgeInsets.symmetric(vertical: 14),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 10),
//                         SizedBox(
//                           width: double.infinity,
//                           child: OutlinedButton.icon(
//                             onPressed: _stopAudio,
//                             icon: const Icon(Icons.stop_rounded),
//                             label: const Text("Stop"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: Colors.white,
//                               side: const BorderSide(color: border),
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   // ✅ TIMER CARD
//                   _GlassCard(
//                     child: Column(
//                       children: [
//                         const Text("Timer", style: TextStyle(color: Color(0xFFB8BCC4))),
//                         const SizedBox(height: 8),
//                         Text(
//                           _fmt(showTime),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 44,
//                             fontWeight: FontWeight.w900,
//                             letterSpacing: 1.0,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         SizedBox(
//                           width: double.infinity,
//                           child: OutlinedButton.icon(
//                             onPressed: _running ? null : _pickTime,
//                             icon: const Icon(Icons.edit_rounded),
//                             label: const Text("Change time"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: Colors.white,
//                               side: const BorderSide(color: border),
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 12),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: _running ? null : _startTimer,
//                                 icon: const Icon(Icons.play_arrow_rounded),
//                                 label: const Text("Start"),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: green,
//                                   foregroundColor: Colors.white,
//                                   padding: const EdgeInsets.symmetric(vertical: 14),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: ElevatedButton.icon(
//                                 onPressed: _running ? _stopTimer : null,
//                                 icon: const Icon(Icons.stop_rounded),
//                                 label: const Text("Stop"),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: const Color(0xFF2B2F39),
//                                   foregroundColor: Colors.white,
//                                   padding: const EdgeInsets.symmetric(vertical: 14),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),

//                   const Spacer(),
//                   const Text(
//                     "Tip: Keep volume low for faster sleep.",
//                     style: TextStyle(color: Color(0xFFB8BCC4)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _GlassCard extends StatelessWidget {
//   final Widget child;
//   const _GlassCard({required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(

//         borderRadius: BorderRadius.circular(22),
//         border: Border.all(color: const Color(0xFF2B2F39)),
//       ),
//       child: child,
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'audiocontroller.dart';
import 'timer_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SleepSessionScreen(),
    );
  }
}

class SleepSessionScreen extends StatefulWidget {
  const SleepSessionScreen({super.key});

  @override
  State<SleepSessionScreen> createState() => _SleepSessionScreenState();
}

class _SleepSessionScreenState extends State<SleepSessionScreen> {
  // asset (controller will normalize)
  static const String assetPath = 'assets/audio/sleep.mp3';

  // audio
  bool _isPlaying = false;
  String _audioStatus = "Paused/Stopped";
  double _volume = 0.6;

  // timer
  final SleepTimerController _timerCtrl = SleepTimerController();
  Duration _selected = const Duration(minutes: 20);
  Duration _remaining = Duration.zero;

  @override
  void dispose() {
    _timerCtrl.dispose();
    Audiocontroller.I.stop();
    super.dispose();
  }

  // ---------- AUDIO ----------
  Future<void> _play() async {
    try {
      await Audiocontroller.I.playAsset(assetPath, volume: _volume);
      setState(() {
        _isPlaying = true;
        _audioStatus = "Playing";
      });
    } catch (e) {
      setState(() {
        _isPlaying = false;
        _audioStatus = "ERROR (see console)";
      });
    }
  }

  Future<void> _pause() async {
    await Audiocontroller.I.pause();
    setState(() {
      _isPlaying = false;
      _audioStatus = "Paused";
    });
  }

  Future<void> _stopAudio() async {
    await Audiocontroller.I.stop();
    setState(() {
      _isPlaying = false;
      _audioStatus = "Stopped";
    });
  }

  // ---------- TIMER ----------
  void _startTimer() {
    _timerCtrl.start(
      duration: _selected,
      onTick: (rem) {
        if (!mounted) return;
        setState(() => _remaining = rem);
      },
      onFinished: () async {
        // ✅ stop music when timer finishes
        await _stopAudio();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Timer finished — playback stopped.")),
        );
      },
    );
    setState(() {}); // refresh buttons state
  }

  void _stopTimer() {
    _timerCtrl.stop();
    setState(() {
      _remaining = Duration.zero;
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: _selected.inHours.clamp(0, 23),
        minute: _selected.inMinutes.remainder(60),
      ),
      helpText: "Select timer duration (HH:MM)",
    );
    if (picked == null) return;

    setState(() {
      _selected = Duration(hours: picked.hour, minutes: picked.minute);
      if (!_timerCtrl.isRunning) _remaining = Duration.zero;
    });
  }

  String _fmt(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);

    if (h > 0) {
      return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
    }
    return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }
  

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2ECC71);
    const border = Color(0xFF2B2F39);Center(
  child: Image.asset(
    'assets/image/logo.jpg',
    width: 120,
    height: 120,
    errorBuilder: (context, error, stack) {
      return Text(
        "LOGO NOT FOUND: $error",
        style: const TextStyle(color: Colors.red),
        textAlign: TextAlign.center,
      );
    },
  ),
    );

    const glass = Color(0xBF0F1115);

    final showTime = _timerCtrl.isRunning
        ? _remaining
        : (_remaining == Duration.zero ? _selected : _remaining);

    return Scaffold(
      body: Stack(
        
        children: [
          Positioned.fill(
            child: Image.asset('assets/image/sleep_bg.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xAA000000),
                    Color(0x55000000),
                    Color(0xCC000000),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
              child: Column(
                children: [
                  const SizedBox(height: 6),
                  const Text(
                    "Fall asleep fast",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Audio + Timer on one screen.\nTimer ends = music stops.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFE6E6E6),
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // ========= AUDIO CARD =========
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: glass,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: const Color(0x1FFFFFFF),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: border),
                              ),
                              child: const Icon(
                                Icons.nightlight_round,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Sleep.mp3",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    "assets/audio/sleep.mp3",
                                    style: TextStyle(
                                      color: Color(0xFFB8BCC4),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Text(
                              "Audio:",
                              style: TextStyle(color: Color(0xFFB8BCC4)),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _audioStatus,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.volume_down_rounded,
                              color: Color(0xFFB8BCC4),
                            ),
                            Expanded(
                              child: Slider(
                                value: _volume,
                                min: 0,
                                max: 1,
                                onChanged: (v) async {
                                  setState(() => _volume = v);
                                  await Audiocontroller.I.setVolume(v);
                                },
                              ),
                            ),
                            const Icon(
                              Icons.volume_up_rounded,
                              color: Color(0xFFB8BCC4),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _isPlaying ? null : _play,
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: const Text("Play"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: green,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _isPlaying ? _pause : null,
                                icon: const Icon(Icons.pause_rounded),
                                label: const Text("Pause"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2B2F39),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _stopAudio,
                            icon: const Icon(Icons.stop_rounded),
                            label: const Text("Stop"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: border),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ========= TIMER CARD =========
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: glass,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: border),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Timer",
                          style: TextStyle(color: Color(0xFFB8BCC4)),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _fmt(showTime),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 44,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _timerCtrl.isRunning ? null : _pickTime,
                            icon: const Icon(Icons.edit_rounded),
                            label: const Text("Change time"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: border),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _timerCtrl.isRunning
                                    ? null
                                    : _startTimer,
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: const Text("Start"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: green,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: _timerCtrl.isRunning
                                    ? _stopTimer
                                    : null,
                                icon: const Icon(Icons.stop_rounded),
                                label: const Text("Stop"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2B2F39),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                  const Text(
                    "Tip: Keep volume low for faster sleep.",
                    style: TextStyle(color: Color(0xFFB8BCC4)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
