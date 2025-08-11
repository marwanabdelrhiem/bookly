import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly/festures/home/ui/manager/best_seller_books_cubit/best_seller_books_cubit.dart';
import 'package:bookly/core/theming/styles.dart';
import '../../../manager/best_seller_books_cubit/best_seller_state.dart';

class BestSellerSection extends StatelessWidget {
  const BestSellerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BestSellerCubit, BestSellerState>(
      builder: (context, state) {
        if (state is BestSellerSuccess) {
          return SliverList(
            delegate: SliverChildListDelegate([
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                child: Text(
                  'Best Seller',
                  style: Styles.textStyle20,
                ),
              ),
              ...List.generate(state.books.length, (index) {
                final book = state.books[index];
                final volumeInfo = book.volumeInfo;
                final imageUrl = volumeInfo?.imageLinks?.thumbnail ?? '';
                final title = volumeInfo?.title ?? 'No Title';
                final author = volumeInfo?.authors?.first ?? 'Unknown';
                final price = book.saleInfo?.listPrice?.amount?.toStringAsFixed(2) ?? 'Free';

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          height: 100,
                          width: 70,
                        )
                            : Container(
                          height: 100,
                          width: 70,
                          color: Colors.grey,
                          child: const Icon(Icons.broken_image),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: Styles.textStyle18.copyWith(fontWeight: FontWeight.w600),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              author,
                              style: const TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '\$$price',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ]),
          );
        } else if (state is BestSellerFailure) {
          return const SliverToBoxAdapter(
            child: Center(child: Text("Error loading best seller books")),
          );
        } else {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        }
      },
    );
  }
}