import 'package:flutter/material.dart';

class ExtraAns extends StatefulWidget {
  @override
  _ExtraAnsState createState() => _ExtraAnsState();
}

class _ExtraAnsState extends State<ExtraAns> {
  final ScrollController _scrollController = ScrollController();

  final int totalFrames = 147;
  List<Image> _images = [];
  int _currentFrame = 0;

  @override
  void initState() {
    super.initState();
    _loadImages();

    _scrollController.addListener(() {
      double progress =
          _scrollController.offset /
          (_scrollController.position.maxScrollExtent + 1);

      int frame = (progress * (totalFrames - 1))
          .clamp(0, totalFrames - 1)
          .toInt();

      if (frame != _currentFrame) {
        setState(() => _currentFrame = frame);
      }
    });

    print(_images.length);
  }

  void _loadImages() {
    for (int i = 1; i <= totalFrames; i++) {
      String num = i.toString().padLeft(4, '0'); // 0001–0147
      _images.add(
        Image.network(
          'https://www.apple.com/105/media/us/airpods-pro/2019/1299e2f5_9206_4470_b28e_08307a42f19b/anim/sequence/large/01-hero-lightpass/$num.jpg',
          fit: BoxFit.cover,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll Animation')),

      // ⚠ Only ONE image shown
      body: Stack(
        children: [
          Center(child: _images[_currentFrame]),

          // Invisible scroll area controlling animation
          Positioned.fill(
            child: ListView.builder(
              controller: _scrollController,
              itemCount:80,
              itemBuilder: (_, __) => Container(height: 100),
            ),
          ),
        ],
      ),
    );
  }
}
