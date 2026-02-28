import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';

class CompanyPage extends StatefulWidget {
  const CompanyPage({super.key});

  @override
  State<CompanyPage> createState() => _CompanyPageState();
}

class _CompanyPageState extends State<CompanyPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ScrollController _scrollController;
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _scrollController = ScrollController()
      ..addListener(() {
        if (mounted) setState(() => _scrollOffset = _scrollController.offset);
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint("Gagal memuat: $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // Deep Navy for premium feel
      body: NestedScrollView(
        controller: _scrollController,
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          _buildAdvancedAppBar(innerBoxIsScrolled),
          _buildElegantTabBar(),
        ],
        body: Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF8FAFC),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildAboutSection(),
              _buildVisionMissionSection(),
              _buildFleetSection(),
              _buildLegalSection(),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildModernFAB(),
    );
  }

  // --- 1. ADVANCED APP BAR WITH PARALLAX ---
  Widget _buildAdvancedAppBar(bool isScrolled) {
    return SliverAppBar(
      expandedHeight: 400.0,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryNavy,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Background Image with Parallax
            Transform.scale(
              scale: 1.1,
              child: Transform.translate(
                offset: Offset(0, _scrollOffset * 0.5),
                child: Image.asset(
                  'assets/images/hero.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) =>
                      Container(color: AppColors.primaryNavy),
                ),
              ),
            ),
            // Multi-layer Gradients
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    AppColors.primaryNavy.withOpacity(0.8),
                    const Color(0xFF0F172A),
                  ],
                ),
              ),
            ),
            // Hero Content
            _buildHeroOverlayContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroOverlayContent() {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.goldMaritime,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "ESTABLISHED 2007",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 10,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "TUJUH TUNAS\nSATU SAMUDERA",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(width: 40, height: 2, color: AppColors.goldMaritime),
              const SizedBox(width: 10),
              const Text(
                "Leading Maritime Energy Logistics",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- 2. ELEGANT STICKY TAB BAR ---
  Widget _buildElegantTabBar() {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _SliverAppBarDelegate(
        Container(
          height: 60,
          decoration: const BoxDecoration(
            color: Color(0xFF0F172A),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
          ),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            indicatorColor: AppColors.goldMaritime,
            indicatorWeight: 4,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white38,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
            tabs: const [
              Tab(text: "STORY"),
              Tab(text: "PURPOSE"),
              Tab(text: "FLEET & BIZ"),
              Tab(text: "COMPLIANCE"),
            ],
          ),
        ),
      ),
    );
  }

  // --- 3. SECTION CONTENT: ABOUT ---
  Widget _buildAboutSection() {
    return ListView(
      padding: const EdgeInsets.all(25),
      children: [
        const Text(
          "Our Journey",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryNavy,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "PT. Pelayaran Tujuh Tunas Satu Samudera merupakan perusahaan swasta nasional yang berkedudukan di Kota Balikpapan didirikan pada tahun 2007 berdasarkan Akta Pendirian No.28 tg| 22-12-2007 dihadapan Notaris Hema Loka, S.H di Balikpapan dengan Akta Perubahan Terakhir No. 144 tg| 31-03-2017 Notaris : Sat Siwi Rahayu, SH di Balikpapan. PT. Pelayaran Tujuh Tunas Satu Samudera bergerak dibidang usaha jasa persewaan alat-alat transportasi khususnya Kapal SPOB, penjualan dan pengangkutan Bahan Bakar Minyak (Trading & Transportir).",
          style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.7),
        ),
        const SizedBox(height: 30),
        _buildImageInfoCard(
          "Operational Excellence",
          "Memastikan setiap barel minyak sampai tepat waktu.",
          'assets/images/bg.jpeg',
        ),
        const SizedBox(height: 30),
        _buildStatBanner(),
        const SizedBox(height: 30),
        _buildContactSection(),
        const SizedBox(height: 100),
      ],
    );
  }

  // --- 4. SECTION CONTENT: VISION & MISSION ---
  Widget _buildVisionMissionSection() {
    return ListView(
      padding: const EdgeInsets.all(25),
      children: [
        _buildVisionCard(),
        const SizedBox(height: 40),
        const Text(
          "Strategic Missions",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryNavy,
          ),
        ),
        const SizedBox(height: 20),
        _buildMissionImageItem(
          "01",
          "Quality",
          "Mutu dan kualitas menjadi prioritas kami.",
          'assets/images/visi.png',
        ),
        _buildMissionImageItem(
          "02",
          "Reliability",
          "Mengutamakan profesionalisme dalam menjalankan distribusi perdagangan bahan bakar minyak (BBM)",
          'assets/images/visi2.png',
        ),
        _buildMissionImageItem(
          "03",
          "Human Capital",
          "Membangun dan mengembangkan jaringan kemitraan usaha di semua bidang usaha berbasis manajamen dan kinerja sumber daya manusia yang berkualitas dan handal.",
          'assets/images/cek.jpg',
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  // --- 5. SECTION CONTENT: FLEET & BIZ ---
  Widget _buildFleetSection() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const Padding(
          padding: EdgeInsets.all(25),
          child: Text(
            "Our Fleet & Services",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryNavy,
            ),
          ),
        ),
        _buildFleetHorizontalScroll(),
        const SizedBox(height: 30),
        _buildBusinessGrid(),
        const SizedBox(height: 100),
      ],
    );
  }

  // --- 6. SECTION CONTENT: LEGAL ---
  Widget _buildLegalSection() {
    return ListView(
      padding: const EdgeInsets.all(25),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20),
            ],
          ),
          child: Column(
            children: [
              const Icon(Icons.verified_user, color: Colors.green, size: 50),
              const SizedBox(height: 10),
              const Text(
                "Fully Certified",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryNavy,
                ),
              ),
              const Text(
                "Kepatuhan hukum adalah pondasi bisnis kami.",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 20),
              const Divider(),
              _buildLegalRow("Director", "MASKUR"),
              _buildLegalRow("SIUPAL No.", "B.X-114/AL001"),
              _buildLegalRow("Tax ID", "02.883.634.5-721.000"),
              _buildLegalRow("Notary", "HEMA LOKA, SH NO.28 / 2007"),
            ],
          ),
        ),
      ],
    );
  }

  // --- REUSABLE COMPONENTS ---

  Widget _buildImageInfoCard(String title, String sub, String img) {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black87],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              sub,
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBanner() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("17+", "Years Experience"),
          _statItem("50+", "Qualified Crew"),
          _statItem("100%", "Safe Delivery"),
        ],
      ),
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      children: [
        Text(
          val,
          style: const TextStyle(
            color: AppColors.goldMaritime,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildVisionCard() {
    return Stack(
      children: [
        Container(
          height: 180,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            image: const DecorationImage(
              image: AssetImage('assets/images/vision_bg.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          height: 180,
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: AppColors.primaryNavy.withOpacity(0.85),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, color: AppColors.goldMaritime, size: 30),
              SizedBox(height: 15),
              Text(
                "“Menjadi perusahaan pelayaran profesional dan handal dalam pelayanan energi maritim nasional.”",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMissionImageItem(
    String num,
    String title,
    String desc,
    String img,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.primaryNavy,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  desc,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            num,
            style: TextStyle(
              color: AppColors.goldMaritime.withOpacity(0.3),
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFleetHorizontalScroll() {
    final images = [
      'bmp1.jpeg',
      'tujuhtunas.jpg',
      'wali.jpeg',
      'dianyuspa.jpg',
    ];
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Container(
            width: 300,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              image: DecorationImage(
                image: AssetImage('assets/images/${images[index]}'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                ),
              ),
              child: const Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "SPOB SERIES",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBusinessGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 15,
        children: [
          _bizCard(Icons.local_shipping, "Ship Charter"),
          _bizCard(Icons.ev_station, "Fuel Trading"),
          _bizCard(Icons.anchor, "Ship Agency"),
          _bizCard(Icons.engineering, "Technical Serv"),
        ],
      ),
    );
  }

  Widget _bizCard(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primaryNavy, size: 30),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: AppColors.primaryNavy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Connect With Us",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryNavy,
          ),
        ),
        const SizedBox(height: 15),
        _contactTile(
          Icons.phone,
          "Support Center",
          "(0542) 7210436",
          "tel:05427210436",
        ),
        _contactTile(
          Icons.mail_outline,
          "Business Inquiry",
          "ttss.pt@gmail.com",
          "mailto:ttss.pt@gmail.com",
        ),
        _contactTile(
          Icons.map_outlined,
          "Head Office",
          "Balikpapan, East Kalimantan",
          "",
        ),
      ],
    );
  }

  Widget _contactTile(IconData icon, String title, String val, String url) {
    return ListTile(
      onTap: url.isNotEmpty ? () => _launchURL(url) : null,
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: AppColors.goldMaritime.withOpacity(0.1),
        child: Icon(icon, color: AppColors.goldMaritime, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
      subtitle: Text(
        val,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.primaryNavy,
        ),
      ),
    );
  }

  Widget _buildLegalRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernFAB() {
    return FloatingActionButton.extended(
      onPressed: () => _launchURL("https://wa.me/6281111801949"),
      backgroundColor: AppColors.goldMaritime,
      icon: const Icon(Icons.chat_bubble_rounded, color: Colors.white),
      label: const Text(
        "CHAT EXPERT",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final Widget _tabBar;
  @override
  double get minExtent => 60;
  @override
  double get maxExtent => 60;
  @override
  Widget build(context, offset, overlaps) => _tabBar;
  @override
  bool shouldRebuild(_SliverAppBarDelegate old) => false;
}
