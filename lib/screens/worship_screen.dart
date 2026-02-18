import 'package:flutter/material.dart';
import '../models/worship.dart';

class WorshipScreen extends StatefulWidget {
  const WorshipScreen({super.key});

  @override
  State<WorshipScreen> createState() => _WorshipScreenState();
}

class _WorshipScreenState extends State<WorshipScreen> {
  List<Worship> worshipSongs = [];

  @override
  void initState() {
    super.initState();
    _loadWorshipSongs();
  }

  void _loadWorshipSongs() {
    worshipSongs = [
      Worship(
        id: '0',
        title: 'Yehova Yireh',
        description: 'A beautiful new worship song celebrating God\'s provision.',
        artist: 'WBJ Ministries',
        youtubeUrl: 'znVUUtIOHNY',
        date: DateTime.now(),
        imageUrl: 'https://via.placeholder.com/300x200?text=Yehova+Yireh',
      ),
      Worship(
        id: '1',
        title: 'Amazing Grace',
        description: 'A timeless hymn of God\'s grace and redemption.',
        artist: 'Traditional',
        youtubeUrl: 'dQw4w9WgXcQ',
        date: DateTime.now().subtract(const Duration(days: 1)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Amazing+Grace',
      ),
      Worship(
        id: '2',
        title: 'Great Is Thy Faithfulness',
        description: 'Celebrating God\'s faithfulness in all circumstances.',
        artist: 'traditional',
        youtubeUrl: 'dQw4w9WgXcQ',
        date: DateTime.now().subtract(const Duration(days: 7)),
        imageUrl:
            'https://via.placeholder.com/300x200?text=Great+Is+Thy+Faithfulness',
      ),
      Worship(
        id: '3',
        title: 'Jesus Loves Me',
        description: 'A simple yet powerful song of God\'s love.',
        artist: 'Anna Bartlett Warner',
        youtubeUrl: 'dQw4w9WgXcQ',
        date: DateTime.now().subtract(const Duration(days: 14)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Jesus+Loves+Me',
      ),
      Worship(
        id: '4',
        title: 'How Great Thou Art',
        description: 'A powerful declaration of God\'s greatness and majesty.',
        artist: 'Carl Boberg',
        youtubeUrl: 'dQw4w9WgXcQ',
        date: DateTime.now().subtract(const Duration(days: 21)),
        imageUrl: 'https://via.placeholder.com/300x200?text=How+Great+Thou+Art',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Worship Music'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: worshipSongs.length,
        itemBuilder: (context, index) {
          final song = worshipSongs[index];
          return _buildWorshipCard(song);
        },
      ),
    );
  }

  Widget _buildWorshipCard(Worship song) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          // Image/Album Art
          Container(
            width: 100,
            height: 100,
            color: Colors.grey.shade300,
            child: Stack(
              children: [
                Image.network(
                  song.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.music_note, size: 40),
                    );
                  },
                ),
                Positioned(
                  right: -8,
                  bottom: -8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.shade700,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.play_arrow,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Song Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    song.artist,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    song.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.share,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
