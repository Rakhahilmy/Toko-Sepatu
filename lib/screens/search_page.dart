import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/productmodel.dart';
import 'product_detail_page.dart';

class SearchPage extends StatefulWidget {
  // 1. Tambahkan properti untuk menerima fungsi callback
  final VoidCallback onBack;

  const SearchPage({super.key, required this.onBack});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<ProductModel> _searchResults = [];
  String _searchQuery = '';

  // Data dummy
  final List<String> _recentSearches = [
    'Converse', 'Adidas Ultraboost', 'Nike Air Max', 'Salomon Speedcross',
  ];
  final List<String> _popularSearches = [
    'Evo SL', 'Adizero', 'New Balance 530', 'Samba', 'P6000', 'Labubu', 'Stussy', 'JJJJound', 'Jellycat', '1906'
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _performSearch(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchQuery = '';
        _searchResults = [];
      });
      return;
    }
    final results = productList.where((product) {
      return product.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
    setState(() {
      _searchQuery = query;
      _searchResults = results;
    });
  }

  void _handleChipTap(String query) {
    _searchController.text = query;
    _performSearch(query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          // 2. Gunakan fungsi callback yang diterima saat tombol ditekan
          onPressed: widget.onBack,
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Cari sneakers, apparel, luxury...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey.shade500),
          ),
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: _searchQuery.isEmpty
          ? _buildInitialView()
          : _buildSearchResultsView(),
    );
  }

  // Sisa kode di bawah ini tidak ada yang berubah...
  Widget _buildInitialView() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSectionTitle('Terakhir Dicari'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: _recentSearches.map((term) => _buildSearchChip(term)).toList(),
        ),
        const SizedBox(height: 32),
        _buildSectionTitle('Pencarian Populer'),
        const SizedBox(height: 12),
        _buildPopularSearchesGrid(),
      ],
    );
  }

  Widget _buildSearchResultsView() {
    if (_searchResults.isEmpty) {
      return const Center(
        child: Text(
          'Produk tidak ditemukan',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.65,
      ),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        return _buildProductCard(_searchResults[index]);
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSearchChip(String label) {
    return GestureDetector(
      onTap: () => _handleChipTap(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(label),
      ),
    );
  }

  Widget _buildPopularSearchesGrid() {
    final midPoint = (_popularSearches.length / 2).ceil();
    final firstHalf = _popularSearches.sublist(0, midPoint);
    final secondHalf = _popularSearches.sublist(midPoint);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildPopularColumn(firstHalf, 1)),
        const SizedBox(width: 16),
        Expanded(child: _buildPopularColumn(secondHalf, midPoint + 1)),
      ],
    );
  }

  Widget _buildPopularColumn(List<String> items, int startIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(items.length, (index) {
        final itemNumber = (startIndex + index).toString().padLeft(2, '0');
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: GestureDetector(
            onTap: () => _handleChipTap(items[index]),
            child: Text(
              '$itemNumber. ${items[index]}',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildProductCard(ProductModel product) {
    final formatCurrency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Card(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(product.image, fit: BoxFit.cover, width: double.infinity),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatCurrency.format(product.finalPrice),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: product.isDiscounted ? Colors.red.shade700 : Colors.black,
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
}