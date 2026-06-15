import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'person_detail_model.dart';
import 'person_service.dart';
import 'url_util.dart';

class PersonDetailScreen extends StatefulWidget {
  const PersonDetailScreen(this.personId, {super.key});

  final String personId;

  @override
  State<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends State<PersonDetailScreen> {
  final _service = PersonService();
  final _urlUtil = UrlUtil();
  late Future<PersonDetailModel> _futureData = _service.get(widget.personId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Person Detail')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Center(
      child: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            _futureData = _service.get(widget.personId);
          });
          await _futureData;
        },
        child: FutureBuilder<PersonDetailModel>(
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

  Widget _buildListView(PersonDetailModel? item) {
    if (item == null) {
      return const Center(child: Icon(Icons.person));
    }

    final imageUrl = item.profilePath.isEmpty
        ? ''
        : 'https://image.tmdb.org/t/p/w500/${item.profilePath}';

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(8),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AspectRatio(
            aspectRatio: 0.78,
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              placeholder: (_, _) => Container(color: Colors.grey.shade300),
              errorWidget: (_, _, _) => Container(color: Colors.grey.shade800),
              fit: BoxFit.cover,
              width: double.maxFinite,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          color: const Color(0xFFF9EDEF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Icons.person, color: Color(0xFFB04C63)),
            title: Text(item.name),
            subtitle: Text(
              item.knownForDepartment.isEmpty
                  ? 'Unknown Department'
                  : item.knownForDepartment,
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: _InfoCard(
                title: 'Birthday',
                value: item.birthday.isEmpty ? 'Unknown' : item.birthday,
              ),
            ),
            Expanded(
              child: _InfoCard(
                title: 'Place',
                value: item.placeOfBirth.isEmpty ? 'Unknown' : item.placeOfBirth,
              ),
            ),
          ],
        ),
        _InfoCard(
          title: 'Also Known As',
          value: item.alsoKnownAs.isEmpty
              ? 'No alternative names'
              : item.alsoKnownAs.join(', '),
        ),
        _InfoCard(
          title: 'Biography',
          value: item.biography.isEmpty ? 'No biography available.' : item.biography,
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
            } else if (item.imdbId.isNotEmpty) {
              _urlUtil.open('https://www.imdb.com/name/${item.imdbId}/');
            }
          },
          icon: const Icon(Icons.open_in_new),
          label: const Text('OPEN PROFILE'),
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
          const Card(
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text('Person Name'),
              subtitle: Text('Department'),
            ),
          ),
          Row(
            children: const [
              Expanded(child: _InfoCard(title: 'Birthday', value: 'Unknown')),
              Expanded(child: _InfoCard(title: 'Place', value: 'Unknown')),
            ],
          ),
          const _InfoCard(title: 'Biography', value: 'Loading biography'),
          FilledButton.icon(
            onPressed: null,
            icon: Icon(Icons.open_in_new),
            label: Text('OPEN PROFILE'),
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
                _futureData = _service.get(widget.personId);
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

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.value,
  });

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF7F1F2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 6),
            Text(value),
          ],
        ),
      ),
    );
  }
}
