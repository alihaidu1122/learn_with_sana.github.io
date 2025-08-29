import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deutscher Traum',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Roboto',
      ),
      home: DeutscherTraumHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DeutscherTraumHomePage extends StatelessWidget {
  // Helper method to load images properly for web and mobile
  Widget _buildImage({
    required String assetPath,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Widget? errorWidget,
  }) {
    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return errorWidget ?? Container(
          width: width,
          height: height,
          color: Colors.grey[300],
          child: Center(
            child: Icon(Icons.image, size: 50, color: Colors.grey[500]),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeroSection(context),
            _buildAboutSection(context),
            _buildCoursesSection(context),
            _buildExamSection(context),
            _buildServicesSection(context),
            _buildContactSection(context),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.red[700],
      elevation: 2,
      title: Row(
        children: [
          Container(
            width: 30,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: Colors.white, width: 0.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Container(
                child: Column(
                  children: [
                    Expanded(
                      child: Container(color: Colors.black),
                    ),
                    Expanded(
                      child: Container(color: Colors.red),
                    ),
                    Expanded(
                      child: Container(color: Colors.yellow[700]),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Text(
            'Deutscher Traum',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        if (MediaQuery.of(context).size.width > 600) ...[
          TextButton(
            onPressed: () {},
            child: Text('Home', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {},
            child: Text('Courses', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {},
            child: Text('About', style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {},
            child: Text('Contact', style: TextStyle(color: Colors.white)),
          ),
          SizedBox(width: 16),
        ] else
          IconButton(
            icon: Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      height: isMobile ? 500 : 600,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.red[700]!, Colors.red[900]!],
        ),
      ),
      child: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: _buildImage(
                assetPath: 'assets/images/welcome.png',
                fit: BoxFit.cover,
                errorWidget: Container(
                  color: Colors.red[800],
                  child: Center(
                    child: Icon(Icons.image, size: 100, color: Colors.white30),
                  ),
                ),
              ),
            ),
          ),
          // Content
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to Deutscher Traum',
                    style: TextStyle(
                      fontSize: isMobile ? 28 : 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your Gateway to the German Dream!',
                    style: TextStyle(
                      fontSize: isMobile ? 18 : 24,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: Colors.black54,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber[600],
                      padding: EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      'Start Your Journey',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 60),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            'About Deutscher Traum',
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
          ),
          SizedBox(height: 24),
          Container(
            constraints: BoxConstraints(maxWidth: 800),
            child: Text(
              'At Deutscher Traum, we turn your dream of learning German into reality. Whether you are starting from scratch with A1, building a strong foundation at A2, or mastering communication skills at B1, we provide comprehensive, result-driven language training designed to help you succeed.\n\nOur expert instructors, interactive lessons, and exam-focused strategies ensure you are fully prepared for Goethe, ÖSD, and TELC exams. Beyond language learning, we offer personalized guidance for students, professionals, and immigrants aiming to study, work, or settle in Germany.\n\nJoin us today and take the first confident step towards fluency, success, and opportunities in Germany — because at Deutscher Traum, your dream is our mission.',
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.grey[700],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoursesSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 60),
      child: Column(
        children: [
          Text(
            'Our German Courses',
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
          ),
          SizedBox(height: 40),
          isMobile
              ? Column(
                  children: [
                    _buildCourseCard('A1 - Beginner',
                        'Start your German journey with basic vocabulary, grammar, and everyday conversations.',
                        'assets/images/a1.png'),
                    SizedBox(height: 20),
                    _buildCourseCard('A2 - Elementary',
                        'Build confidence with expanded vocabulary and practical communication skills.',
                        'assets/images/a2.png'),
                    SizedBox(height: 20),
                    _buildCourseCard('B1 - Intermediate',
                        'Master complex conversations and prepare for advanced German proficiency.',
                        'assets/images/bottomflag.png'),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                        child: _buildCourseCard('A1 - Beginner',
                            'Start your German journey with basic vocabulary, grammar, and everyday conversations.',
                            'assets/images/a1.png')),
                    SizedBox(width: 20),
                    Expanded(
                        child: _buildCourseCard('A2 - Elementary',
                            'Build confidence with expanded vocabulary and practical communication skills.',
                            'assets/images/a2.png')),
                    SizedBox(width: 20),
                    Expanded(
                        child: _buildCourseCard('B1 - Intermediate',
                            'Master complex conversations and prepare for advanced German proficiency.',
                            'assets/images/bottomflag.png')),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(String title, String description, String imagePath) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: _buildImage(
              assetPath: imagePath,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorWidget: Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 50, color: Colors.grey[500]),
                    SizedBox(height: 8),
                    Text(
                      'Image not found',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red[700],
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[700],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    'Learn More',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 60),
      color: Colors.grey[50],
      child: Column(
        children: [
          Text(
            'Exam Preparation',
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildExamCard('Goethe', 'assets/images/goethe.png'),
              SizedBox(width: isMobile ? 10 : 20),
              _buildExamCard('ÖSD', 'assets/images/osd.png'),
              SizedBox(width: isMobile ? 10 : 20),
              _buildExamCard('TELC', 'assets/images/telc.png'),
            ],
          ),
          SizedBox(height: 30),
          Container(
            constraints: BoxConstraints(maxWidth: 600),
            child: Text(
              'Our exam-focused strategies ensure you are fully prepared for internationally recognized German proficiency tests.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExamCard(String examName, String imagePath) {
    return Expanded(
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: _buildImage(
                assetPath: imagePath,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                errorWidget: Container(
                  height: 120,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.school, size: 30, color: Colors.grey[500]),
                      SizedBox(height: 4),
                      Text(
                        examName,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                examName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red[700],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 60),
      child: Column(
        children: [
          Text(
            'Our Services',
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
          ),
          SizedBox(height: 40),
          isMobile
              ? Column(
                  children: [
                    _buildServiceItem(Icons.school, 'Student Guidance',
                        'Personalized support for students planning to study in Germany'),
                    SizedBox(height: 20),
                    _buildServiceItem(Icons.work, 'Professional Training',
                        'Career-focused German courses for working professionals'),
                    SizedBox(height: 20),
                    _buildServiceItem(Icons.home, 'Immigration Support',
                        'Language training and guidance for those settling in Germany'),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                        child: _buildServiceItem(Icons.school, 'Student Guidance',
                            'Personalized support for students planning to study in Germany')),
                    SizedBox(width: 30),
                    Expanded(
                        child: _buildServiceItem(Icons.work, 'Professional Training',
                            'Career-focused German courses for working professionals')),
                    SizedBox(width: 30),
                    Expanded(
                        child: _buildServiceItem(Icons.home, 'Immigration Support',
                            'Language training and guidance for those settling in Germany')),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildServiceItem(IconData icon, String title, String description) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 48,
            color: Colors.red[700],
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 60),
      color: Colors.red[700],
      child: Column(
        children: [
          Text(
            'Ready to Start?',
            style: TextStyle(
              fontSize: isMobile ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Take the first confident step towards fluency, success, and opportunities in Germany',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32),
          isMobile
              ? Column(
                  children: [
                    _buildContactButton(Icons.phone, 'Call Us'),
                    SizedBox(height: 16),
                    _buildContactButton(Icons.email, 'Email Us'),
                    SizedBox(height: 16),
                    _buildContactButton(Icons.location_on, 'Visit Us'),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildContactButton(Icons.phone, 'Call Us'),
                    SizedBox(width: 20),
                    _buildContactButton(Icons.email, 'Email Us'),
                    SizedBox(width: 20),
                    _buildContactButton(Icons.location_on, 'Visit Us'),
                  ],
                ),
          SizedBox(height: 40),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: _buildImage(
                assetPath: 'assets/images/bottomflag.png',
                fit: BoxFit.cover,
                errorWidget: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [Colors.black, Colors.red[900]!, Colors.amber[600]!],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.flag, size: 50, color: Colors.white),
                        SizedBox(height: 8),
                        Text(
                          'German Flag',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactButton(IconData icon, String text) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.red[700]),
      label: Text(
        text,
        style: TextStyle(color: Colors.red[700]),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    );
  }
}