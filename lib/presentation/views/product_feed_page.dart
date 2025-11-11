import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../presentation/viewmodels/product_list_viewmodel.dart';
import '../../domain/entities/product.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'company_about_page.dart';

class ProductFeedPage extends StatefulWidget {
  @override
  _ProductFeedPageState createState() => _ProductFeedPageState();
}

class _ProductFeedPageState extends State<ProductFeedPage> {
  late ScrollController _controller;
  late ProductListViewModel vm;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm = Provider.of<ProductListViewModel>(context, listen: false);
      vm.loadInitial();
      _controller.addListener(_onScroll);
    });
  }

  void _onScroll() {
    if (_controller.position.pixels >=
        _controller.position.maxScrollExtent - 200) {
      vm.loadMore();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onScroll);
    _controller.dispose();
    super.dispose();
  }

  Widget _buildProductTile(Product p) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListTile(
        leading: SizedBox(
          width: 56,
          height: 56,
          child: CachedNetworkImage(
            imageUrl: p.image,
            placeholder: (c, _) =>
                Center(child: CircularProgressIndicator(strokeWidth: 2)),
            errorWidget: (_, __, ___) => Icon(Icons.broken_image),
            fit: BoxFit.cover,
          ),
        ),
        title: Text(p.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text('${p.category} • \$${p.price.toStringAsFixed(2)}'),
        onTap: () {
          // можно открыть детальную страницу товара
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductListViewModel>(
      builder: (_, vm, __) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Каталог товаров'),
            actions: [
              IconButton(
                icon: Icon(Icons.info_outline),
                onPressed: () =>
                    Navigator.of(context).pushNamed(CompanyAboutPage.routeName),
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: vm.refresh,
            child: vm.products.isEmpty && vm.isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: _controller,
                    itemCount: vm.products.length + (vm.hasMore ? 1 : 0),
                    itemBuilder: (_, index) {
                      if (index < vm.products.length) {
                        final p = vm.products[index];
                        return _buildProductTile(p);
                      } else {
                        // Показать индикатор подгрузки внизу
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Center(
                            child: vm.isLoading
                                ? CircularProgressIndicator()
                                : Text('Загрузка...'),
                          ),
                        );
                      }
                    },
                  ),
          ),
        );
      },
    );
  }
}
