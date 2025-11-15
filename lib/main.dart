import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // 1. Kita ubah judul AppBar
        appBar: AppBar(
          title: const Text('Dashboard'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        
        backgroundColor: Colors.grey[100],
        
       
body: ListView(
  children: [
            
            
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
              child: Text(
                'Kategori Pilihan',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
            _buildCategoryGrid(), 
            
            
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
              child: Text(
                'Informasi Singkat',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
            _buildInfoCard(), 
            
            
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
              child: Text(
                'Aktivitas Terakhir',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
            
           
               _buildActivityList(), 
            
          ],
        ),
      ),
    );
  }

 // --- WIDGET UNTUK BAGIAN 1: GRIDVIEW (VERSI DENGAN GAMBAR) ---
  Widget _buildCategoryGrid() {
    
    return GridView.count(
      crossAxisCount: 4, 
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      mainAxisSpacing: 8.0, 
      crossAxisSpacing: 8.0, 
      
      children: [
        
        _buildCategoryItem(
          'https://cdn-icons-png.flaticon.com/128/1828/1828884.png',
          'Favorit',
        ),
        _buildCategoryItem(
          'https://cdn-icons-png.flaticon.com/128/3503/3503175.png',
          'Riwayat',
        ),
        _buildCategoryItem(
          'https://cdn-icons-png.flaticon.com/128/2040/2040504.png',
          'Pengaturan',
        ),
        _buildCategoryItem(
          'https://cdn-icons-png.flaticon.com/128/456/456212.png',
          'Profil',
        ),
      ],
    );
  }

  // Widget untuk 1 item di GridView Kategori (VERSI DENGAN GAMBAR)
  Widget _buildCategoryItem(String imageUrl, String label) {
    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), 
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            
            Image.network(
              imageUrl,
              height: 40.0, 
              width: 40.0, 
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8.0),
            Text(label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  // --- WIDGET UNTUK BAGIAN 2: CARD ---
  // --- WIDGET UNTUK BAGIAN 2: CARD (VERSI RINGKASAN STATISTIK) ---
  Widget _buildInfoCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround, 
          children: [
           
            _buildStatItem(Icons.inventory_2, 'Total Produk', '150'),
            
            
            Container(
              height: 50.0,
              width: 1.0,
              color: Colors.grey[300],
            ),
            
            
            _buildStatItem(Icons.receipt, 'Pesanan Baru', '5'),
            
            
            Container(
              height: 50.0,
              width: 1.0,
              color: Colors.grey[300],
            ),
            
            
            _buildStatItem(Icons.group, 'Pengunjung', '420'),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPER UNTUK 1 ITEM STATISTIK ---
  
  Widget _buildStatItem(IconData icon, String title, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min, 
      children: [
        Icon(icon, color: Colors.indigo, size: 30.0),
        const SizedBox(height: 8.0),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14.0,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4.0),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  
  Widget _buildActivityList() {
    return ListView.builder(
      shrinkWrap: true, // 
    physics: const NeverScrollableScrollPhysics(),
      itemCount: 5, // 5 aktivitas terakhir
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemBuilder: (context, index) {
        return Card(
          elevation: 1.0,
          margin: const EdgeInsets.symmetric(vertical: 4.0),
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.receipt),
            ),
            title: Text('Aktivitas ${index + 1}'),
            subtitle: Text('Detail untuk aktivitas ${index + 1}...'),
          ),
        );
      },
    );
  }
}