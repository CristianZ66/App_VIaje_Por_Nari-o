import 'package:flutter/material.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> images;
  const ImageCarousel({super.key, required this.images});

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _previousImage() {
    if (_currentPage > 0) {
      _controller.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _nextImage() {
    if (_currentPage < widget.images.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (_, index) {
              return Image.asset(widget.images[index], fit: BoxFit.cover);
            },
          ),
        ),
        // Flechas de navegación
        Positioned(
          left: 16,
          top: 100,
          child: IconButton(
            iconSize: 32,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: _previousImage,
          ),
        ),
        Positioned(
          right: 16,
          top: 100,
          child: IconButton(
            iconSize: 32,
            icon: const Icon(Icons.arrow_forward, color: Colors.white),
            onPressed: _nextImage,
          ),
        ),
      ],
    );
  }
}
