import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/scripture.dart';
import '../ui/app_theme.dart';

class ScriptureScreen extends StatefulWidget {
  const ScriptureScreen({super.key});

  @override
  State<ScriptureScreen> createState() => _ScriptureScreenState();
}

class _ScriptureScreenState extends State<ScriptureScreen> {
  late TextEditingController _searchController;
  List<Scripture> scriptures = [];
  List<Scripture> filteredScriptures = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _loadScriptures();
  }

  void _loadScriptures() {
    // Mock data
    scriptures = [
      Scripture(
        id: '1',
        book: 'John',
        chapter: 3,
        verse: 16,
        text:
            '"For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life."',
        version: 'NIV',
      ),
      Scripture(
        id: '2',
        book: 'Psalm',
        chapter: 23,
        verse: 1,
        text:
            '"The Lord is my shepherd, I lack nothing. He makes me lie down in green pastures..."',
        version: 'NIV',
      ),
      Scripture(
        id: '3',
        book: 'Romans',
        chapter: 6,
        verse: 9,
        text:
            '"For we know that Christ, being raised from the dead, dies no more. Death no longer has dominion over him."',
        version: 'NKJV',
      ),
      Scripture(
        id: '4',
        book: 'Matthew',
        chapter: 28,
        verse: 19,
        text:
            '"Go therefore and make disciples of all nations, baptizing them in the name of the Father and of the Son and of the Holy Spirit..."',
        version: 'ESV',
      ),
    ];
    filteredScriptures = scriptures;
  }

  void _searchScriptures(String query) {
    if (query.isEmpty) {
      setState(() => filteredScriptures = scriptures);
    } else {
      setState(() {
        filteredScriptures = scriptures
            .where((scripture) =>
                scripture.book.toLowerCase().contains(query.toLowerCase()) ||
                scripture.text.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scripture'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: _searchScriptures,
              decoration: InputDecoration(
                hintText: 'Search scriptures...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _searchScriptures('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Scripture List
          Expanded(
            child: filteredScriptures.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.book_outlined,
                          size: 64,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        const Text('No scriptures found'),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredScriptures.length,
                    itemBuilder: (context, index) {
                      final scripture = filteredScriptures[index];
                      return _buildScriptureCard(scripture);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddScriptureDialog();
        },
        tooltip: 'Add Scripture',
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildScriptureCard(Scripture scripture) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reference
            Text(
              scripture.reference,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: AppColors.primary,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // Scripture Text
            Text(
              scripture.text,
              style: GoogleFonts.montserrat(
                fontSize: 15,
                fontStyle: FontStyle.italic,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // Version and Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  scripture.version,
                  style: GoogleFonts.montserrat(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border),
                      iconSize: 20,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Added to favorites'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.share),
                      iconSize: 20,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Scripture shared'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddScriptureDialog() {
    final bookController = TextEditingController();
    final textController = TextEditingController();
    int chapter = 1;
    int verse = 1;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Scripture'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: bookController,
                decoration: const InputDecoration(labelText: 'Book'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: chapter.toString(),
                      decoration: const InputDecoration(labelText: 'Chapter'),
                      onChanged: (value) {
                        chapter = int.tryParse(value) ?? 1;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextFormField(
                      initialValue: verse.toString(),
                      decoration: const InputDecoration(labelText: 'Verse'),
                      onChanged: (value) {
                        verse = int.tryParse(value) ?? 1;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: textController,
                decoration: const InputDecoration(labelText: 'Scripture Text'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (bookController.text.isNotEmpty &&
                  textController.text.isNotEmpty) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Scripture added successfully')),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
