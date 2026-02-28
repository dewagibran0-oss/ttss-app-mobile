import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'dashboard_page.dart';
import '../../company/company_page.dart';
import '../../docs/presentation/docs_page.dart';
import '../../agency/presentation/agency_page.dart';
import '../../gallery/gallery_page.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  // Index 2 adalah Home (Dashboard) agar dia di tengah secara logika
  int _currentIndex = 2;

  // Urutan halaman disesuaikan dengan posisi tombol di Bottom Bar
  // 0: Agency, 1: Docs, 2: Home, 3: Company, 4: Gallery (Contoh tambahan)
  final List<Widget> _pages = [
    const AgencyPage(), // Index 0
    const DocsPage(), // Index 1
    const DashboardPage(), // Index 2 (Center)
    const CompanyPage(), // Index 3
    const GalleryPage(), // Index 4 (Opsional)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extend body agar konten bisa terlihat di belakang bar jika transparan
      extendBody: true,

      // Menggunakan IndexedStack agar state halaman terjaga & NO LAG
      body: IndexedStack(index: _currentIndex, children: _pages),

      // TOMBOL HOME TENGAH (DOCKING)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 70,
        width: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryNavy,
              AppColors.primaryNavy.withBlue(150),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryNavy.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => _onItemTapped(2),
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Icon(
            Icons.home_rounded,
            size: 32,
            color: _currentIndex == 2 ? AppColors.goldMaritime : Colors.white,
          ),
        ),
      ),

      // BOTTOM NAVIGATION BAR DENGAN NOTCH
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10, // Jarak lekukan dengan tombol
        color: Colors.white,
        elevation: 20,
        child: Container(
          height: 65,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // SISI KIRI
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildNavItem(0, Icons.business_center_rounded, "Agency"),
                  _buildNavItem(1, Icons.description_rounded, "Docs"),
                ],
              ),

              // SISI KANAN
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildNavItem(3, Icons.business_rounded, "Company"),
                  _buildNavItem(4, Icons.collections_rounded, "Gallery"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper untuk membuat item navigasi agar kode bersih & konsisten
  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _currentIndex == index;
    return MaterialButton(
      minWidth: MediaQuery.of(context).size.width / 5.5, // Responsive width
      onPressed: () => _onItemTapped(index),
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primaryNavy : Colors.grey.shade400,
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? AppColors.primaryNavy : Colors.grey.shade500,
            ),
          ),
          // Indikator titik kecil saat aktif
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 2),
              height: 4,
              width: 4,
              decoration: const BoxDecoration(
                color: AppColors.goldMaritime,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
