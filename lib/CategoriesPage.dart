import 'dart:io';
import 'package:flutter/material.dart';
import '../../data/utils/listing_database_service.dart';
import '../../data/model/listing_model.dart';
import './FormPage.dart';
import 'ProductsDetails.dart';

class CategoriesPage extends StatefulWidget {
  final ListingDatabaseService dbService;

  const CategoriesPage({super.key, required this.dbService});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  late Future<List<ListingModel>> _futureListings;

  @override
  void initState() {
    super.initState();
    _loadListings();
  }

  void _loadListings() {
    setState(() {
      _futureListings = widget.dbService.findAll();
    });
  }

  Future<void> _deleteListing(String id) async {
    await widget.dbService.delete(id);
    _loadListings();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Listing deleted")),
    );
  }

  Future<void> _deleteAllListings() async {
    await widget.dbService.deleteAll();
    _loadListings();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("All listings deleted")),
    );
  }

  void _updateListing(ListingModel listing) async {
    final updated = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(listingToEdit: listing),
      ),
    );

    if (updated == true) {
      _loadListings(); // refresh the list after editing
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: _deleteAllListings,
          ),
        ],
      ),
      body: FutureBuilder<List<ListingModel>>(
        future: _futureListings,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final listings = snapshot.data ?? [];
          if (listings.isEmpty) {
            return const Center(child: Text("No listings found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: listings.length,
            itemBuilder: (context, index) {
              final listing = listings[index];

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (listing.images.isNotEmpty)
                        SizedBox(
                          height: 180,
                          child: PageView.builder(
                            itemCount: listing.images.length,
                            itemBuilder: (context, imgIndex) {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  File(listing.images[imgIndex]),
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        listing.itemName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        listing.description,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Category: ${listing.category} | Condition: ${listing.condition}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Price: Rs ${listing.price}${listing.isNegotiable ? " (Negotiable)" : ""}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightGreen,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.green),
                            onPressed: () => _updateListing(listing),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteListing(listing.id!),
                          ),
                          IconButton(
                            icon: const Icon(Icons.details_sharp, color: Colors.blueAccent),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductsDetails(product: listing),
                                ),
                              );
                            },
                          ),

                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
