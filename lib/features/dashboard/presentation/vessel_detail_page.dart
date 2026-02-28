import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import '../domain/vessel_model.dart';
import '../../../../core/constants/app_colors.dart';

class VesselDetailPage extends StatefulWidget {
  final Vessel vessel;

  const VesselDetailPage({super.key, required this.vessel});

  @override
  State<VesselDetailPage> createState() => _VesselDetailPageState();
}

class _VesselDetailPageState extends State<VesselDetailPage> {
  @override
  void initState() {
    super.initState();
    // Set status bar transparan agar gambar header terlihat full
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Mengambil ukuran layar untuk responsivitas
    final size = MediaQuery.of(context).size;
    final bool isSmallScreen = size.width < 360;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildPremiumHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal:
                    size.width * 0.05, // Responsif horizontal padding (5%)
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel("OPERATIONAL METRICS"),
                  const SizedBox(height: 16),
                  _buildBentoGrid(isSmallScreen),

                  const SizedBox(height: 32),

                  _buildSectionLabel("TECHNICAL SPECIFICATION"),
                  const SizedBox(height: 16),
                  _buildDetailedSpecList(),

                  const SizedBox(height: 32),

                  _buildSectionLabel("LEGAL & CERTIFICATION"),
                  const SizedBox(height: 16),
                  _buildPremiumDocSection(),

                  const SizedBox(height: 40),
                  const _VesselFooter(),
                  // Memberikan jarak aman di bawah (bottom notch)
                  SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 1. HEADER DENGAN OPTIMASI IMAGE & HERO
  Widget _buildPremiumHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      stretch: true,
      elevation: 0,
      backgroundColor: AppColors.primaryNavy,
      leading: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Center(
          child: ClipOval(
            child: Material(
              color: Colors.black26,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_left_rounded,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
        ],
        centerTitle: true,
        title: Text(
          widget.vessel.name,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize:
                MediaQuery.of(context).size.width * 0.045, // Dynamic font size
            letterSpacing: 1.2,
            shadows: const [Shadow(blurRadius: 10, color: Colors.black45)],
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            // HERO ANIMATION: Hubungkan tag dengan list di dashboard
            Hero(
              tag: 'vessel-${widget.vessel.name}',
              child: Image.asset(
                widget.vessel.image,
                fit: BoxFit.cover,
                cacheWidth: 800,
              ),
            ),
            // Gradient Overlay yang lebih halus
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black38,
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.primaryNavy,
                  ],
                  stops: [0.0, 0.2, 0.6, 1.0],
                ),
              ),
            ),
            // Status Badge
            Positioned(
              bottom: 80,
              left: 0,
              right: 0,
              child: Center(child: _buildStatusBadge()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: widget.vessel.statusColor.withOpacity(0.2),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: widget.vessel.statusColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: widget.vessel.statusColor, blurRadius: 4),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.vessel.status.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 2. RESPONSIVE BENTO GRID
  Widget _buildBentoGrid(bool isSmallScreen) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Row(
              children: [
                _bentoItem(
                  "DEADWEIGHT",
                  widget.vessel.specs['dwt'] ?? "-",
                  Icons.scale,
                  Colors.blue,
                  2,
                ),
                const SizedBox(width: 12),
                _bentoItem(
                  "CREW",
                  widget.vessel.specs['crew'] ?? "-",
                  Icons.groups,
                  Colors.purple,
                  1,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _bentoItem(
                  "MAX SPEED",
                  widget.vessel.specs['speed'] ?? "-",
                  Icons.bolt,
                  Colors.orange,
                  1,
                ),
                const SizedBox(width: 12),
                _bentoItem(
                  "LOCATION",
                  widget.vessel.location,
                  Icons.explore,
                  Colors.teal,
                  2,
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _bentoItem(
    String label,
    String val,
    IconData icon,
    Color color,
    int flex,
  ) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 9,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              val,
              style: const TextStyle(
                color: AppColors.primaryNavy,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // 3. TECHNICAL SPEC DENGAN RE-USABLE TILE
  Widget _buildDetailedSpecList() {
    final specs = widget.vessel.specs;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _specTile("Main Engine", specs['engine'] ?? "-", Icons.settings),
          _divider(),
          _specTile("Year Built", specs['built'] ?? "-", Icons.event),
          _divider(),
          _specTile("Gross Tonnage", specs['gt'] ?? "-", Icons.layers),
          _divider(),
          _specTile("Flag State", specs['flag'] ?? "-", Icons.flag),
        ],
      ),
    );
  }

  Widget _buildPremiumDocSection() {
    return Column(
      children: [
        _docCard(
          "Classification Certificate",
          "Biro Klasifikasi Indonesia (BKI)",
          true,
        ),
        _docCard("SPOB Trading Permit", "Dirjen Perhubungan Laut", true),
        _docCard("Safety Management Cert", "Valid Until Dec 2026", false),
      ],
    );
  }

  Widget _docCard(String title, String subtitle, bool isSecure) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSecure ? Colors.transparent : Colors.orange.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.file_present_rounded, color: AppColors.primaryNavy),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: AppColors.primaryNavy,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Icon(
            isSecure ? Icons.verified_rounded : Icons.info_outline_rounded,
            color: isSecure ? Colors.green : Colors.orange,
            size: 18,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w900,
        color: Colors.grey,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _specTile(String label, String val, IconData icon) {
    return ListTile(
      dense: true,
      leading: Icon(icon, color: AppColors.goldMaritime, size: 18),
      title: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      trailing: Text(
        val,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.primaryNavy,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _divider() =>
      Divider(height: 1, color: Colors.grey.withOpacity(0.05), indent: 50);
}

// Separate Footer widget for better performance
class _VesselFooter extends StatelessWidget {
  const _VesselFooter();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: [
          Text(
            "PT TUJUH TUNAS SATU SAMUDERA",
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 4),
          Text(
            "Official Maritime Digital Asset • 2026",
            style: TextStyle(fontSize: 8, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
