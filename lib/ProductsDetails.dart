import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import './data/model/listing_model.dart'; // ✅ import your ListingModel

class ProductsDetails extends StatelessWidget {
  final ListingModel product;

  const ProductsDetails({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final images = product.images.isNotEmpty
        ? product.images // ✅ use database images
        : [
      "assets/images/image (1).png",
      "assets/images/image (2).png",
      "assets/images/image (3).png",
      "assets/images/image (4).png",
    ];

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Image carousel
            Stack(
              children: [
                SizedBox(
                  height: 300,
                  child: PageView(
                    children: images
                        .map((img) => img.startsWith("assets/")
                        ? Image.asset(img, fit: BoxFit.cover)
                        : Image.file(
                      File(img),
                      fit: BoxFit.cover,
                    ))
                        .toList(),
                  ),
                ),

                // Back button
                Positioned(
                  top: 40,
                  left: 16,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                // Share button
                Positioned(
                  top: 40,
                  right: 70,
                  child: IconButton(
                    icon: SvgPicture.asset("assets/images/vector/Share.svg"),
                    onPressed: () {},
                  ),
                ),

                // Favorite button
                Positioned(
                  top: 40,
                  right: 16,
                  child: IconButton(
                    icon: SvgPicture.asset("assets/images/vector/product_heart.svg"),
                    onPressed: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 🖼️ Small image previews
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: images[index].startsWith("assets/")
                          ? Image.asset(images[index],
                          width: 80, height: 80, fit: BoxFit.cover)
                          : Image.file(
                        File(images[index]),
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // 📝 Title + description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.itemName,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black87, height: 1.4),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 📌 Product details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Product details:",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _detailRow("Price", "USD ${product.price}", negotiable: product.isNegotiable),
                  _detailRow("Condition", product.condition),
                  _detailRow("Category", product.category),
                  _detailRow("Location", product.location),
                  _detailRow("Material", product.material ?? "-"),
                  _detailRow("Color", product.color ?? "-"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 👤 Seller details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Seller details:",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundImage: AssetImage("assets/images/SellerPic.png"),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Ahmed Khan",
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          Text("Joined Since ${"2025"}",
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 📝 Seller's note
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Seller's note",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    (product.note != null && product.note!.isNotEmpty)
                        ? product.note!
                        : "No note provided by the seller.", // ✅ default note
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 30),

            // ✅ Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 48),
              child: Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF32B780),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {},
                    child: const Text("CHAT WITH SELLER",
                        style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const Text("REPORT",
                          style: TextStyle(color: Color(0xFF32B780))),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool negotiable = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
          if (negotiable)
            Container(
              margin: const EdgeInsets.only(right: 6),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text("Negotiable",
                  style: TextStyle(fontSize: 12, color: Color(0xFF32B780))),
            ),
          Text(value,
              style:
              const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
