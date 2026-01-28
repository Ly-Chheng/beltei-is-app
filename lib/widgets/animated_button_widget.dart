import 'package:flutter/material.dart';

class AnimatedButton extends StatefulWidget {
  final Color color;
  final double borderWidth;
  final Color boderColor;
  final Widget child;
  final bool enabled;
  final double width;
  final int duration;
  final double height;
  final Color disabledColor;
  final double borderRadius;
  final VoidCallback onPressed;
  final ShadowDegree shadowDegree;
  final Color shadowColor;

  const AnimatedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.height = 40,
    this.width = double.infinity,
    this.duration = 70,
    this.enabled = true,
    this.borderRadius = 20,
    this.color = Colors.blue,
    this.disabledColor = Colors.white70,
    this.shadowDegree = ShadowDegree.light,
    this.shadowColor = const Color.fromARGB(255, 217, 217, 217),
    this.borderWidth = 0,
    this.boderColor = Colors.white,
  });

  @override
  // ignore: library_private_types_in_public_api
  _AnimatedButtonState createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> {
  static const Curve _curve = Curves.easeIn;
  static const double _shadowHeight = 4;
  double _position = 4;

  @override
  Widget build(BuildContext context) {
    final double height = widget.height - _shadowHeight;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapDown: widget.enabled ? _pressed : null,
      onTapUp: widget.enabled ? _unPressedOnTapUp : null,
      onTapCancel: widget.enabled ? _unPressed : null,
      onTap: () => setState(() {
        _position = 0;
      }),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double actualWidth = widget.width == double.infinity ? constraints.maxWidth : widget.width;

          return Container(
            width: actualWidth,
            height: height + _shadowHeight,
            decoration: BoxDecoration(
              borderRadius: _getBorderRadius(),
            ),
            child: Stack(
              children: <Widget>[
                Positioned(
                  bottom: 0,
                  child: Container(
                    height: height,
                    width: actualWidth,
                    decoration: BoxDecoration(
                      color: widget.shadowColor,
                      borderRadius: _getBorderRadius(),
                    ),
                  ),
                ),
                AnimatedPositioned(
                  curve: _curve,
                  duration: Duration(milliseconds: widget.duration),
                  bottom: _position,
                  // bottom: _position ,
                  child: Container(
                    height: height,
                    width: actualWidth,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: widget.borderWidth == 0
                          ? null
                          : Border.all(
                              strokeAlign: BorderSide.strokeAlignCenter,
                              color: widget.boderColor,
                              width: widget.borderWidth,
                            ),
                      color: widget.enabled ? widget.color : widget.disabledColor,
                      borderRadius: _getBorderRadius(),
                    ),
                    child: Center(child: widget.child),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _pressed(TapDownDetails _) {
    setState(() {
      _position = 0;
    });
  }

  void _unPressedOnTapUp(TapUpDetails _) {
    setState(() {
      _position = 4;
    });
    Future.delayed(Duration(milliseconds: widget.duration), () {
      widget.onPressed();
      _unPressed();
    });
  }

  void _unPressed() {
    setState(() {
      _position = 4;
    });
  }

  BorderRadius? _getBorderRadius() {
    return BorderRadius.circular(widget.borderRadius);
  }
}

Color darken(Color color, ShadowDegree degree) {
  double amount = degree == ShadowDegree.dark ? 0.3 : 0.12;
  final hsl = HSLColor.fromColor(color);
  final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

  return hslDark.toColor();
}

enum ShadowDegree { light, dark }
