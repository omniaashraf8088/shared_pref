import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_pref/Home_screen.dart';

class StopWatchStudingTime extends StatefulWidget {
  const StopWatchStudingTime({super.key});

  @override
  State<StopWatchStudingTime> createState() => _StopWatchStudingTimeState();
}

class _StopWatchStudingTimeState extends State<StopWatchStudingTime> {
  final List<int> laps = <int>[];
  int milliseconds = 0;
  Timer? timer;
  bool isRunning = false;
  double itemHeight = 68;
  final scrollController = ScrollController();

  void start() {
    timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        milliseconds += 100;
      });
    });
    setState(() {
      isRunning = true;
    });
  }

  void lap() {
    setState(() {
      if (isRunning) {
        laps.add(milliseconds);
        // Don't reset milliseconds for lap - keep timer running
      }
    });
    scrollController.animateTo(
      itemHeight * laps.length,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
  }

  void stop() {
    if (isRunning) {
      timer?.cancel();
      setState(() {
        isRunning = false;
      });
    }
  }

  void reset() {
    timer?.cancel();
    setState(() {
      isRunning = false;
      milliseconds = 0;
      laps.clear();
    });
  }

  String formatTime(int ms) {
    final totalSeconds = ms / 1000;
    final minutes = (totalSeconds / 60).floor();
    final seconds = (totalSeconds % 60).floor();
    final millis = ((ms % 1000) / 100).floor();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}.${millis}';
  }

  @override
  void dispose() {
    timer?.cancel();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
        ),
       
        centerTitle: true,
        title: const Text('Stopwatch'),
        backgroundColor: Colors.brown[400],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.brown[300],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Lap ${laps.length + 1}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    formatTime(milliseconds),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        onPressed: !isRunning ? start : null,
                        child: const Text('Start'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: isRunning ? stop : null,
                        child: const Text('Stop'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        onPressed: isRunning ? lap : null,
                        child: const Text('Lap'),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        onPressed: reset,
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: laps.isEmpty
                ? const Center(
                    child: Text(
                      'No laps recorded',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : Scrollbar(
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: laps.length,
                      itemExtent: itemHeight,
                      itemBuilder: (context, index) {
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 50,
                          ),
                          title: Text('Lap ${index + 1}'),
                          subtitle: Text(formatTime(laps[index])),
                          trailing: index % 2 == 0
                              ? const Icon(
                                  Icons.arrow_upward,
                                  color: Colors.green,
                                )
                              : const Icon(
                                  Icons.arrow_downward,
                                  color: Colors.red,
                                ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
