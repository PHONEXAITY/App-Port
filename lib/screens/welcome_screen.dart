import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import '../widgets/gradient_text.dart';
import '../widgets/gradient_button.dart';
import '../widgets/gradient_border.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              
              // Menu icon (top right)
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: const Icon(
                    Icons.more_vert,
                    color: Color(0xFF5DBFBB),
                    size: 24,
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Robot mascot image - ใช้รูปภาพจริง
              Container(
                height: 280,
                child: Center(
                  child: Image.asset(
                    'images/robot_mascot.png', // เปลี่ยนชื่อไฟล์ตามที่คุณใช้
                    height: 280,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // ถ้าโหลดรูปไม่ได้ จะแสดง fallback UI
                      return _buildFallbackRobot();
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Welcome text with icon
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset( 
                      'images/logo 2.png', // เปลี่ยนชื่อไฟล์ตามที่คุณใช้
                      height: 70,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildFallbackRobot();
                      },
                    ),
                  ),
                  const GradientText(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              
/*               const SizedBox(height: 3), */
              
              // Subtitle
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const GradientText(
                    "Let's Get Started",
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(4),
                    child: Image.asset(
                      'images/robot.png',
                      height: 70,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildFallbackRobot();
                      },
                    ),
                  ),
                 
                ],
              ),
              
              const Spacer(),
              
              // Log In button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: GradientButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
/*                   style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5DBFBB),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ), */
                  child: const Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Sign Up button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: GradientOutlineButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
/*                   style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFF5DBFBB),
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ), */
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5DBFBB),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
  
  // Fallback UI ถ้าโหลดรูปไม่ได้
  Widget _buildFallbackRobot() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Chat bubble background
        Positioned(
          left: 20,
          top: 60,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(),
                  const SizedBox(width: 4),
                  _buildDot(),
                  const SizedBox(width: 4),
                  _buildDot(),
                ],
              ),
            ),
          ),
        ),
        
        // Main robot
        Center(
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFF5DBFBB),
              borderRadius: BorderRadius.circular(100),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF5DBFBB).withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Antenna
                Positioned(
                  top: -20,
                  child: Container(
                    width: 4,
                    height: 30,
                    color: const Color(0xFF4DA9A5),
                  ),
                ),
                Positioned(
                  top: -25,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Color(0xFF4DA9A5),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                
                // Eyes
                Positioned(
                  top: 70,
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A5F5C),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Container(
                        width: 40,
                        height: 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A5F5C),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Smile
                Positioned(
                  top: 120,
                  child: Container(
                    width: 60,
                    height: 30,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: const Color(0xFF1A5F5C),
                          width: 4,
                        ),
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Small robot helper
        Positioned(
          right: 30,
          bottom: 40,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: const Color(0xFF5DBFBB),
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.smart_toy,
              color: Color(0xFF5DBFBB),
              size: 32,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildDot() {
    return Container(
      width: 8,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF5DBFBB),
        shape: BoxShape.circle,
      ),
    );
  }
}