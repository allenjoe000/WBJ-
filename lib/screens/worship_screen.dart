import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/worship.dart';
import '../ui/app_theme.dart';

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
      Worship(
        id: '5',
        title: 'Parigariyea',
        description: 'A heartfelt worship song lifting praises to the Lord.',
        artist: 'WBJ Ministries',
        youtubeUrl: 'sb8CFmvpJ64',
        date: DateTime.now().subtract(const Duration(days: 2)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Parigariyea',
      ),
      Worship(
        id: '6',
        title: 'Padippu Ill Un Ethirkalam',
        description: 'An inspiring Tamil worship song about faith and future hope.',
        artist: 'WBJ Ministries',
        youtubeUrl: 'LgBnHh37NtA',
        date: DateTime.now().subtract(const Duration(days: 3)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Padippu+Ill+Un+Ethirkalam',
      ),
      Worship(
        id: '7',
        title: 'Nasareyane',
        description: 'A powerful Tamil worship song exalting Jesus of Nazareth.',
        artist: 'WBJ Ministries',
        youtubeUrl: 'tXL0-CVEPEQ',
        date: DateTime.now().subtract(const Duration(days: 4)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Nasareyane',
      ),
      Worship(
        id: '8',
        title: 'Nazarethu Oorula',
        description: 'A devotional Tamil song about the town of Nazareth and Jesus\u0027 life.',
        artist: 'WBJ Ministries',
        youtubeUrl: '2310wOspGdc',
        date: DateTime.now().subtract(const Duration(days: 5)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Nazarethu+Oorula',
      ),
      Worship(
        id: '9',
        title: 'Uyirthenzhunthare',
        description: 'A joyful Tamil worship song celebrating the resurrection of Christ.',
        artist: 'WBJ Ministries',
        youtubeUrl: '2YCBRuLqs8A',
        date: DateTime.now().subtract(const Duration(days: 6)),
        imageUrl: 'https://via.placeholder.com/300x200?text=Uyirthenzhunthare',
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
    return GestureDetector(
      onTap: () => _showVideoPopup(context, song),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            // Image/Album Art — YouTube thumbnail
            Container(
              width: 110,
              height: 110,
              color: Colors.grey.shade300,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://img.youtube.com/vi/${song.youtubeUrl}/hqdefault.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.music_note, size: 40),
                      );
                    },
                  ),
                  // Dark overlay
                  Container(
                    color: Colors.black.withOpacity(0.2),
                  ),
                  // Play icon
                  Center(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 24,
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
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      song.artist,
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      song.description,
                      style: GoogleFonts.montserrat(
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
      ),
    );
  }

  /// Pops up a dialog with worship info and opens YouTube
  void _showVideoPopup(BuildContext context, Worship song) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        final curve = CurvedAnimation(parent: anim1, curve: Curves.easeOutBack);
        return ScaleTransition(
          scale: curve,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 500),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Close button
                      Padding(
                        padding: const EdgeInsets.only(top: 8, right: 8),
                        child: Align(
                          alignment: Alignment.topRight,
                          child: IconButton(
                            icon: const Icon(Icons.close, color: Colors.white70),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),

                      // Thumbnail
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            'https://img.youtube.com/vi/${song.youtubeUrl}/hqdefault.jpg',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200,
                                color: Colors.grey.shade800,
                                child: const Icon(Icons.music_note, size: 60, color: Colors.white54),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Title & artist
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Text(
                              song.title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              song.artist,
                              style: GoogleFonts.montserrat(
                                fontSize: 14,
                                color: Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Play on YouTube button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              Navigator.of(context).pop();
                              final ytAppUrl = Uri.parse('vnd.youtube://${song.youtubeUrl}');
                              final ytWebUrl = Uri.parse('https://www.youtube.com/watch?v=${song.youtubeUrl}');
                              if (await canLaunchUrl(ytAppUrl)) {
                                await launchUrl(ytAppUrl);
                              } else {
                                await launchUrl(ytWebUrl, mode: LaunchMode.externalApplication);
                              }
                            },
                            icon: const Icon(Icons.play_circle_fill, size: 24),
                            label: Text(
                              'Watch on YouTube',
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
