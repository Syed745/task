// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:task/model/procduct_detail.dart';

import '../favorite_screen/widget/favorite_manager.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProcductDetail? product;

  const ProductDetailScreen({super.key, this.product});

  @override
  Widget build(BuildContext context) {
    if (product == null) {
      return const Scaffold(
        body: Center(
          child: Text(
            "Product details not available.",
            style: TextStyle(fontSize: 16, color: Colors.red),
          ),
        ),
      );
    }

    final gallery = product!.images;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Product Details',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top image banner
            Image.network(
              product!.thumbnail,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row with heart icon
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          "Product Details:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          FavouriteManager.isFavourite(product!)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          if (FavouriteManager.isFavourite(product!)) {
                            FavouriteManager.removeFromFavourites(product!);
                          } else {
                            FavouriteManager.addToFavourites(product!);
                          }
                          (context as Element).markNeedsBuild(); // refresh icon
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _buildRow("Name", product!.title),
                  _buildRow("Price", "\$${product!.price}"),
                  _buildRow("Category", product!.category),
                  _buildRow("Brand", product!.brand.toString()),

                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Text(
                        "Rating : ",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      Text(
                        product!.rating.toString(),
                        style: const TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                            color: Colors.black87),
                      ),
                      const SizedBox(width: 4),
                      ...List.generate(
                        5,
                        (index) => Icon(
                          index < product!.rating.floor()
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 16,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  _buildRow("Stock", product!.stock.toString()),

                  const SizedBox(height: 12),
                  const Text("Description :",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    product!.description,
                    style: const TextStyle(fontSize: 14),
                  ),

                  const SizedBox(height: 16),
                  const Text("Product Gallery :",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                ],
              ),
            ),

            // Gallery Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                itemCount: gallery.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      gallery[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          text: "$label : ",
          style: const TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black, fontSize: 14),
          children: [
            TextSpan(
              text: value,
              style: const TextStyle(
                  fontWeight: FontWeight.normal, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
