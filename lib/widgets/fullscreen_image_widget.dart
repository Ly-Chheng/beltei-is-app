import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

void showFullScreenImage(String imageUrl, String typeImage) {
  // We use Get.dialog to avoid a full page route, keeping it as an overlay
  Get.dialog(
    _FacebookStyleOverlay(imageUrl: imageUrl, typeImage: typeImage),
    barrierColor: Colors.transparent,
    useSafeArea: false,
  );
}

class _FacebookStyleOverlay extends StatefulWidget {
  final String imageUrl;
  final String typeImage;
  const _FacebookStyleOverlay({required this.imageUrl, required this.typeImage});

  @override
  State<_FacebookStyleOverlay> createState() => _FacebookStyleOverlayState();
}

class _FacebookStyleOverlayState extends State<_FacebookStyleOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _dragOffset = Offset.zero;
  double _opacity = 1.0;
  double _scale = 1.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _controller.addListener(() {
      setState(() {
        // When the animation runs, we move from the "stuck" position back to center
        _dragOffset = Offset.lerp(_dragOffset, Offset.zero, _controller.value)!;
        _opacity = lerpDouble(_opacity, 1.0, _controller.value)!;
        _scale = lerpDouble(_scale, 1.0, _controller.value)!;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (_controller.isAnimating) return;
    setState(() {
      _dragOffset += details.delta;
      // Change opacity based on distance (max 400px for transparent)
      _opacity = (1 - (_dragOffset.dy.abs() / 400)).clamp(0.0, 1.0);
      _scale = (1 - (_dragOffset.dy.abs() / 2000)).clamp(0.85, 1.0);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    // If flicked fast or dragged far enough (150px)
    if (_dragOffset.dy.abs() > 150 || details.primaryVelocity!.abs() > 800) {
      // Exit animation: Slide the image out completely
      final exitDirection = _dragOffset.dy > 0 ? 1000.0 : -1000.0;

      setState(() {
        _dragOffset = Offset(0, exitDirection);
        _opacity = 0;
      });

      // Give it a moment to slide before removing the overlay
      Future.delayed(const Duration(milliseconds: 200), () => Get.back());
    } else {
      // SNAP BACK: The image glides back to the center
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withOpacity(_opacity),
      child: Stack(
        children: [
          GestureDetector(
            onVerticalDragUpdate: _handleDragUpdate,
            onVerticalDragEnd: _handleDragEnd,
            child: Container(
              color: Colors.transparent,
              child: Center(
                child: Transform.translate(
                  offset: _dragOffset,
                  child: Transform.scale(
                    scale: _scale,
                    child: Hero(
                      tag: widget.imageUrl,
                      child: PhotoView(
                        imageProvider: _getImageProvider(),
                        backgroundDecoration: const BoxDecoration(color: Colors.transparent),
                        minScale: PhotoViewComputedScale.contained,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 10,
            child: CloseButton(color: Colors.white.withOpacity(_opacity), onPressed: () => Get.back()),
          ),
        ],
      ),
    );
  }

  ImageProvider _getImageProvider() {
    if (widget.imageUrl.isEmpty) return const AssetImage('assets/images/others/user_profile.jpg');
    return widget.typeImage == 'asset' ? AssetImage(widget.imageUrl) : NetworkImage(widget.imageUrl) as ImageProvider;
  }

  double? lerpDouble(double a, double b, double t) => a + (b - a) * t;
}
