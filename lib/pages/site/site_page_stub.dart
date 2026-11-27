import 'package:flutter/material.dart';

class SitePagePlataforma extends StatelessWidget {
  const SitePagePlataforma({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Site da Empresa'),
        backgroundColor: const Color(0xFF4263A6),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.language,
                size: 64,
                color: Color(0xFF4263A6),
              ),
              SizedBox(height: 20),
              Text(
                'Site indisponível nesta plataforma.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Utilize uma plataforma compatível '
                'para acessar nosso site.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
