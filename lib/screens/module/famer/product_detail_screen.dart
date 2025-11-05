// screens/product_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/product_detail_model.dart';
import '../../../shared/widgets/review_section.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductDetail product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String selectedPackage;

  @override
  void initState() {
    super.initState();
    if (widget.product.packageOptions.isNotEmpty) {
      selectedPackage = widget.product.packageOptions.first;
    } else {
      selectedPackage = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(widget.product.subtitle, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.eco, color: Colors.green[700]),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Container(
              height: 220,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(widget.product.image, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 24),

            // Title and Description
            Text('${widget.product.title} (${widget.product.subtitle})', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.product.description, style: const TextStyle(color: Colors.grey, fontSize: 16)),
            const SizedBox(height: 16),

            // Package Options
            if (widget.product.packageOptions.isNotEmpty)
              Row(
                children: widget.product.packageOptions.map((pkg) {
                  bool isSelected = selectedPackage == pkg;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(pkg),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() { selectedPackage = pkg; });
                      },
                      selectedColor: Colors.green[100],
                      backgroundColor: Colors.grey[200],
                      labelStyle: TextStyle(color: isSelected ? Colors.green[800] : Colors.black, fontWeight: FontWeight.w500),
                    ),
                  );
                }).toList(),
              ),
            const SizedBox(height: 16),

            // Price Details
            const Divider(),
            _buildPriceRow('Giá niêm yết', widget.product.originalPrice, isStrikethrough: true),
            _buildPriceRow('Giá sau ưu đãi', widget.product.price, isBold: true),
            if (widget.product.discountText != null)
              _buildPriceRow(widget.product.discountText!, null, isDiscount: true),
            const Divider(),
            const SizedBox(height: 16),

            // Video & Safety Info
            if (widget.product.videoUrl != null) ...[
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/video_placeholder.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 60)),
              ),
              const SizedBox(height: 16),
            ],
            const Text('Hướng dẫn sử dụng an toàn', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.product.safetyInfo, style: const TextStyle(color: Colors.black54, fontSize: 14)),
            const SizedBox(height: 24),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF17CF17),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Thêm vào giỏ hàng', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 24),

            const Divider(),
            ReviewSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double? price, {bool isStrikethrough = false, bool isBold = false, bool isDiscount = false}) {
    final currencyFormatter = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(
            color: isDiscount ? Colors.red : (isBold ? Colors.black : Colors.grey),
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          )),
          if (price != null)
            Text(currencyFormatter.format(price), style: TextStyle(
              decoration: isStrikethrough ? TextDecoration.lineThrough : TextDecoration.none,
            )),
        ],
      ),
    );
  }
}