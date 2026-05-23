import 'package:flutter/material.dart';
import 'package:beltei_is_app/utils/app_color.dart';
import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:get/get.dart';

class CustomRefreshDataWidget extends StatefulWidget {
  final Future<void> Function() onRefresh;
  final Widget child;

  const CustomRefreshDataWidget({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  @override
  State<CustomRefreshDataWidget> createState() => _CustomRefreshDataWidgetState();
}

class _CustomRefreshDataWidgetState extends State<CustomRefreshDataWidget> with TickerProviderStateMixin {
  double _dragOffset = 0.0;
  bool _isRefreshing = false;

  late AnimationController _resetController;
  late AnimationController _rotateController;

  static const double _maxDrag = 100.0;
  static const double _refreshTrigger = 50.0;

  @override
  void initState() {
    super.initState();

    _resetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
  }

  @override
  void dispose() {
    _resetController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  Future<void> _animateTo(double target) async {
    final animation = Tween<double>(
      begin: _dragOffset,
      end: target,
    ).animate(
      CurvedAnimation(
        parent: _resetController,
        curve: Curves.easeOutCubic,
      ),
    );

    void listener() {
      if (mounted) {
        setState(() {
          _dragOffset = animation.value;
        });
      }
    }

    animation.addListener(listener);

    await _resetController.forward(from: 0);

    animation.removeListener(listener);
  }

  Future<void> _handleRefresh() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    _rotateController.repeat();

    try {
      await widget.onRefresh();
    } catch (e) {
      debugPrint("Refresh Error: $e");
    }

    if (!mounted) return;
    await Future.delayed(const Duration(milliseconds: 150));

    if (!mounted) return;
    _rotateController.stop();
    await _animateTo(0.0);

    if (mounted) {
      setState(() {
        _isRefreshing = false;
      });
    }
  }

  void _handleDrag(double delta) {
    if (_isRefreshing || _resetController.isAnimating) return;

    setState(() {
      _dragOffset = (_dragOffset + delta).clamp(0.0, _maxDrag);
    });
  }

  void _handleRelease() {
    if (_isRefreshing) return;

    if (_dragOffset >= _refreshTrigger) {
      _handleRefresh();
    } else {
      _animateTo(0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        /// Pull Down
        if (notification is ScrollUpdateNotification) {
          if (notification.metrics.pixels < 0 && notification.scrollDelta != null && notification.scrollDelta! < 0) {
            _handleDrag(notification.scrollDelta!.abs() * 0.6);
          }
        }

        /// Release
        if (notification is ScrollEndNotification) {
          _handleRelease();
        }

        return false;
      },
      child: Stack(
        children: [
          /// Refresh Indicator
          Positioned(
            top: 24,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 180),
                opacity: (_dragOffset > 15 || _isRefreshing) ? 1.0 : 0.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RotationTransition(
                      turns: _isRefreshing ? _rotateController : (_dragOffset > 15 ? AlwaysStoppedAnimation(_dragOffset / 100) : AlwaysStoppedAnimation(0)),
                      child: _isRefreshing
                          ? Icon(
                              Icons.sync_rounded,
                              color: AppColor().primaryColor,
                              size: 22,
                            )
                          : (_dragOffset > 15
                              ? Icon(
                                  Icons.sync_rounded,
                                  color: AppColor().primaryColor,
                                  size: 22,
                                )
                              : const SizedBox()),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isRefreshing ? "refreshing_data".tr : (_dragOffset > 15 ? "pull_to_refresh".tr : ""),
                      style: TextStyle(
                        fontFamily: AppFontStyle().fontMedium,
                        fontSize: 13,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// Content
          AnimatedContainer(
            duration: const Duration(milliseconds: 80),
            curve: Curves.linear,
            transform: Matrix4.translationValues(
              0,
              _dragOffset.clamp(0.0, 50.0),
              0,
            ),
            child: widget.child,
          ),
        ],
      ),
    );
  }
}
