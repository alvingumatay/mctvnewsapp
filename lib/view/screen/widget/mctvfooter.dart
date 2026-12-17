import 'package:flutter/material.dart';

class MctvFooter extends StatelessWidget {
  const MctvFooter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF141414), // Dark charcoal background
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Royal-Blue Banner
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
            color: const Color(0xFF281CEB), // Vibrant blue matching the banner
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'MCTVNewsOnline',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Pag-usapan natin to @Your Service',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Office Location
          const Text(
            'Our office is located at City of Malolos, Bulacan.',
            style: TextStyle(
              color: Color(0xFFCCCCCC),
              fontSize: 14,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 20),

          // ABOUT US Heading
          const Text(
            'ABOUT US',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily:
                  'serif', // Matches the serif heading style in the image
            ),
          ),

          const SizedBox(height: 16),

          // About Description
          const Text(
            'MCTVNewsOnline dot org, carries all sorts of latest news stories '
            'mostly political, crime, environmental, and social issues. We look '
            'forward to joining you in promoting responsible journalism and fair '
            'reporting. MCTV Online, News That Delivers The Truth!',
            style: TextStyle(
              color: Color(0xFFCCCCCC),
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 28),

          // CONTACT US Heading
          const Text(
            'CONTACT US',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
            ),
          ),

          const SizedBox(height: 16),

          // Phone Number
          const Text(
            'Call Us: 09354679403',
            style: TextStyle(
              color: Color(0xFFCCCCCC),
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 8),

          // Email Address
          const Text(
            'Email Us: pagusapannatinatyourservice@gmail.com',
            style: TextStyle(
              color: Color(0xFFCCCCCC),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
