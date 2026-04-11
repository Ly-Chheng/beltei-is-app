import 'package:flutter/material.dart';

class CustomPullRefresh extends StatefulWidget {
  final Future<void> Function() onRefresh;
  final Widget child;

  const CustomPullRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  @override
  State<CustomPullRefresh> createState() => _CustomPullRefreshState();
}

class _CustomPullRefreshState extends State<CustomPullRefresh> {
  double _pullDistance = 0;
  bool _isRefreshing = false;

  static const double _triggerDistance = 100;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is OverscrollNotification && notification.overscroll < 0 && !_isRefreshing) {
          setState(() {
            _pullDistance += notification.overscroll.abs();
          });
        }

        if (notification is ScrollEndNotification) {
          if (_pullDistance >= _triggerDistance && !_isRefreshing) {
            _startRefresh();
          } else {
            _reset();
          }
        }

        return false;
      },
      child: Stack(
        children: [
          widget.child,

          // 👇 Your custom indicator
          Positioned(
            top: -60 + (_pullDistance / 2).clamp(0, 60),
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedOpacity(
                duration: Duration(milliseconds: 200),
                opacity: _pullDistance > 10 ? 1 : 0,
                child: _isRefreshing ? CircularProgressIndicator() : Icon(Icons.arrow_downward),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _startRefresh() async {
    setState(() => _isRefreshing = true);
    await widget.onRefresh();
    _reset();
  }

  void _reset() {
    setState(() {
      _pullDistance = 0;
      _isRefreshing = false;
    });
  }
}
