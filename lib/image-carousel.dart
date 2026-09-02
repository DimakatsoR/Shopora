import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class ImageCarousel extends StatefulWidget {
  const ImageCarousel({super.key});

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final List<String> imageUrls = [
    "assets/images/image1.png",
    "assets/images/image2.jpg",
    "assets/images/image3.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 280,
        viewportFraction: 0.85, 
        autoPlay: false,
        autoPlayInterval: const Duration(seconds: 10),
        enableInfiniteScroll: false,
        enlargeCenterPage: false,
        initialPage: 0,
      ),
      items: imageUrls.map((url) {
        return Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 5.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              url,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        );
      }).toList(),
    );
  }
}