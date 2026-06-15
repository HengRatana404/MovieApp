import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'movie_detail_model.dart';
import 'movie_service.dart';
import 'url_util.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen(this.movieId, {super.key});

  final String movieId;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final _service = MovieService();
  final _urlUtil = UrlUtil();

  late Future<MovieDetailModel> _futureData = _service.get(widget.movieId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movie Detail')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.get(widget.movieId);
          });
          await _futureData;
        },
        child: FutureBuilder<MovieDetailModel>(
          future: _futureData,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _buildErrorMessage(snapshot.error.toString());
            }

            if (snapshot.connectionState == ConnectionState.done) {
              return _buildListView(snapshot.data);
            }

            return _buildSkeletonLoading();
          },
        ),
      ),
    );
  }

  Widget _buildListView(MovieDetailModel? item) {
    if (item == null) {
      return const Center(child: Icon(Icons.list));
    }

    final posterUrl = item.posterPath.isEmpty
        ? ''
        : 'https://image.tmdb.org/t/p/w500/${item.posterPath}';

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(8),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AspectRatio(
            aspectRatio: 0.78,
            child: CachedNetworkImage(
              imageUrl: posterUrl,
              placeholder: (_, _) => Container(color: Colors.grey.shade300),
              errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
              fit: BoxFit.cover,
              width: double.maxFinite,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Card(
                color: const Color(0xFFF9EDEF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.movie, color: Color(0xFFB04C63)),
                  title: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Card(
              color: const Color(0xFFF7B3C1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                onPressed: () {
                  const number = '+85520333444';
                  _urlUtil.open('tel:$number');
                },
                icon: const Icon(Icons.call),
              ),
            ),
          ],
        ),
        Card(
          color: const Color(0xFFF7F1F2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(
              item.overview.isEmpty ? 'No overview available.' : item.overview,
              style: const TextStyle(height: 1.45),
            ),
          ),
        ),
        const SizedBox(height: 6),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFB04C63),
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            if (item.homepage.isNotEmpty) {
              _urlUtil.open(item.homepage);
            }
          },
          label: const Text('WATCH NOW'),
          icon: const FaIcon(FontAwesomeIcons.play, size: 16),
        ),
      ],
    );
  }

  Widget _buildSkeletonLoading() {
    return Skeletonizer(
      child: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Container(
            width: double.maxFinite,
            height: 600,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Card(
                  child: ListTile(
                    leading: const Icon(Icons.movie),
                    title: const Text('asd asd a dsad sad adas'),
                  ),
                ),
              ),
              Card(
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.call),
                ),
              ),
            ],
          ),
          Card(
            child: ListTile(
              title: const Text('as da dsa dsa das dsa dsd ad sda'),
            ),
          ),
          FilledButton.icon(
            onPressed: () {},
            label: const Text('WATCH NOW'),
            icon: const FaIcon(FontAwesomeIcons.play, size: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorMessage(String error) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Error $error'),
          FilledButton.icon(
            onPressed: () {
              setState(() {
                _futureData = _service.get(widget.movieId);
              });
            },
            label: const Text('RETRY'),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
