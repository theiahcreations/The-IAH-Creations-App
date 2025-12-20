import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../services/ai_service.dart';
import '../widgets/holographic_card.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHereSection(context),
            _buildFeaturesGrid(context),
            _buildFooter(context),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppConstants.primaryColor,
        onPressed: () {
          // Open Chat
        },
        child: Icon(Icons.chat_bubble_outline),
      ),
    );
  }

  Widget _buildHereSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 80, 20, 60),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF1E1B4B).withOpacity(0.8),
            AppConstants.backgroundColor,
          ],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.withOpacity(0.5)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(backgroundColor: Colors.green, radius: 4),
                SizedBox(width: 8),
                Text(
                  'Commercial Build v${AppConstants.appVersion} - Production Ready',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Enterprise-Grade AI Platform',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          ShaderMask(
            shaderCallback: (bounds) => AppConstants.primaryGradient.createShader(bounds),
            child: Text(
              'Multi-Database • 20+ Languages • Voice AI',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Transform your ideas into production-ready websites with Gemini 2.0 AI, Firebase, RTL support, and voice recognition.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[400], fontSize: 16),
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Explore Features', style: TextStyle(color: Colors.white)),
              ),
              SizedBox(width: 16),
              OutlinedButton(
                onPressed: () async {
                  if (await canLaunchUrl(Uri.parse(AppConstants.businessCardUrl))) {
                    await launchUrl(Uri.parse(AppConstants.businessCardUrl));
                  }
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text('Virtual Business Card', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    final features = [
      {'icon': FontAwesomeIcons.robot, 'title': 'Gemini 2.0 AI', 'desc': 'Real-time AI chatbot powered by Google Gemini 2.0.'},
      {'icon': FontAwesomeIcons.shieldHalved, 'title': 'Firebase Security', 'desc': 'Enterprise-grade security with RBAC.'},
      {'icon': FontAwesomeIcons.database, 'title': 'Multi-Database', 'desc': 'Support for SQL, NoSQL, and Vector DBs.'},
      {'icon': FontAwesomeIcons.earthAmericas, 'title': 'Globalization', 'desc': '20+ Languages with RTL support.'},
    ];

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Platform Features', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              return HolographicCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(features[index]['icon'] as IconData, size: 40, color: Colors.blueAccent),
                    SizedBox(height: 16),
                    Text(
                      features[index]['title'] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(height: 8),
                    Text(
                      features[index]['desc'] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Divider(color: Colors.grey[800]),
          SizedBox(height: 20),
          Text(
            '© 2025 The IAH Creations. All rights reserved.',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}