import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../domain/vessel_model.dart';
import 'dashboard_provider.dart';
import 'widgets/vessel_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Vessel> vessels = ref.watch(vesselListProvider);
    // Mengambil lebar layar untuk perhitungan responsif
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              // Padding responsif: mengecil di layar sempit
              padding: EdgeInsets.fromLTRB(
                screenWidth * 0.05,
                25,
                screenWidth * 0.05,
                40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSummaryCard(vessels.length),
                  const SizedBox(height: 32),
                  _buildSectionHeader(
                    "Operational Insights",
                    Icons.insights_rounded,
                  ),
                  const SizedBox(height: 16),
                  _buildStatsGrid(screenWidth), // Kirim lebar layar ke grid
                  const SizedBox(height: 32),
                  _buildSectionHeader(
                    "Active Fleet Status",
                    Icons.directions_boat_filled_rounded,
                  ),
                  const SizedBox(height: 16),
                  // List Kapal
                  ...vessels.map(
                    (vessel) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: VesselCard(vessel: vessel),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      floating: true,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primaryNavy,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        title: FittedBox(
          // Agar judul tidak pecah di HP kecil
          alignment: Alignment.bottomLeft,
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "PT. TUJUH TUNAS SATU SAMUDERA",
                style: TextStyle(
                  fontSize: 8,
                  color: Colors.white60,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              Text(
                "FLEET MONITOR",
                style: AppTypography.h1.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.notifications_active_outlined,
            color: Colors.white,
            size: 22,
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSummaryCard(int total) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [AppColors.primaryNavy, Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNavy.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TOTAL FLEET CAPACITY",
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    FittedBox(
                      child: Text(
                        "$total",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8, left: 8),
                      child: Text(
                        "Units",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Wrap menggantikan Row agar tidak overflow ke samping
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    _buildIndicator(Colors.green, "Operational", "3"),
                    _buildIndicator(AppColors.goldMaritime, "Standby", "1"),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              Icons.anchor,
              size: 100,
              color: Colors.white.withOpacity(0.03),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicator(Color color, String label, String count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          "$count $label",
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(double width) {
    // Rasio dinamis: Jika layar sangat sempit, kotak dibuat sedikit lebih tinggi
    double childAspectRatio = width < 360 ? 1.5 : 1.9;

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: childAspectRatio,
      children: [
        _buildStatCard(
          "CARGO CAP",
          "725",
          "Tons",
          Icons.inventory_2_outlined,
          Colors.blue,
        ),
        _buildStatCard(
          "AVG SPEED",
          "7.5",
          "Knt",
          Icons.speed_rounded,
          Colors.orange,
        ),
        _buildStatCard(
          "FUEL",
          "82",
          "%",
          Icons.local_gas_station_rounded,
          Colors.teal,
        ),
        _buildStatCard(
          "CREW",
          "28",
          "Pax",
          Icons.engineering_outlined,
          Colors.indigo,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    String unit,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 18),
          const Spacer(),
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w800,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            // Mencegah teks angka meluap keluar kotak
            fit: BoxFit.scaleDown,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryNavy,
                  ),
                ),
                const SizedBox(width: 2),
                Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryNavy, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: AppColors.primaryNavy,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          width: 30,
          height: 2,
          color: AppColors.goldMaritime.withOpacity(0.3),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Center(
      child: Opacity(
        opacity: 0.5,
        child: Text(
          "DIGITAL MARITIME SYSTEM V1.0",
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }
}
