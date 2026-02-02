import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/shoe/shoe_bloc.dart';
import '../../bloc/cart/cart_bloc.dart';
import '../../../data/models/shoe_model.dart';
import '../../../core/constants/app_constants.dart';

class ShoeDetailScreen extends StatefulWidget {
  final String shoeId;
  
  const ShoeDetailScreen({super.key, required this.shoeId});

  @override
  State<ShoeDetailScreen> createState() => _ShoeDetailScreenState();
}

class _ShoeDetailScreenState extends State<ShoeDetailScreen> {
  ShoeModel? shoe;
  int? selectedSize;
  int quantity = 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (shoe == null) {
      // Load shoe details using the shoeId
      context.read<ShoeBloc>().add(const LoadShoes());
    }
  }

  @override
  Widget build(BuildContext context) {
    // For now, we'll use a mock shoe since we don't have the full implementation
    final mockShoe = ShoeModel(
      id: widget.shoeId,
      name: 'Air Max 90',
      brand: 'Nike',
      description: 'Classic running shoe with Air cushioning',
      price: 120.00,
      imageUrl: 'https://example.com/airmax90.jpg',
      sizes: [
        ShoeSizeModel(size: 7, stockCount: 10),
        ShoeSizeModel(size: 8, stockCount: 15),
        ShoeSizeModel(size: 9, stockCount: 12),
        ShoeSizeModel(size: 10, stockCount: 8),
      ],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(mockShoe.name),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            SizedBox(
              height: 300,
              width: double.infinity,
              child: mockShoe.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: mockShoe.imageUrl!,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      errorWidget: (context, url, error) => const Icon(
                        Icons.image_not_supported,
                        size: 64,
                        color: Colors.grey,
                      ),
                    )
                  : Container(
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 64,
                        color: Colors.grey,
                      ),
                    ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand and Name
                  Text(
                    mockShoe.brand,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    mockShoe.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Price
                  Text(
                    '\$${mockShoe.price.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Description
                  if (mockShoe.description != null) ...[
                    Text(
                      'Description',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      mockShoe.description!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Size Selection
                  Text(
                    'Select Size',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: mockShoe.sizes.map((size) {
                      final isAvailable = size.stockCount > 0;
                      final isSelected = selectedSize == size.size;
                      
                      return FilterChip(
                        label: Text('US ${size.size}'),
                        selected: isSelected,
                        onSelected: isAvailable ? (selected) {
                          setState(() {
                            selectedSize = selected ? size.size : null;
                          });
                        } : null,
                        backgroundColor: isAvailable ? null : Colors.grey[300],
                        selectedColor: Theme.of(context).colorScheme.primary,
                        checkmarkColor: Colors.white,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  
                  // Quantity Selection
                  Text(
                    'Quantity',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        onPressed: quantity > 1 ? () {
                          setState(() {
                            quantity--;
                          });
                        } : null,
                        icon: const Icon(Icons.remove),
                      ),
                      Container(
                        width: 50,
                        alignment: Alignment.center,
                        child: Text(
                          quantity.toString(),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedSize != null ? () {
                        // Add to cart logic using CartBloc
                        context.read<CartBloc>().add(AddToCart(
                          shoeId: mockShoe.id,
                          size: selectedSize!,
                          quantity: quantity,
                        ));
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Added ${mockShoe.name} (Size US $selectedSize, Qty: $quantity) to cart',
                            ),
                            action: SnackBarAction(
                              label: 'View Cart',
                              onPressed: () => context.go('/cart'),
                            ),
                          ),
                        );
                      } : null,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
                        ),
                      ),
                      child: const Text(
                        'Add to Cart',
                        style: TextStyle(fontSize: 16),
                      ),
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
