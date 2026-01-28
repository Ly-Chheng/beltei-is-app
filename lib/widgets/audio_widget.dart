import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlayerWidget extends StatefulWidget {
  final List<String> audioUrls;
  final AudioPlayer player;

  const PlayerWidget({super.key, required this.audioUrls, required this.player});

  @override
  State<PlayerWidget> createState() => _PlayerWidgetState();
}

class _PlayerWidgetState extends State<PlayerWidget> {
  final audioController = Get.find<AudioPlayerController>();

  Map<int, AudioPlayer> players = {};
  Map<int, PlayerState> states = {};
  Map<int, Duration> positions = {};
  Map<int, Duration> durations = {};
  Map<int, double> speeds = {};
  Map<int, String> currentUrls = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.audioUrls.length; i++) {
      players[i] = AudioPlayer();
      states[i] = PlayerState.stopped;
      positions[i] = Duration.zero;
      durations[i] = Duration.zero;
      speeds[i] = 1.0;

      // Setup streams for each player
      _initStreams(i);
      _loadSource(i);
    }
  }

  Future<void> _loadSource(int index) async {
    // Load audio
    await players[index]!.setSourceUrl(widget.audioUrls[index]);

    // Force prepare so duration can be detected
    await players[index]!.resume();
    await players[index]!.pause();
  }

  void _initStreams(int index) {
    final player = players[index]!;

    player.onDurationChanged.listen((d) {
      setState(() => durations[index] = d);
    });

    player.onPositionChanged.listen((p) {
      setState(() => positions[index] = p);
    });

    player.onPlayerComplete.listen((_) async {
      await player.stop();
      setState(() {
        states[index] = PlayerState.stopped;
        positions[index] = Duration.zero;
      });
    });

    player.onPlayerStateChanged.listen((state) {
      setState(() => states[index] = state);
    });
  }

  Future<void> _play(int index) async {
    final current = players[index]!;
    // 1. Pause all other players
    for (final entry in players.entries) {
      final i = entry.key;
      final p = entry.value;
      if (i != index) {
        await p.pause();
        await p.seek(Duration.zero);
        if (!mounted) return;
        setState(() => states[i] = PlayerState.paused);
      }
    }

    // // 2. If this audio was stopped, reload source
    if (states[index] == PlayerState.stopped) {
      await current.setSourceUrl(widget.audioUrls[index]);
    }

    // // 3. Play selected audio
    await current.resume();
    await current.setPlaybackRate(speeds[index]!);

    if (!mounted) return;
    setState(() => states[index] = PlayerState.playing);
  }

  Future<void> _pause(int index) async {
    final player = players[index]!;
    await player.pause();
    setState(() => states[index] = PlayerState.paused);
  }

  @override
  void dispose() {
    players.forEach((_, p) => p.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.audioUrls.length, (index) {
        final playerState = states[index]!;
        final duration = durations[index]!;
        final position = positions[index]!;
        final speed = speeds[index]!;

        double progress = duration.inMilliseconds > 0 ? position.inMilliseconds / duration.inMilliseconds : 0.0;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme().cardTheme,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: AppTheme().skeletonbaseColorTheme, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => playerState == PlayerState.playing ? _pause(index) : _play(index),
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColor().primaryColor,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(playerState == PlayerState.playing ? Icons.pause : Icons.play_arrow, size: 24, color: AppColor().lightCard),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 8,
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0),
                          overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
                          valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
                          showValueIndicator: ShowValueIndicator.never,
                          tickMarkShape: SliderTickMarkShape.noTickMark,
                        ),
                        child: Slider(
                          // value: (audioController.duration.value.inMilliseconds > 0) ? audioController.position.value.inMilliseconds / audioController.position.value.inMilliseconds : 0.0,
                          value: progress,
                          onChanged: (value) {
                            final newPos = Duration(
                              milliseconds: (value * duration.inMilliseconds).round(),
                            );
                            players[index]!.seek(newPos);
                          },
                          activeColor: AppColor().primaryColor,
                          inactiveColor: AppColor().primaryColor.withOpacity(.2),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      // "${_format(audioController.position.value)} / ${_format(audioController.duration.value)}",
                      "${_format(position)} / ${_format(duration)}",
                      style: TextStyle(
                        fontSize: AppFontSize(context).subNormalSize,
                        color: AppTheme().textTheme,
                        fontFamily: AppFontStyle().fontRegular,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              /// Playback speed button (tap to cycle)
              GestureDetector(
                onTap: () {
                  final speeds = [0.5, 1.0, 1.5, 2.0];
                  final currentIndex = speeds.indexOf(speed);
                  final nextIndex = (currentIndex + 1) % speeds.length; // loop back to start
                  final newSpeed = speeds[nextIndex];
                  players[index]!.setPlaybackRate(newSpeed);
                  setState(() => speeds[index] = newSpeed);

                  // Show temporary tooltip
                  final overlay = Overlay.of(context);
                  final renderBox = context.findRenderObject() as RenderBox;
                  final size = renderBox.size;
                  final offset = renderBox.localToGlobal(Offset.zero);

                  OverlayEntry entry = OverlayEntry(
                    builder: (context) => Positioned(
                      left: offset.dx + size.width / 1.1 - 20, // center above button
                      top: offset.dy - 30, // above the button
                      child: Material(
                        color: Colors.transparent,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            "${newSpeed}x",
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    ),
                  );

                  overlay.insert(entry);

                  // Remove after 1 second
                  Future.delayed(const Duration(seconds: 1), () {
                    entry.remove();
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  height: 20,
                  decoration: BoxDecoration(
                    border: Border(left: BorderSide(color: AppTheme().skeletonbaseColorTheme, width: 1)),
                  ),
                  child: Icon(Icons.speed, size: 20, color: AppColor().primaryColor),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inMinutes)}:${two(d.inSeconds % 60)}";
  }
}

class AudioPlayerController extends GetxController {
  RxBool isAudioPlaying = true.obs;
  RxInt currentIndex = 0.obs;

  final duration = Duration.zero.obs;
  final position = Duration.zero.obs;

  final playingIndex = (-1).obs;

  void pauseAll() {
    playingIndex.value = -1;
    isAudioPlaying.value = false;
  }

  void playAt(int index) {
    playingIndex.value = index;
    isAudioPlaying.value = true;
  }

  void play(int index) => playingIndex.value = index;
  void stop() => playingIndex.value = -1;
}
