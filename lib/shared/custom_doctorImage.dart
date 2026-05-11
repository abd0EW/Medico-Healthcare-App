import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class DoctorHeaderImage extends StatefulWidget {
  final String imagePath;
  bool? disfavo = true;
  DoctorHeaderImage({super.key, required this.imagePath, this.disfavo});

  @override
  State<DoctorHeaderImage> createState() => _DoctorHeaderImageState();
}

class _DoctorHeaderImageState extends State<DoctorHeaderImage> {
  bool favo = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: CachedNetworkImage(
              imageUrl: widget.imagePath,
              height: 300,
              fit: BoxFit.fill,
            ),
          ),
        ),
        widget.disfavo!
            ? Positioned(
                top: 20,
                right: 10,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: favo == false
                        ? Icon(Icons.favorite_border, color: Colors.blue)
                        : Icon(Icons.favorite_outlined, color: Colors.blue),
                    onPressed: () {
                      setState(() {
                        favo = !favo;
                      });
                    },
                  ),
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
