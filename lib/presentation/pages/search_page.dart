// lib/presentation/pages/search_page.dart
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../core/constants/api_constants.dart';
import '../../domain/entities/movie_entity.dart';
import 'movie_details_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final Dio _dio = Dio();
  Timer? _debounce;

  bool isLoading = false;
  List<dynamic> results = [];

  void _onQueryChanged(String q) {
    // debounce to avoid spamming the API
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _search(q);
    });
  }

  Future<void> _search(String query) async {
    if (query.trim().isEmpty) {
      setState(() => results = []);
      return;
    }
    setState(() => isLoading = true);
    try {
      final res = await _dio.get(
        'https://api.themoviedb.org/3/search/movie',
        queryParameters: {
          'api_key': ApiConstants.tmdbApiKey,
          'query': query,
        },
      );
      setState(() => results = (res.data['results'] as List?) ?? []);
    } catch (e) {
      // You could show a SnackBar here
      setState(() => results = []);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // NOTE: MainScaffold already provides the AppBar; just return content.
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            onChanged: _onQueryChanged,
            decoration: InputDecoration(
              hintText: 'Search for a movie…',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _controller.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        setState(() => results = []);
                      },
                    ),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          if (isLoading) const LinearProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, i) {
                final m = results[i];
                final posterPath = m['poster_path'] as String?;
                final title = (m['title'] ?? m['name'] ?? 'Untitled') as String;
                final overview = (m['overview'] ?? '') as String;

                return ListTile(
                  leading: posterPath != null
                      ? Image.network(
                          '${ApiConstants.baseImageUrl}$posterPath',
                          width: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.broken_image),
                        )
                      : const Icon(Icons.movie),
                  title: Text(title),
                  subtitle: Text(
                    overview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    // If your MovieDetailsPage expects a MovieEntity:
                    final entity = MovieEntity(
                      id: m['id'] as int,
                      title: title,
                      overview: overview,
                      posterPath: posterPath,
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MovieDetailsPage(movie: entity),
                      ),
                    );

                    // If your MovieDetailsPage instead expects an ID, use this:
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => MovieDetailsPage(movieId: m['id'] as int),
                    //   ),
                    // );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
