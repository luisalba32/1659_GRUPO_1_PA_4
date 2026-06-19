import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  late final AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
  }

  Future<void> _playIntroSound() async {
    try {
      // Placeholder audio file – replace with real futuristic chord later
      await _player.setAsset('assets/audio/intro_placeholder.mp3');
      await _player.play();
    } catch (e) {
      // ignore – audio is optional for prototype
    }
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Super AI',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              'Never give up, be a better human than AI',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 24),
            const Text(
              'Respira. Hoy vas a desbloquear una nueva habilidad.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () async {
                await _playIntroSound();
                Navigator.of(context).pushNamed('/avatar');
              },
              child: const Text('Comenzar aventura'),
            ),
          ],
        ),
      ),
    );
  }
}
