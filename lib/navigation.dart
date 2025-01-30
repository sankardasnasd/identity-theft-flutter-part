import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SocialLoginPage(),
    );
  }
}

class SocialLoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Login"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Login to Your Account',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 40),
            // Social Media Buttons
            _buildSocialMediaLoginButton(
              text: "Login with Google",
              color: Colors.red[600]!,
              icon: Icons.g_translate,
              onPressed: () {
                // Add your Google login logic here
              },
            ),
            SizedBox(height: 20),
            _buildSocialMediaLoginButton(
              text: "Login with Facebook",
              color: Colors.blue[800]!,
              icon: Icons.facebook,
              onPressed: () {
                // Add your Facebook login logic here
              },
            ),
            SizedBox(height: 20),
            _buildSocialMediaLoginButton(
              text: "Login with Twitter",
              color: Colors.lightBlue[800]!,
              icon: Icons.chat_bubble,
              onPressed: () {
                // Add your Twitter login logic here
              },
            ),
            SizedBox(height: 40),
            Text(
              'Or',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 20),
            _buildEmailLoginForm(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialMediaLoginButton({
    required String text,
    required Color color,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }

  Widget _buildEmailLoginForm(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: 'Email Address',
            hintText: 'Enter your email',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SizedBox(height: 20),
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Password',
            hintText: 'Enter your password',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            // Add your email login logic here
          },
          child: Text('Login with Email'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
            textStyle: TextStyle(fontSize: 16),
          ),
        ),
        SizedBox(height: 15),
        TextButton(
          onPressed: () {
            // Add Forgot Password Logic here
          },
          child: Text('Forgot Password?', style: TextStyle(fontSize: 14)),
        ),
      ],
    );
  }
}
