import 'package:flutter/material.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ui/app_theme.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _messageController;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    // Simulate sending message
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isSubmitting = false);

    if (mounted) {
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Message sent successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact Information
            const Text(
              'Get In Touch',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'We\'d love to hear from you. Reach out to us with any questions or prayer requests.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 24),

            // Contact Details
            _buildContactDetailCard(
              Icons.phone,
              'Phone',
              '+91 9042195967',
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Call feature coming soon')),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildContactDetailCard(
              Icons.email,
              'Email',
              'wbjministries@gmail.com',
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Email feature coming soon')),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildContactDetailCard(
              Icons.location_on,
              'Address',
              'Chennai, India',
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Map feature coming soon')),
                );
              },
            ),
            const SizedBox(height: 12),

            _buildContactDetailCard(
              Icons.access_time,
              'Office Hours',
              'Monday - Friday: 9AM - 5PM\nSunday: 10AM - 6PM',
              null,
            ),

            const SizedBox(height: 32),

            // Social Media
            const Text(
              'Follow Us',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSocialButton(
                  Icons.facebook,
                  'Facebook',
                  'https://www.facebook.com/share/1DLuCg1Xxw/?mibextid=wwXIfr',
                ),
                _buildSocialButton(
                  Icons.play_circle,
                  'YouTube',
                  'https://www.youtube.com/@AlwynMoses-WBJMinistries',
                ),
                _buildSocialButton(
                  Icons.camera_alt,
                  'Instagram',
                  'https://www.instagram.com/webelong2jesus?igsh=MTY3ZWQzc2JmZWY3aw==',
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Contact Form
            const Text(
              'Send us a Message',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Name Field
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Your Name',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Email Field
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),

            // Message Field
            TextFormField(
              controller: _messageController,
              decoration: InputDecoration(
                labelText: 'Message',
                prefixIcon: const Icon(Icons.message),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 20),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Send Message',
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildContactDetailCard(
    IconData icon,
    String label,
    String value,
    void Function()? onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      final lower = url.toLowerCase();

      // Try Facebook app first
      if (lower.contains('facebook.com')) {
        final fbUri = Uri.parse('fb://facewebmodal/f?href=$url');
        try {
          if (await launchUrl(fbUri, mode: LaunchMode.externalApplication)) return;
        } catch (_) {}
      }

      // Try Instagram app
      if (lower.contains('instagram.com')) {
        final igUri = Uri.tryParse(url.replaceFirst(RegExp(r'^https?://'), 'instagram://'));
        try {
          if (igUri != null && await launchUrl(igUri, mode: LaunchMode.externalApplication)) return;
        } catch (_) {}
      }

      // Try YouTube app (video ID or app scheme)
      if (lower.contains('youtube.com') || lower.contains('youtu.be')) {
        String? videoId;
        try {
          if (lower.contains('youtu.be/')) {
            videoId = url.split('youtu.be/').last.split(RegExp(r'[?&]'))[0];
          } else if (uri.queryParameters.containsKey('v')) {
            videoId = uri.queryParameters['v'];
          }
        } catch (_) {
          videoId = null;
        }

        if (videoId != null && videoId.isNotEmpty) {
          final ytUri = Uri.parse('vnd.youtube:$videoId');
          try {
            if (await launchUrl(ytUri, mode: LaunchMode.externalApplication)) return;
          } catch (_) {}
        }

        final youtubeAppUri = Uri.tryParse(url.replaceFirst(RegExp(r'^https?://'), 'youtube://'));
        try {
          if (youtubeAppUri != null && await launchUrl(youtubeAppUri, mode: LaunchMode.externalApplication)) return;
        } catch (_) {}
      }

      // Fallback: open in external browser
      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
      } catch (_) {}

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link')),
      );
    }
  }

  Widget _buildSocialButton(IconData icon, String label, String url) {
    return GestureDetector(
      onTap: () => _openUrl(url),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.deepPurple.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
