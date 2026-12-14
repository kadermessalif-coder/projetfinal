import 'dart:async';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  Timer? timer;

  int totalSeconds = 900;
  int remainingSeconds = 900;

  bool isRunning = false;

  final Stopwatch stopwatch = Stopwatch();

  void startTimer() {
    if (isRunning || remainingSeconds == 0) return;

    stopwatch.start();

    setState(() {
      isRunning = true;
    });

    timer = Timer.periodic(
      const Duration(milliseconds: 250),
      (timer) {
        final remaining =
            totalSeconds - stopwatch.elapsed.inSeconds;

        if (remaining <= 0) {
          timer.cancel();
          stopwatch.stop();

          setState(() {
            remainingSeconds = 0;
            isRunning = false;
          });

          showFinishedDialog();
        } else if (remaining != remainingSeconds) {
          setState(() {
            remainingSeconds = remaining;
          });
        }
      },
    );
  }

  void pauseTimer() {
    timer?.cancel();
    stopwatch.stop();

    setState(() {
      isRunning = false;
    });
  }

  void resetTimer() {
    timer?.cancel();
    stopwatch.stop();
    stopwatch.reset();

    setState(() {
      remainingSeconds = totalSeconds;
      isRunning = false;
    });
  }

  void changeDuration(int seconds) {
    timer?.cancel();
    stopwatch.stop();
    stopwatch.reset();

    setState(() {
      totalSeconds = seconds;
      remainingSeconds = seconds;
      isRunning = false;
    });
  }

  String formatTime(int seconds) {
    final minutes =
        (seconds ~/ 60).toString().padLeft(2, '0');

    final remaining =
        (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$remaining';
  }

  void showFinishedDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.notifications_active,
            color: AppColors.primary,
            size: 60,
          ),

          title: const Text('Temps écoulé !'),

          content: const Text(
            'Le minuteur est terminé. Vérifiez votre préparation.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                resetTimer();
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = remainingSeconds / totalSeconds;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'Minuteur de cuisson',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(
              Icons.timer_outlined,
              size: 55,
              color: AppColors.primary,
            ),

            const SizedBox(height: 15),

            const Text(
              'Temps de cuisson',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Choisissez la durée et lancez le minuteur.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: AppColors.secondaryText,
              ),
            ),

            const SizedBox(height: 35),

            // Compte à rebours circulaire
            SizedBox(
              width: 240,
              height: 240,

              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 240,
                    height: 240,

                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 14,
                      color: AppColors.primary,
                      backgroundColor: AppColors.lightOrange,
                    ),
                  ),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        formatTime(remainingSeconds),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        remainingSeconds == 0
                            ? 'Terminé'
                            : isRunning
                                ? 'En cours'
                                : stopwatch.elapsedMilliseconds > 0
                                    ? 'En pause'
                                    : 'Prêt',
                        style: const TextStyle(
                          fontSize: 17,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Text(
              'Choisir une durée',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Durées prédéfinies
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,

              children: [
                for (final minutes in [1, 5, 10, 15, 20, 30])
                  ChoiceChip(
                    label: Text('$minutes min'),

                    selected: totalSeconds == minutes * 60,

                    selectedColor: AppColors.lightOrange,

                    onSelected: isRunning
                        ? null
                        : (selected) {
                            if (selected) {
                              changeDuration(minutes * 60);
                            }
                          },
                  ),
              ],
            ),

            const SizedBox(height: 30),

            // Démarrage et pause
            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: remainingSeconds == 0
                    ? null
                    : isRunning
                        ? pauseTimer
                        : startTimer,

                icon: Icon(
                  isRunning
                      ? Icons.pause
                      : Icons.play_arrow,
                ),

                label: Text(
                  isRunning
                      ? 'Pause'
                      : stopwatch.elapsedMilliseconds > 0
                          ? 'Reprendre'
                          : 'Démarrer',

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Réinitialisation
            SizedBox(
              width: double.infinity,
              height: 55,

              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(
                    color: AppColors.primary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: resetTimer,

                icon: const Icon(Icons.refresh),

                label: const Text(
                  'Réinitialiser',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}