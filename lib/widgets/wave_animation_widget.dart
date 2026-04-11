// Animation Wave
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:flutter/material.dart';

class WavePulse extends StatefulWidget {
  final double size;
  final Color color;

  const WavePulse({
    super.key,
    this.size = 60,
    required this.color,
  });

  @override
  State<WavePulse> createState() => _WavePulseState();
}

class _WavePulseState extends State<WavePulse> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();

    _scale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _opacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.scale(
            scale: _scale.value,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget accountButton(BuildContext context, VoidCallback onPressed) {
  return Theme(
    data: Theme.of(context).copyWith(splashFactory: NoSplash.splashFactory, highlightColor: Colors.transparent, shadowColor: Colors.transparent),
    child: Transform.translate(
      offset: const Offset(0, 20),
      child: Stack(
        alignment: Alignment.center,
        // clipBehavior: Clip.none,
        children: [
          WavePulse(size: 60, color: Colors.amber.withOpacity(0.9)),
          FloatingActionButton(
            backgroundColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
            onPressed: onPressed,
            child: Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: AppColor().hoverPrimaryColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.amber,
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.person_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
