import 'package:flutter/material.dart';
import 'package:vag2_app/core/constants.dart';

class SmoothRoundedRectangleClipper extends CustomClipper<Path> {
  final BorderRadius borderRadius;

  SmoothRoundedRectangleClipper({required this.borderRadius});

  @override
  Path getClip(Size size) {
    return Path()
      ..addRRect(RRect.fromRectAndCorners(
        Rect.fromLTWH(0, 0, size.width, size.height),
        topLeft: borderRadius.topLeft,
        topRight: borderRadius.topRight,
        bottomLeft: borderRadius.bottomLeft,
        bottomRight: borderRadius.bottomRight,
      ));
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class ImageSlider extends StatefulWidget {
  final List<String> imageAssets;
  final double height;
  final BorderRadius borderRadius;
  final Duration autoPlayInterval;
  final BoxFit imageFit;

  const ImageSlider({
    super.key,
    required this.imageAssets,
    this.height = 180,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
    this.autoPlayInterval = const Duration(seconds: 3),
    this.imageFit = BoxFit.cover,
  });

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _startAutoPlay();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    Future.delayed(widget.autoPlayInterval).then((_) {
      if (mounted) {
        if (_currentPage < widget.imageAssets.length - 1) {
          _currentPage++;
        } else {
          _currentPage = 0;
          // Jump to first page without animation when reaching the end
          _pageController.jumpToPage(0);
        }
        
        if (_currentPage != 0) {
          _pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
          );
        }
        
        _startAutoPlay();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          ClipPath(
            clipper: SmoothRoundedRectangleClipper(
              borderRadius: widget.borderRadius,
            ),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemCount: widget.imageAssets.length,
              itemBuilder: (context, index) {
                return Image.asset(
                  widget.imageAssets[index],
                  fit: widget.imageFit,
                  width: double.infinity,
                );
              },
            ),
          ),
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.imageAssets.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: _currentPage == index ? 20 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: _currentPage == index
                        ? Theme.of(context).primaryColor
                        : AppConstants.getCardColor(context).withOpacity(0.6),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}