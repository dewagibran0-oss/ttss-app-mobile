import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import '../../../core/constants/app_colors.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  String selectedCategory = "All";

  final List<Map<String, String>> _allGalleryItems = [
    {
      'image': 'assets/images/dianyuspa.jpg',
      'title': 'SPOB Dian Yuspa',
      'category': 'Fleet',
      'desc': 'Kapasitas 3500 KL - Armada Utama Kaltim',
    },

    {
      'image': 'assets/images/wali.jpeg',
      'title': 'SPOB WALI-WALI',
      'category': 'Fleet',
      'desc': 'Kapasitas 3500 KL - Armada Utama Kaltim',
    },

    {
      'image': 'assets/images/bmp1.jpeg',
      'title': 'SPOB BMP 1',
      'category': 'Fleet',
      'desc': 'Kapasitas 3500 KL - Armada Utama Kaltim',
    },

    {
      'image': 'assets/images/tujuhtunas.jpg',
      'title': 'SPOB Tujuh Tunas',
      'category': 'Fleet',
      'desc': 'Kapasitas 3500 KL - Armada Utama Kaltim',
    },

    {
      'image': 'assets/images/spobwali.jpeg',
      'title': 'SPOB WALI WALI',
      'category': 'Fleet',
      'desc': 'SPOB WALI WALI',
    },
    {
      'image': 'assets/images/si.jpeg',
      'title': 'Vessel Loading',
      'category': 'Operational',
      'desc': 'Proses distribusi BBM di tengah laut',
    },
    {
      'image': 'assets/images/cek.jpg',
      'title': 'Maintenance Day',
      'category': 'Technical',
      'desc': 'Pengecekan rutin mesin penggerak',
    },
    {
      'image': 'assets/images/suplai.jpeg',
      'title': 'Fuel Supply',
      'category': 'Logistics',
      'desc': 'Suplai High Speed Diesel untuk industri',
    },
    {
      'image': 'assets/images/dar.jpeg',
      'title': 'Industrial Truck',
      'category': 'Logistics',
      'desc': 'Transportasi darat standar industri',
    },

    {
      'image': 'assets/images/fuel.jpeg',
      'title': 'Industrial BBM',
      'category': 'Logistics',
      'desc': 'BBM',
    },

    {
      'image': 'assets/images/new.jpeg',
      'title': 'BMP 1',
      'category': 'Fleet',
      'desc': 'SPOB BMP 1 di Pelabuhan',
    },
    {
      'image': 'assets/images/pan.jpeg',
      'title': 'Anchorage Point',
      'category': 'Fleet',
      'desc': 'Kapal bersandar di perairan Balikpapan',
    },
  ];

  List<Map<String, String>> get filteredItems {
    if (selectedCategory == "All") return _allGalleryItems;
    return _allGalleryItems
        .where((item) => item['category'] == selectedCategory)
        .toList();
  }

  // --- FUNGSI DOWNLOAD (SIMPAN KE GALERI) ---
  Future<void> _downloadImage(String assetPath) async {
    try {
      // Menampilkan loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(color: AppColors.goldMaritime),
        ),
      );

      // Copy asset ke temporary file agar bisa disimpan oleh Gal
      final byteData = await rootBundle.load(assetPath);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/${assetPath.split('/').last}');
      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
      );

      await Gal.putImage(file.path);

      if (!mounted) return;
      Navigator.pop(context); // Tutup loading
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("✅ Berhasil disimpan ke Galeri!"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("❌ Gagal menyimpan: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // --- FUNGSI SHARE KE WHATSAPP/LAINNYA ---
  Future<void> _shareImage(String assetPath, String title) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/share_${assetPath.split('/').last}');
      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
      );

      await Share.shareXFiles([
        XFile(file.path),
      ], text: 'Lihat armada TTSS Maritime: $title');
    } catch (e) {
      debugPrint("Error sharing: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [_buildMegahHeader(), _buildFilterBar(), _buildMasonryGrid()],
      ),
    );
  }

  Widget _buildMegahHeader() {
    return SliverAppBar(
      expandedHeight: 160,
      backgroundColor: AppColors.primaryNavy,
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "OFFICIAL",
                style: TextStyle(
                  color: AppColors.goldMaritime.withOpacity(0.8),
                  letterSpacing: 4,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "FLEET GALLERY",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 60,
                height: 4,
                color: AppColors.goldMaritime,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    final categories = [
      "All",
      "Fleet",
      "Operational",
      "Logistics",
      "Technical",
    ];
    return SliverToBoxAdapter(
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            bool isSelected = selectedCategory == categories[index];
            return GestureDetector(
              onTap: () => setState(() => selectedCategory = categories[index]),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.goldMaritime
                      : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: isSelected ? AppColors.goldMaritime : Colors.white10,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMasonryGrid() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 120),
      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        itemBuilder: (context, index) {
          final item = filteredItems[index];
          return GestureDetector(
            onTap: () => _showActionSheet(item),
            child: Hero(
              tag: 'img_$index',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(item['image']!, fit: BoxFit.cover),
              ),
            ),
          );
        },
        childCount: filteredItems.length,
      ),
    );
  }

  // --- POPUP MENU AKSI (DOWNLOAD & SHARE) ---
  void _showActionSheet(Map<String, String> item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              item['title']!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item['desc']!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white60),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.download_rounded,
                    label: "Download",
                    color: Colors.blueAccent,
                    onTap: () {
                      Navigator.pop(context);
                      _downloadImage(item['image']!);
                    },
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.share_rounded,
                    label: "Share",
                    color: const Color(0xFF25D366), // Warna WhatsApp
                    onTap: () {
                      Navigator.pop(context);
                      _shareImage(item['image']!, item['title']!);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
