import 'dart:io';

import 'package:demo/CategoriesPage.dart';
import 'package:demo/ProductsDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import './data/utils/app_database.dart';

import 'FormPage.dart';
import './data/utils/listing_database_service.dart';
import 'data/model/listing_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Urbanist',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white70),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  Set<int> favoriteIndexes = {};


  late AppDatabase _database;
  late ListingDatabaseService dbService;

  @override
  void initState() {
    super.initState();
    _database = AppDatabase(); // ✅ initialize database
    dbService = ListingDatabaseService(_database); // ✅ initialize service
  }

  final List<Map<String, String>> items = [
    {"image": "assets/images/image_shoes.png", "label": "Shoes"},
    {"image": "assets/images/image_bag.png", "label": "Bag"},
    {"image": "assets/images/image_cloths.png", "label": "Cloths"},
    {"image": "assets/images/image_paints.png", "label": "Paints"},
  ];

  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Explore to next purchase.",
                  prefixIconConstraints: const BoxConstraints(),
                  prefixIcon: Padding(
                    padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                    child: SvgPicture.asset("assets/images/vector/filter.svg",
                        width: 20, height: 20),
                  ),
                  suffixIconConstraints: const BoxConstraints(),
                  suffixIcon: Padding(
                    padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                    child: SvgPicture.asset("assets/images/vector/search.svg",
                        width: 20, height: 20),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 200,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset("assets/images/image1.png", fit: BoxFit.cover),
                  const Padding(
                    padding: EdgeInsets.only(right: 90.0),
                    child: Text(
                      "GET THEM ALL",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // 📌 Categories
            const Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                "Categories",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 24),
              child: SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: AssetImage(
                              items[index]["image"] ??
                                  "assets/images/placeholder.png",
                            ),
                            backgroundColor: Colors.grey[200],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            items[index]["label"]!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 36),

            // 📌 Promoted Items
            const Padding(
              padding: EdgeInsets.only(left: 20.0),
              child: Text(
                "Promoted Items",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            FutureBuilder<List<ListingModel>>(
              future: dbService.findAll(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                final listings = snapshot.data ?? [];
                if (listings.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Text("No promoted items available"),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: listings.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final listing = listings[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductsDetails(product: listing),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  child: listing.images.isNotEmpty
                                      ? Image.file(
                                    File(listing.images.first),
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  )
                                      : Image.asset("assets/placeholder.png",
                                      fit: BoxFit.cover,
                                      width: double.infinity),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0),
                                child: Text(
                                  listing.itemName,
                                  softWrap: true,
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Rs ${listing.price}",
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      icon: Icon(
                                        favoriteIndexes.contains(index)
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: favoriteIndexes.contains(index) ? Colors.green : Colors.green,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (favoriteIndexes.contains(index)) {
                                            favoriteIndexes.remove(index);
                                          } else {
                                            favoriteIndexes.add(index);
                                          }
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatPage() =>
      const Center(child: Text("Chat Page", style: TextStyle(fontSize: 24)));
  Widget _buildSettingsPage() =>
      const Center(child: Text("Settings Page", style: TextStyle(fontSize: 24)));

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomePage(),
      CategoriesPage(dbService: dbService),
      _buildChatPage(),
      _buildSettingsPage(),
    ];

    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
        leading:
        Image.asset("assets/images/vector/Loopify1-100 (1).png"),
        title: const Text(
          "Good Morning, Alex!",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: IconButton(
              icon: SvgPicture.asset("assets/images/vector/Heart.svg",
                  height: 36, width: 36),
              onPressed: () => print("Notification"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8, right: 20),
            child: IconButton(
              icon: SvgPicture.asset(
                  "assets/images/vector/Frame 1171276647.svg",
                  height: 36,
                  width: 36),
              onPressed: () => print("Notification"),
            ),
          ),
        ],
      )
          : null,

      body: pages[_selectedIndex],

      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 5,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, (index) {
            final labels = ["Home", "Categories", "Chat", "Settings"];
            final icons = [
              "assets/images/vector/Vector.svg",
              "assets/images/vector/Frame (2).svg",
              "assets/images/vector/Frame.svg",
              "assets/images/vector/Frame (1).svg"
            ];

            return GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<Color?>(
                    tween: ColorTween(
                      begin: Colors.grey,
                      end: _selectedIndex == index
                          ? Colors.black
                          : Colors.grey,
                    ),
                    duration: const Duration(milliseconds: 300),
                    builder: (context, color, _) {
                      return SvgPicture.asset(
                        icons[index],
                        height: 20,
                        width: 20,
                        color: color,
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  Text(
                    labels[index],
                    style: TextStyle(
                      fontSize: 12,
                      color: _selectedIndex == index
                          ? Colors.black
                          : Colors.grey,
                      fontWeight: _selectedIndex == index
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
      floatingActionButton: Container(
        height: 60,  // outer circle size
        width: 60,
        decoration: BoxDecoration(

          shape: BoxShape.circle,
          color: Colors.grey[200], // outer circle light color
        ),
        child: Center(
          child: SizedBox(
            height: 35,
            width: 35,
            child: FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FormPage()),
                );
              },
              backgroundColor: Color(0xFF32B780),
              shape: const CircleBorder(),
              child: const Icon(Icons.add, size: 20, color: Colors.white), // white plus
            ),
          ),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
