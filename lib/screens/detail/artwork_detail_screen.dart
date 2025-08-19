import 'package:flutter/material.dart';
import 'package:obras_de_arte/data/models/artwork.dart';

class ArtworkDetailScreen extends StatefulWidget {
  final Artwork artwork;
  const ArtworkDetailScreen({super.key, required this.artwork});
  @override
  State<ArtworkDetailScreen> createState() => _ArtworkDetailScreenState();
}

class _ArtworkDetailScreenState extends State<ArtworkDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.artwork.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                widget.artwork.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder:
                    (_, __, ___) => Container(
                      color: Colors.grey[300],
                      height: 200,
                      child: const Icon(Icons.broken_image, size: 60),
                    ),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              widget.artwork.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Descrição
            Text(
              widget.artwork.description,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
