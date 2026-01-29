import 'package:ecommerce/presentation/providers/product_list_notifier.dart';
import 'package:ecommerce/presentation/providers/ui_state_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import 'widgets/product_list_app_bar.dart';
import 'widgets/product_list_bottom_nav.dart';
import 'widgets/product_list_brand_chips.dart';
import 'widgets/product_list_content.dart';
import 'widgets/product_list_header.dart';
import 'widgets/product_list_section_header.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final _scrollController = ScrollController()..addListener(_onScroll);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(productListProvider.notifier).load(refresh: true),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final controller = _scrollController;
    final isScrolled = controller.offset > 10;

    ref.read(scrollStateProvider.notifier).state = isScrolled;

    if (controller.position.pixels >=
        controller.position.maxScrollExtent - 200) {
      ref.read(productListProvider.notifier).load();
    }
  }

  void _search(String q) => ref.read(productListProvider.notifier).search(q);

  void _clearSearch() => ref.read(productListProvider.notifier).clearSearch();

  Future<void> _refresh() =>
      ref.read(productListProvider.notifier).load(refresh: true);

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(productListProvider);
    final isScrolled = ref.watch(scrollStateProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ProductListAppBar(isScrolled: isScrolled),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductListHeader(
              searchQuery: searchQuery,
              onSearch: _search,
              onClearSearch: _clearSearch,
            ),
            const ProductListBrandChips(),
            const SizedBox(height: 20),
            const ProductListSectionHeader(title: 'New Arrival'),
            const SizedBox(height: 12),
            Expanded(
              child: ProductListContent(
                state: state,
                scrollController: _scrollController,
                onRefresh: _refresh,
                onRetry: _refresh,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: ProductListBottomNav(onTap: (index) {}),
    );
  }
}
