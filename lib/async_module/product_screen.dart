import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'gridstyle_logic.dart';
import 'product_detail_screen.dart';
import 'product_model.dart';
import 'product_service.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final _scroller = ScrollController();
  final _service = ProductService();
  bool _showIcon = false;
  bool _isGridStyle = true;

  late Future<List<ProductModel>> _futureData = _service.readApi();

  @override
  void initState() {
    super.initState();
    _scroller.addListener(() {
      if (_scroller.position.pixels > 500) {
        setState(() {
          _showIcon = true;
        });
      } else {
        setState(() {
          _showIcon = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _scroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Screen"),
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       context.read<DarkLogic>().toggleDark();
        //     },
        //     icon: Icon(_dark ? Icons.light_mode : Icons.dark_mode),
        //   ),
        //   IconButton(
        //     onPressed: () {
        //       context.read<GridStyleLogic>().toggleStyle();
        //     },
        //     icon: Icon(_isGridStyle ? Icons.list : Icons.grid_view),
        //   ),
        // ],
      ),
      body: _buildBody(),
      floatingActionButton: _showIcon ? _buildFloating() : null,
    );
  }

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.readApi();
          });
        },
        child: FutureBuilder<List<ProductModel>>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildErrorMessage(snapshot.error.toString());
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildGridView(snapshot.data);
            } else {
              return _buildLoading();
            }
          },
        ),
      ),
    );
  }

  Widget _buildLoading() {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final screenWidth = MediaQuery.of(context).size.width;

    return Skeletonizer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
        ),
        controller: _scroller,
        physics: const BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
          childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Expanded(child: Container(color: Colors.grey.shade200)),
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    "title title title title",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: Text(
                    "price price",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView(List<ProductModel>? items) {
    if (items == null || items.isEmpty) {
      return const Center(child: Text("No Data"));
    }

    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final screenWidth = MediaQuery.of(context).size.width;

    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? ((screenWidth - 1200) / 2) : 8,
      ),
      controller: _scroller,
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _isGridStyle ? (isLandscape ? 4 : 2) : 1,
        childAspectRatio: _isGridStyle ? 2 / 3 : 5 / 4,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final imageUrl = item.images.isNotEmpty ? item.images.first : '';
        return InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ProductDetailScreen(item),
              ),
            );
          },
          child: Card(
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      fit: BoxFit.cover,
                      width: double.maxFinite,
                      placeholder: (_, _) =>
                          Container(color: Colors.grey.shade300),
                      errorWidget: (_, _, _) =>
                          Container(color: Colors.grey.shade300),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: Text(
                    "USD ${item.price}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFloating() {
    return FloatingActionButton(
      shape: const CircleBorder(),
      onPressed: () {
        _scroller.animateTo(
          0.0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      },
      child: const Icon(Icons.arrow_upward),
    );
  }

  Widget _buildErrorMessage(String error) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Error $error"),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _futureData = _service.readApi();
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text("RETRY"),
          ),
        ],
      ),
    );
  }
}
