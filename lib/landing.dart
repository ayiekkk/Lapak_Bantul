import 'package:flutter/material.dart';
import 'package:lapak_bantul/home.dart';
import 'package:lapak_bantul/screens/tax/layanan_keliling.dart';
import 'package:lapak_bantul/screens/tax/pbb.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          // AppBar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: SafeArea(
              bottom: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Beranda',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage("assets/img/photoProfile.png"),
                  ),
                ],
              ),
            ),
          ),

          Container(
            height: 160,
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF0B4C8C),
            ),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'LaPak Bantul',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Pusat Layanan Pajak\nTerpadu',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/img/photoProfile.png'),
                  )
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _menuItem(
                      icon: Icons.description,
                      label: 'PBB',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PBBPage())
                        );
                      },
                    ),
                  _menuItem(
                      icon: Icons.description,
                      label: 'BPHTB',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => HomePage())
                        );
                      },
                    ),
                  _menuItem(
                      icon: Icons.description, 
                      label: 'Rekap',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PBBPage())
                        );
                      },
                    ),
                  _menuItem(
                      icon: Icons.description, 
                      label: 'Layanan\nKeliling',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LayananKelilingPage())
                        );
                      },
                    ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 30
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              label,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}