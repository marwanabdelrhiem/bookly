import 'package:flutter/material.dart';
import 'package:bookly/core/recources/images.dart';
import 'package:bookly/core/theming/styles.dart';
import 'package:bookly/festures/home/ui/view/components/home_screen_widgets/custom.dart';
import 'package:bookly/festures/home/ui/view/components/home_screen_widgets/featured_books_section.dart';
import 'package:bookly/festures/home/ui/view/components/home_screen_widgets/best_seller_section.dart';

class HomeBody extends StatelessWidget {
  HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    Images.logo,
                    height: 20,
                  ),
                   Icon(Icons.search, size: 28),
                ],
              ),
            ),
          ),


          FeaturedBooksSection(),

          BestSellerSection(),
        ],
      ),
    );
  }
}