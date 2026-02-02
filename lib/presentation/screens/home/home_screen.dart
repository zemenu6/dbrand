import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/shoe/shoe_bloc.dart';
import '../../widgets/shoe_card.dart';
import '../../widgets/shoe_filter_dialog.dart';
import '../../../core/constants/app_constants.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedBrand;
  int? _minSize;
  int? _maxSize;
  double? _minPrice;
  double? _maxPrice;

  @override
  void initState() {
    super.initState();
    context.read<ShoeBloc>().add(const LoadShoes());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              context.go('/cart');
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              context.go('/profile');
            },
          ),
        ],
      ),
      body: BlocBuilder<ShoeBloc, ShoeState>(
        builder: (context, state) {
          if (state is ShoeLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ShoeError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${state.message}',
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ShoeBloc>().add(const LoadShoes());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          } else if (state is ShoeLoaded) {
            if (state.shoes.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.search_off, size: 64),
                    const SizedBox(height: 16),
                    Text(
                      'No shoes found',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    const Text('Try adjusting your filters'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _clearFilters,
                      child: const Text('Clear Filters'),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ShoeBloc>().add(LoadShoes(
                      brand: _selectedBrand,
                      minSize: _minSize,
                      maxSize: _maxSize,
                      minPrice: _minPrice,
                      maxPrice: _maxPrice,
                    ));
              },
              child: GridView.builder(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: state.shoes.length,
                itemBuilder: (context, index) {
                  final shoe = state.shoes[index];
                  return ShoeCard(shoe: shoe);
                },
              ),
            );
          }

          return const Center(child: Text('No shoes available'));
        },
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => ShoeFilterDialog(
        selectedBrand: _selectedBrand,
        minSize: _minSize,
        maxSize: _maxSize,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        onApply: (brand, minSize, maxSize, minPrice, maxPrice) {
          setState(() {
            _selectedBrand = brand;
            _minSize = minSize;
            _maxSize = maxSize;
            _minPrice = minPrice;
            _maxPrice = maxPrice;
          });

          context.read<ShoeBloc>().add(FilterShoes(
                brand: brand,
                minSize: minSize,
                maxSize: maxSize,
                minPrice: minPrice,
                maxPrice: maxPrice,
              ));

          context.pop();
        },
        onClear: _clearFilters,
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      _selectedBrand = null;
      _minSize = null;
      _maxSize = null;
      _minPrice = null;
      _maxPrice = null;
    });

    context.read<ShoeBloc>().add(const LoadShoes());
  }
}
