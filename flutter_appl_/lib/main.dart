import 'package:flutter/material.dart';
import 'registration_form_page.dart';
import 'weather_page.dart'; // Import weather page
import 'services/api_service.dart';

void main() {
  runApp(FallDetectionApp());
}

class FallDetectionApp extends StatefulWidget {
  @override
  _FallDetectionAppState createState() => _FallDetectionAppState();
}

class _FallDetectionAppState extends State<FallDetectionApp> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SafeGuard',
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Color(0xFF476EAE),
        scaffoldBackgroundColor: Color(0xFF476EAE).withOpacity(0.05),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF48B3AF)),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF48B3AF),
            foregroundColor: Color(0xFF476EAE),
          ),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Color(0xFF432323),
        scaffoldBackgroundColor: Color(0xFF432323),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFF2F5755)),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF5A9690),
            foregroundColor: Color(0xFFE0D9D9),
          ),
        ),
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(toggleTheme: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  HomePage({required this.toggleTheme, required this.isDarkMode});

  // Light theme palette
  final Color blue = const Color(0xFF476EAE);
  final Color turquoise = const Color(0xFF48B3AF);
  final Color lightGreen = const Color(0xFFA7E399);
  final Color yellow = const Color(0xFFF6FF99);

  // Dark theme palette
  final Color darkRed = const Color(0xFF432323);
  final Color darkTeal = const Color(0xFF2F5755);
  final Color darkMint = const Color(0xFF5A9690);
  final Color darkBeige = const Color(0xFFA08963);


  @override
  Widget build(BuildContext context) {
    Color primaryText = isDarkMode ? darkBeige : blue;
    Color secondaryText = isDarkMode ? darkBeige.withOpacity(0.7) : blue.withOpacity(0.7);

    return Scaffold(
      appBar: AppBar(
        title: Text("Safe-Guard"),
        centerTitle: true, 
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: toggleTheme,
          ),
        ],
        backgroundColor: isDarkMode ? darkTeal : turquoise,
      ),
      backgroundColor: isDarkMode ? darkRed.withOpacity(0.05) : blue.withOpacity(0.05),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Hero section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDarkMode ? [darkRed, darkTeal] : [blue, turquoise],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Icon(Icons.watch, size: 80, color: isDarkMode ? darkBeige : yellow),
                  const SizedBox(height: 20),
                  Text(
                    "Smart Safety Bracelet",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? darkBeige : yellow,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Protecting elderly, children, and people with disabilities using fall detection, GPS tracking, and emergency calling.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Key Features Section
            Text(
              "Key Features",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
              children: [
                _buildAnimatedFeatureCard(Icons.gps_fixed, "GPS Tracking", isDarkMode ? darkMint : turquoise),
                _buildAnimatedFeatureCard(Icons.health_and_safety, "Fall Detection", isDarkMode ? darkMint : lightGreen),
                _buildAnimatedFeatureCard(Icons.call, "Emergency Call", isDarkMode ? darkMint : yellow),
                _buildAnimatedFeatureCard(Icons.notifications_active, "Real-time Alerts", isDarkMode ? darkMint : blue),
              ],
            ),
            const SizedBox(height: 40),

            // How It Works Section
            Text(
              "How It Works",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: [
                _buildStep(Icons.watch, "1. Wear the bracelet", isDarkMode),
                _buildStep(Icons.health_and_safety, "2. Detects falls & emergencies", isDarkMode),
                _buildStep(Icons.gps_fixed, "3. Sends location instantly", isDarkMode),
                _buildStep(Icons.family_restroom, "4. Caregivers get notified", isDarkMode),
              ],
            ),
            const SizedBox(height: 40),

            // Who Can Use This App
            Text(
              "Who Can Use It?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primaryText,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildUserType(Icons.elderly, "Elderly", isDarkMode),
                _buildUserType(Icons.child_care, "Children", isDarkMode),
                _buildUserType(Icons.accessible, "Disabilities", isDarkMode),
              ],
            ),
            const SizedBox(height: 40),

            // Testimonial section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDarkMode ? darkBeige.withOpacity(0.2) : yellow.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(Icons.favorite, size: 40, color: isDarkMode ? darkMint : turquoise),
                  const SizedBox(height: 10),
                  Text(
                    "\"This bracelet gives me peace of mind knowing my parents are safe and always connected.\"",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: primaryText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("- A Happy Family", style: TextStyle(fontSize: 14, color: primaryText)),
                ],
              ),
            ),
            const SizedBox(height: 50),

            // Buttons Section
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDarkMode ? darkMint : turquoise,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      shadowColor: (isDarkMode ? darkMint : turquoise).withOpacity(0.6),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RegistrationFormPage()));
                    },
                    child: Text(
                      "Register Client",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryText),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDarkMode ? darkMint : lightGreen,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      shadowColor: (isDarkMode ? darkMint : lightGreen).withOpacity(0.6),
                      elevation: 6,
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => WeatherPage()));
                    },
                    child: Text(
                      "Check Weather",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryText),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Animated Feature Card
  Widget _buildAnimatedFeatureCard(IconData icon, String title, Color color) {
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 700),
      tween: Tween<double>(begin: 0, end: 1),
      builder: (context, double value, child) {
        return Transform.scale(scale: value, child: Opacity(opacity: value, child: child));
      },
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.7),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: isDarkMode ? darkRed : blue),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDarkMode ? darkBeige : blue)),
          ],
        ),
      ),
    );
  }

  // Steps section
  Widget _buildStep(IconData icon, String text, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: isDarkMode ? darkMint.withOpacity(0.3) : turquoise.withOpacity(0.3),
            child: Icon(icon, size: 28, color: isDarkMode ? darkMint : turquoise),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: TextStyle(fontSize: 14, color: isDarkMode ? darkBeige : blue))),
        ],
      ),
    );
  }

  // User type section
  Widget _buildUserType(IconData icon, String title, bool isDarkMode) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: isDarkMode ? darkMint.withOpacity(0.2) : lightGreen.withOpacity(0.2),
          child: Icon(icon, size: 34, color: isDarkMode ? darkMint : lightGreen),
        ),
        const SizedBox(height: 8),
        Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isDarkMode ? darkBeige : blue)),
      ],
    );
  }
}
