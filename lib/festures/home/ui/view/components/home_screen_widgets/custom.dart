import 'package:flutter/material.dart';
import '../../../../../../core/recources/images.dart';

class CustomAppBar extends StatelessWidget {
  final VoidCallback? onSearchPressed;
  final double horizontalPadding;
  final double verticalPadding;

  const CustomAppBar({
    super.key,
    this.onSearchPressed,
    this.horizontalPadding = 30.0,
    this.verticalPadding = 44.0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Image.asset(
            Images.logo,
            height: 32,
            fit: BoxFit.contain,
          ),


          IconButton(
            onPressed: onSearchPressed,
            icon: Icon(
              Icons.search_rounded,
              size: 28,
              color: Theme.of(context).iconTheme.color,
            ),
            splashRadius: 20,
            tooltip: 'Search',
          ),
        ],
      ),
    );
  }
}