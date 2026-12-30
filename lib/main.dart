import 'package:flutter/material.dart';
import 'model/Uniqulo.dart';

void main() => runApp(const UniqloStyleApp());

class UniqloStyleApp extends StatelessWidget {
  const UniqloStyleApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF242522);
    const paper = Color(0xFFF6F4EF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNIQLO — Everyday Edit',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: paper,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB94D36)),
        fontFamily: 'Roboto',
      ),
      home: const ProductListPage(),
    );
  }
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController searchController = TextEditingController();
  String selectedCategory = 'All items';
  final Set<String> favorites = {};

  final List<String> categories = [
    'All items', 'Outerwear', 'Clothing', 'Accessories'
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Uniqulo> get filteredItems {
    final query = searchController.text.trim().toLowerCase();
    return Uniqulo.samples.where((item) {
      final matchesCategory = selectedCategory == 'All items' ||
          item.category == selectedCategory;
      final matchesSearch = item.title.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredItems;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('UNIQLO',
                        style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900,
                          letterSpacing: 2.2, color: Color(0xFF242522))),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.shopping_bag_outlined, size: 21),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('THE EVERYDAY EDIT',
                    style: TextStyle(fontSize: 11, letterSpacing: 2.5,
                      fontWeight: FontWeight.w700, color: Color(0xFFB94D36))),
                  const SizedBox(height: 5),
                  const Text('Find your\nnew essentials.',
                    style: TextStyle(fontSize: 31, height: 1.08,
                      fontWeight: FontWeight.w800, color: Color(0xFF242522))),
                  const SizedBox(height: 17),
                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search the collection',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 39,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final active = category == selectedCategory;
                        return ChoiceChip(
                          label: Text(category),
                          selected: active,
                          onSelected: (_) => setState(() => selectedCategory = category),
                          selectedColor: const Color(0xFF242522),
                          backgroundColor: Colors.white,
                          labelStyle: TextStyle(
                            color: active ? Colors.white : const Color(0xFF555650),
                            fontWeight: FontWeight.w600,
                          ),
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22)),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Curated for you',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      Text('${items.length} ITEMS',
                        style: const TextStyle(fontSize: 10, letterSpacing: 1.4,
                          color: Color(0xFF77786F), fontWeight: FontWeight.w700)),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: items.isEmpty
                ? const Center(child: Text('No items found. Try another search.'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 3, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final isFavorite = favorites.contains(item.title);
                      return Container(
                        height: 142,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Row(
                          children: [
                            SizedBox(
                              width: 122,
                              height: double.infinity,
                              child: Image.asset(item.imageUrl, fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const ColoredBox(
                                  color: Color(0xFFEAE8E1),
                                  child: Icon(Icons.image_not_supported_outlined)),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(13, 12, 10, 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(item.category.toUpperCase(),
                                            style: const TextStyle(fontSize: 9,
                                              letterSpacing: 1.2,
                                              color: Color(0xFFB94D36),
                                              fontWeight: FontWeight.w800)),
                                        ),
                                        InkWell(
                                          onTap: () => setState(() {
                                            if (isFavorite) {
                                              favorites.remove(item.title);
                                            } else {
                                              favorites.add(item.title);
                                            }
                                          }),
                                          child: Icon(
                                            isFavorite ? Icons.favorite : Icons.favorite_border,
                                            size: 19,
                                            color: isFavorite ? const Color(0xFFB94D36) : Colors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 7),
                                    Expanded(
                                      child: Text(item.title,
                                        maxLines: 2, overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 14,
                                          height: 1.2, fontWeight: FontWeight.w700,
                                          color: Color(0xFF242522))),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('฿${item.price}',
                                          style: const TextStyle(fontSize: 14,
                                            fontWeight: FontWeight.w800)),
                                        const Icon(Icons.arrow_outward, size: 17,
                                          color: Color(0xFF77786F)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
