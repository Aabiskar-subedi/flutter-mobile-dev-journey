// import 'package:flutter/material.dart';
// import 'package:audioplayers/audioplayers.dart';

// ///  UI + Logic in one file
// class Audiocontroller {
//   Audiocontroller._();
//   static final Audiocontroller I = Audiocontroller._();

//   final AudioPlayer _player = AudioPlayer();
//   bool _configured = false;

//   Future<void> _ensureConfigured() async {
//     if (_configured) return;
//     // Stop when finished (no looping)
//     await _player.setReleaseMode(ReleaseMode.stop);
//     _configured = true;
//   }

//   Future<void> playAsset(String assetPath, {double volume = 1.0}) async {
//     await _ensureConfigured();
//     await _player.setVolume(volume);

//     // For audioplayers, AssetSource expects path relative to /assets
//     // If your asset is assets/audio/sleep.mp3, pass "audio/sleep.mp3".
//     //  We'll accept both and normalize:
//     final normalized = assetPath.startsWith('assets/')
//         ? assetPath.replaceFirst('assets/', '')
//         : assetPath;

//     debugPrint("▶️ playAsset: $normalized  volume=$volume");
//     await _player.play(AssetSource(normalized));
//   }

//   Future<void> setVolume(double v) async {
//     await _ensureConfigured();
//     await _player.setVolume(v);
//   }

//   Future<void> pause() async {
//     await _ensureConfigured();
//     debugPrint("⏸ pause");
//     await _player.pause();
//   }

//   Future<void> stop() async {
//     await _ensureConfigured();
//     debugPrint("⏹ stop");
//     await _player.stop();
//   }

//   Future<void> dispose() async {
//     debugPrint("🧹 dispose player");
//     await _player.dispose();
//   }
// }

// class AudiobookScreen extends StatefulWidget {
//   const AudiobookScreen({super.key});

//   @override
//   State<AudiobookScreen> createState() => _AudiobookScreenState();
// }

// class _AudiobookScreenState extends State<AudiobookScreen> {
//   // You can keep full path; controller will normalize it
//   static const String assetPath = 'assets/audio/sleep.mp3';

//   bool _isPlaying = false;
//   String _statusText = "Status: Paused/Stopped";

//   Future<void> _play() async {
//     try {
//       await Audiocontroller.I.playAsset(assetPath);
//       setState(() {
//         _isPlaying = true;
//         _statusText = "Status: Playing";
//       });
//     } catch (e) {
//       debugPrint("❌ Play error: $e");
//       setState(() {
//         _isPlaying = false;
//         _statusText = "Status: ERROR (see console)";
//       });
//     }
//   }

//   Future<void> _pause() async {
//     try {
//       await Audiocontroller.I.pause();
//       setState(() {
//         _isPlaying = false;
//         _statusText = "Status: Paused";
//       });
//     } catch (e) {
//       debugPrint("❌ Pause error: $e");
//       setState(() => _statusText = "Status: ERROR (see console)");
//     }
//   }

//   Future<void> _stop() async {
//     try {
//       await Audiocontroller.I.stop();
//       setState(() {
//         _isPlaying = false;
//         _statusText = "Status: Stopped";
//       });
//     } catch (e) {
//       debugPrint("❌ Stop error: $e");
//       setState(() => _statusText = "Status: ERROR (see console)");
//     }
//   }

//   @override
//   void dispose() {
//     // Dispose when leaving screen
//     Audiocontroller.I.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     const bg = Color(0xFF0B0E12);
//     const card = Color(0xFF121722);
//     const border = Color(0xFF2B2F39);
//     const green = Color(0xFF2ECC71);

//     return Scaffold(
//       backgroundColor: bg,
//       appBar: AppBar(
//         backgroundColor: bg,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         title: const Text("Audiobook Player"),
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
//                 border: Border.all(color: border),
//               ),
//               child: Column(
//                 children: [
//                   Container(
//                     width: 64,
//                     height: 64,
//                     decoration: BoxDecoration(
//                       color: Colors.amber,
//                       borderRadius: BorderRadius.circular(18),
//                       border: Border.all(color: border),
//                     ),
//                     child: const Icon(
//                       Icons.nightlight_round,
//                       color: Colors.white,
//                       size: 34,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   const Text(
//                     "Sleep.mp3",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                       fontWeight: FontWeight.w900,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   const Text(
//                     assetPath,
//                     style: TextStyle(color: Color(0xFFB8BCC4)),
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     _statusText,
//                     style: const TextStyle(color: Color(0xFFB8BCC4)),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16),

//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: card,
//                 borderRadius: BorderRadius.circular(22),
//                 border: Border.all(color: border),
//               ),
             
//             ),

//             const SizedBox(height: 16),

//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: _isPlaying ? null : _play,
//                     icon: const Icon(Icons.play_arrow_rounded),
//                     label: const Text("Play"),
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
//                     onPressed: _isPlaying ? _pause : null,
//                     icon: const Icon(Icons.pause_rounded),
//                     label: const Text("Pause"),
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

//             const SizedBox(height: 12),

//             SizedBox(
//               width: double.infinity,
//               child: OutlinedButton.icon(
//                 onPressed: _stop,
//                 icon: const Icon(Icons.stop_rounded),
//                 label: const Text("Stop"),
//                 style: OutlinedButton.styleFrom(
//                   foregroundColor: Colors.white,
//                   side: const BorderSide(color: border),
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(16),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class Audiocontroller {
  Audiocontroller._();
  static final Audiocontroller I = Audiocontroller._();

  final AudioPlayer _player = AudioPlayer();
  bool _configured = false;

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _player.setReleaseMode(ReleaseMode.stop);
    _configured = true;
  }

  String _normalizeAssetPath(String assetPath) {
    // Accept both:
    // 1) assets/audio/sleep.mp3
    // 2) audio/sleep.mp3
    return assetPath.startsWith('assets/')
        ? assetPath.replaceFirst('assets/', '')
        : assetPath;
  }

  Future<void> playAsset(String assetPath, {double volume = 1.0}) async {
    await _ensureConfigured();
    await _player.setVolume(volume);

    final normalized = _normalizeAssetPath(assetPath);
    debugPrint("▶️ playAsset: $normalized volume=$volume");

    await _player.play(AssetSource(normalized));
  }

  Future<void> pause() async {
    await _ensureConfigured();
    await _player.pause();
  }

  Future<void> stop() async {
    await _ensureConfigured();
    await _player.stop();
  }

  Future<void> setVolume(double v) async {
    await _ensureConfigured();
    await _player.setVolume(v);
  }
}