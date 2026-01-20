/* import 'package:flutter/material.dart';

class CategoryTile extends StatelessWidget {
  final String title;
  final String imageUrl;
  final bool isSelected;
  final VoidCallback onTap;

  CategoryTile({
    required this.title,
    required this.imageUrl,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: isSelected ? Colors.grey[200] : Colors.white,
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.asset(imageUrl, height: 50, width: 50),
            SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'mytext.dart';

class CategoryTile extends StatelessWidget {
  final String title;
  final String imageUrl;
  final bool isSelected;
  String arg;

  CategoryTile({
    required this.title,
    required this.imageUrl,
    this.isSelected = false,
    this.arg = '',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      decoration: BoxDecoration(
        color: arg.isNotEmpty && isSelected ? Colors.grey[300] : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SizedBox(
        width: 50,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Container(
                height: 75,
                width: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                    child: Image.network(imageUrl, fit: BoxFit.cover,)),
              ),
            ),
            // CircleAvatar(
            //   radius: 35,
            //   backgroundColor: Colors.white,
            //   backgroundImage: NetworkImage(
            //     imageUrl,
            //   ),
            // ),
            SizedBox(height: 6,),
            HeadText(
              text: title,
              textSize: 12,
              maxLines: 2,
              isTextOverflow: false,
            ),
            SizedBox(height: 8,),
          ],
        ),
      ),
    );
  }
}
