import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'product_model.dart';
import 'url_util.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen(this.item, {super.key});

  final ProductModel item;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _urlUtil = UrlUtil();

  @override
  Widget build(BuildContext context) {
    final item = this.widget.item;

    return Scaffold(
      appBar: AppBar(title: const Text("Product Detail")),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          _buildSlideShow(),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.shopping_cart),
                    title: Text(item.title),
                  ),
                ),
              ),
              Card(
                color: Theme.of(context).colorScheme.inversePrimary,
                child: IconButton(
                  onPressed: () {
                    String number = "+85520333444";
                    _urlUtil.open('tel:$number');
                  },
                  icon: const Icon(Icons.call),
                ),
              ),
            ],
          ),
          Card(child: ListTile(title: Text(item.description))),
          Card(
            child: ListTile(
              leading: const Icon(Icons.category),
              title: Text(item.category.name),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: const FaIcon(FontAwesomeIcons.dollarSign),
                    title: Text(item.price.toStringAsFixed(2)),
                  ),
                ),
              ),
              Card(
                color: Theme.of(context).colorScheme.inversePrimary,
                child: TextButton.icon(
                  onPressed: () {
                    final String map = 'https://www.google.com/maps/place/NUM+SATELLITE+Campus+Veal+Sbov/@11.5747699,104.8836081,13z/data=!4m6!3m5!1s0x31095764e0ab95c1:0xf0eb18a89a0ff44d!8m2!3d11.5223125!4d104.9658125!16s%2Fg%2F11y1rx6r0b?entry=ttu&g_ep=EgoyMDI2MDUyMC4wIKXMDSoASAFQAw%3D%3D';
                    _urlUtil.open(map);
                  },
                  label: Text("Location"),
                  icon: FaIcon(FontAwesomeIcons.map),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () {},
            label: const Text("Add To Cart"),
            icon: const FaIcon(FontAwesomeIcons.cartPlus),
          ),
        ],
      ),
    );
  }

  Widget _buildSlideShow() {
    final images = this.widget.item.images;
    return CarouselSlider.builder(
      options: CarouselOptions(enlargeCenterPage: true, aspectRatio: 1 / 1),
      itemCount: images.length,
      itemBuilder: (context, index, viewIndex) {
        final pic = images[index];
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: pic,
            placeholder: (_, _) => Container(color: Colors.grey),
            errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
            fit: BoxFit.cover,
            width: double.maxFinite,
          ),
        );
      },
    );
  }
}
