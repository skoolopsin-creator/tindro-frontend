import 'package:flutter/material.dart';

class PhotoSlider extends StatefulWidget {
   final List<String> images;
  const PhotoSlider({
    super.key,
    required this.images,
  });
  @override
  State<PhotoSlider> createState() => _PhotoSliderState();
}

class _PhotoSliderState extends State<PhotoSlider> {
  final PageController _controller = PageController();
  int index = 0;


  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 380,
        alignment: Alignment.center,
        child: const Icon(
          Icons.person,
          size: 120,
          color: Colors.grey,
        ),
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 380,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => index = i),
             itemCount: widget.images.length,
            itemBuilder: (_, i) => ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(  widget.images[i], fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.images.length,
            (i) => Container(
              width: i == index ? 20 : 6,
              height: 6,
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        )
      ],
    );
  }
}
