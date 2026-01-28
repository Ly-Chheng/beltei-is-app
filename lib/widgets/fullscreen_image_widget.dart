import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class FullScreenImage extends StatelessWidget {
  final String imageUrl;
  final String typeImage;

  const FullScreenImage(
      {super.key, required this.imageUrl, required this.typeImage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Center(
          child: PhotoView(
            imageProvider: imageUrl.isNotEmpty
                ? typeImage == 'asset'
                    ? AssetImage(imageUrl) as ImageProvider
                    : NetworkImage(imageUrl) as ImageProvider
                : AssetImage('assets/images/others/user_profile.jpg')
                    as ImageProvider,
            backgroundDecoration: BoxDecoration(color: Colors.black),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 2,
            loadingBuilder: (context, event) => Center(
              child: CircularProgressIndicator(
                value: event == null
                    ? null
                    : event.cumulativeBytesLoaded /
                        (event.expectedTotalBytes ?? 1),
                strokeWidth: 2,
                color: Colors.blue,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
