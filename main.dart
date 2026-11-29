import 'package:flutter/material.dart';
import 'data/fake_streak_repository.dart';
import 'state/streak_controller.dart';
import 'widgets/streak_card.dart';

void main() {
  runApp(const Prep4EStreakApp());
}

class Prep4EStreakApp extends StatelessWidget {
  const Prep4EStreakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prep4E Streak Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const StreakDemoScreen(),
    );
  }
}

class StreakDemoScreen extends StatefulWidget {
  const StreakDemoScreen({super.key});

  @override
  State<StreakDemoScreen> createState() => _StreakDemoScreenState();
}

class _StreakDemoScreenState extends State<StreakDemoScreen> {
  late final StreakController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StreakController(FakeStreakRepository());
    _controller.addListener(_onStateChanged);
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onStateChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final summary = _controller.summary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prep4E — Streak Card'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              children: [
                StreakCard(
                  summary: summary,
                  onPractisedToday: _controller.markPractisedToday,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: () =>
                          _controller.loadSampleScenario(missedYesterday: false),
                      child: const Text('Sample: Active Streak'),
                    ),
                    OutlinedButton(
                      onPressed: () =>
                          _controller.loadSampleScenario(missedYesterday: true),
                      child: const Text('Sample: Missed Day Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}