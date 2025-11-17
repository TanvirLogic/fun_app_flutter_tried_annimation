import 'package:flutter/material.dart';

class ImageSequenceScroll extends StatefulWidget {
  @override
  _ImageSequenceScrollState createState() => _ImageSequenceScrollState();
}

class _ImageSequenceScrollState extends State<ImageSequenceScroll> {
  // final ScrollController _scrollController = ScrollController();
  // int frame = 1; // current image index
  final int totalFrames = 147;

  List<Image> _images = [];

  int _imageIndex = 0;

  void _loadImage() {
    for (int i = 0; i <= 9; i++) {
      _images.add(image(i));
    }
    for (int i = 10; i <= 99; i++) {
      _images.add(image2(i));
    }
    for (int i = 100; i < totalFrames + 1; i++) {
      _images.add(image3(i));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadImage();
    prinSMS();
  }

  Image image(int image_id) {
    Image finalImage1 = Image.network(
      'https://www.apple.com/105/media/us/airpods-pro/2019/1299e2f5_9206_4470_b28e_08307a42f19b/anim/sequence/large/01-hero-lightpass/000$image_id.jpg',
    );
    return finalImage1;
  }

  Image image2(int image_id) {
    Image finalImage1 = Image.network(
      'https://www.apple.com/105/media/us/airpods-pro/2019/1299e2f5_9206_4470_b28e_08307a42f19b/anim/sequence/large/01-hero-lightpass/00$image_id.jpg',
    );
    return finalImage1;
  }

  Image image3(int image_id) {
    Image finalImage1 = Image.network(
      'https://www.apple.com/105/media/us/airpods-pro/2019/1299e2f5_9206_4470_b28e_08307a42f19b/anim/sequence/large/01-hero-lightpass/0$image_id.jpg',
    );
    return finalImage1;
  }

  void prinSMS() {
    print(_images.length);
    print('This is print');
    print(_images);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fun App'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SizedBox(
        height: 260,
        child: Stack(
          children: [
            /// Main animation image
            // Image.network(
            //   'https://www.apple.com/105/media/us/airpods-pro/2019/1299e2f5_9206_4470_b28e_08307a42f19b/anim/sequence/large/01-hero-lightpass/0001.jpg',
            // ),

            /// Scrollable area (transparent)
            SizedBox(
              child: ListView.builder(
                // controller: _scrollController,
                itemCount: _images.length, // large number to allow scrolling
                itemBuilder: (_, _imageIndex) => _images[_imageIndex+1],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
