import 'package:beltei_is_app/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class CustomImageAlbumView extends StatefulWidget {
  final dynamic albumImages;

  const CustomImageAlbumView({super.key, this.albumImages});

  @override
  State<CustomImageAlbumView> createState() => _CustomImageAlbumViewState();
}

class _CustomImageAlbumViewState extends State<CustomImageAlbumView> {
  late PageController pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (widget.albumImages is List && widget.albumImages.isNotEmpty) {
      pageController = PageController(initialPage: currentIndex);
    }
  }

  void onPageChanged(int index) {
    if (widget.albumImages is! List || widget.albumImages.isEmpty) return;
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "${currentIndex + 1} of ${(widget.albumImages is List) ? widget.albumImages.length : (widget.albumImages is String ? 1 : 0)}",
          style: TextStyle(
            color: Colors.white,
            fontSize: AppFontSize(context).subTitleSize,
            fontFamily: AppFontStyle().fontMedium,
          ),
        ),
      ),
      body: PageView.builder(
          controller: pageController,
          itemCount: widget.albumImages.length,
          onPageChanged: onPageChanged,
          itemBuilder: (context, index) {
            final albumImages = widget.albumImages[index];
            return PhotoView(
              imageProvider: NetworkImage(albumImages.name ?? ''),
              backgroundDecoration: BoxDecoration(color: Colors.black),
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered * 2,
              initialScale: PhotoViewComputedScale.contained,
              loadingBuilder: (context, event) => Center(
                child: CircularProgressIndicator(
                  value: event == null ? null : event.cumulativeBytesLoaded / (event.expectedTotalBytes ?? 1),
                  strokeWidth: 2,
                  color: Colors.blue,
                ),
              ),
            );
          }),
    );
  }
}
