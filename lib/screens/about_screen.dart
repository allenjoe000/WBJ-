import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with Logo
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.deepPurple.shade700,
                    Colors.deepPurple.shade400,
                  ],
                ),
              ),
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/logo.jpeg',
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.church,
                            size: 80,
                            color: Colors.white,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'WBJ Ministries',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // About Section
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vision Section
                  _buildSectionTitle('Our Vision'),
                  const SizedBox(height: 12),
                  _buildSectionText(
                    'To spread the Gospel of Jesus Christ and bring hope, healing, and transformation to communities around the world through faith-based ministry, compassionate outreach, and spiritual growth.',
                  ),
                  const SizedBox(height: 24),

                  // Mission Section
                  _buildSectionTitle('Our Mission'),
                  const SizedBox(height: 12),
                  _buildSectionText(
                    'Welcome to We Belong to Jesus Ministries — where the Gospel of Grace is revealed, and the power of worship brings healing and freedom!\n\n'
                    '📖 "But when He, the Spirit of truth, comes, He will guide you into all the truth…" — John 16:13\n\n'
                    'Here, we believe that the finished work of Jesus Christ is more than a message — it\'s a revelation that transforms lives. Through Spirit-led worship and the Word of God, we invite you to encounter His presence, receive healing, and walk in the freedom of His grace.\n\n'
                    '🙏 Whether you\'re battling fear, sickness, or simply hungry for more of Jesus — you\'re not here by accident. The Holy Spirit is guiding you into truth, and your breakthrough begins now.\n\n'
                    'Stay connected, and let\'s journey together in grace, truth, and worship.',
                  ),
                  const SizedBox(height: 24),

                  // Values Section
                  _buildSectionTitle('Our Core Values'),
                  const SizedBox(height: 12),
                  _buildValueItem('Faith', 'Trust in God\'s Word and promises'),
                  const SizedBox(height: 8),
                  _buildValueItem(
                    'Love',
                    'Unconditional love for God and others',
                  ),
                 
                  const SizedBox(height: 8),
                  _buildValueItem(
                    'Integrity',
                    'Living according to biblical principles',
                  ),
                  const SizedBox(height: 8),
                  _buildValueItem(
                    'Hope',
                    'Offering hope through Christ\'s resurrection',
                  ),
                  const SizedBox(height: 24),

                  // History Section
                  _buildSectionTitle('Our Story'),
                  const SizedBox(height: 12),
                  _buildSectionText(
                    'Founded on the principles of faith and compassion, our ministry has been dedicated to spreading the Gospel and serving communities for over two decades. Through prayer, dedication, and the grace of God, we have witnessed countless lives transformed by the power of Jesus Christ.',
                  ),
                  const SizedBox(height: 24),

                  // Team Section
                  _buildSectionTitle('Our Leadership'),
                  const SizedBox(height: 12),
                  _buildTeamMember(
                    'Alwyn Moses D',
                    'Founder and Leader',
                  ),
                  const SizedBox(height: 8),
                  

                  // User Info
                  _buildSectionTitle('Account Information'),
                  const SizedBox(height: 12),
                  Consumer<AuthProvider>(
                    builder: (context, authProvider, _) {
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildUserInfoRow(
                              'Name',
                              authProvider.userName ?? 'Not set',
                            ),
                            const SizedBox(height: 8),
                            _buildUserInfoRow(
                              'Email',
                              authProvider.userEmail ?? 'Not set',
                            ),
                            const SizedBox(height: 8),
                            _buildUserInfoRow(
                              'User ID',
                              authProvider.userId ?? 'Not set',
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Logout Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Logout'),
                            content: const Text(
                              'Are you sure you want to logout?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context, false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, true),
                                child: const Text('Logout'),
                              ),
                            ],
                          ),
                        );

                        if (confirm ?? false) {
                          if (context.mounted) {
                            context.read<AuthProvider>().logout();
                          }
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Logout',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Footer
                  Center(
                    child: Column(
                      children: [
                        Text(
                          '© 2026 WBJ Ministries',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'All rights reserved',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFF3F2C70),
      ),
    );
  }

  Widget _buildSectionText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        color: Colors.grey.shade700,
        height: 1.6,
      ),
    );
  }

  Widget _buildValueItem(String value, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade700,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 12,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTeamMember(String name, String role) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          role,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildUserInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
