import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
// Sesuaikan path import ini dengan struktur project Anda
import '../../../core/constants/app_colors.dart';

class AgencyPage extends StatefulWidget {
  const AgencyPage({super.key});

  @override
  State<AgencyPage> createState() => _AgencyPageState();
}

class _AgencyPageState extends State<AgencyPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  int _selectedFilterIndex = 0;

  final List<String> _categories = ["All Networks", "Head Office", "Branches"];

  final List<Map<String, dynamic>> _agencies = [
    {
      "id": "HO-001",
      "region": "PUSAT - BALIKPAPAN",
      "agency": "PT Pelayaran Tujuh Tunas Satu Samudera",
      "pic_name": "Farid Hermawan",
      "pic_role": "Managing Director",
      "image": "assets/images/baim.png",
      "address": "JL. Mulawarman No 55 RT 21, Lamaru, Balikpapan Timur",
      "phone": "+6281111801949",
      "tel": "05427210436",
      "email": "ttss.pt@gmail.com",
      "isPusat": true,
    },
    {
      "id": "BO-002",
      "region": "SUMATERA SELATAN",
      "agency": "Palembang Agency",
      "pic_name": "Asep Suanda",
      "pic_role": "Branch Manager",
      "image": "assets/images/asep.jpeg",
      "address": "Perumahan Berkah Abadi Residence Blok A No 04, Palembang",
      "phone": "+6281111801949",
      "tel": "05427210436",
      "email": "ttsplbg@gmail.com",
      "isPusat": false,
    },
    {
      "id": "BO-003",
      "region": "KALIMANTAN TIMUR",
      "agency": "Berau Agency",
      "pic_name": "Eka Darma Subianto",
      "pic_role": "Operations Lead",
      "image": "assets/images/eka.jpeg",
      "address": "Perumahan Griya Banua Residence Tanjung Redeb, Berau",
      "phone": "+6281111801949",
      "tel": "05427210436",
      "email": "ttss.pt@gmail.com",
      "isPusat": false,
    },
    {
      "id": "BO-004",
      "region": "KALIMANTAN TIMUR",
      "agency": "Bontang Agency",
      "pic_name": "Aryani Maya Sari",
      "pic_role": "Agency Staff",
      "image": "assets/images/aryani.jpeg",
      "address": "JL.Wr. Supratman Rt.27 No.34 Tj laut, Bontang",
      "phone": "+6281111801949",
      "tel": "05427210436",
      "email": "ttss.pt@gmail.com",
      "isPusat": false,
    },
    {
      "id": "BO-005",
      "region": "SULAWESI UTARA",
      "agency": "Labuan Uki Agency",
      "pic_name": "Amar Ma'ruf",
      "pic_role": "Branch Manager",
      "image": "assets/images/amar.jpg",
      "address": "Desa Lolak, Kec. Lolak, Kab, Bolaang Mongondow",
      "phone": "+6281111801949",
      "tel": "05427210436",
      "email": "tujuhtunassatusamudera@gmail.com",
      "isPusat": false,
    },
    {
      "id": "BO-006",
      "region": "SURABAYA",
      "agency": "Surabaya Agency",
      "pic_name": "Maman Kalimas",
      "pic_role": "Branch Manager",
      "image": "assets/images/maman.jpg",
      "address": "Jl perak Timur 534 A Tanjung Perak - Surabaya",
      "phone": "+6281111801949",
      "tel": "03135967068",
      "email": "tujuhtunassatusamudera@gmail.com",
      "isPusat": false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Fungsi Action No Bug
  Future<void> _launchAction(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint("Could not launch $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    // Logika Filter
    final filteredData = _agencies.where((item) {
      final query = _searchQuery.toLowerCase();
      final matchText =
          item['agency'].toLowerCase().contains(query) ||
          item['region'].toLowerCase().contains(query) ||
          item['pic_name'].toLowerCase().contains(query);

      if (_selectedFilterIndex == 1) return matchText && item['isPusat'];
      if (_selectedFilterIndex == 2) return matchText && !item['isPusat'];
      return matchText;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          _buildSearchFilterPanel(),
          filteredData.isEmpty
              ? const SliverFillRemaining(
                  child: Center(child: Text("No agency data found.")),
                )
              : SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildModernCard(filteredData[index]),
                      childCount: filteredData.length,
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 160,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primaryNavy,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
        title: const Text(
          "Agency Directory",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: AppColors.primaryNavy),
            Positioned(
              right: -30,
              top: -20,
              child: Icon(
                Icons.location_on_rounded,
                size: 180,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchFilterPanel() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Box
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                decoration: const InputDecoration(
                  hintText: "Search city or agent...",
                  prefixIcon: Icon(Icons.search, color: AppColors.primaryNavy),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Filter Chips
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedFilterIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_categories[index]),
                      selected: isSelected,
                      onSelected: (v) =>
                          setState(() => _selectedFilterIndex = index),
                      selectedColor: AppColors.primaryNavy,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : AppColors.primaryNavy,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNavy.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian 1: Region Label
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryNavy.withOpacity(0.03),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.map_outlined,
                  size: 16,
                  color: AppColors.goldMaritime,
                ),
                const SizedBox(width: 8),
                Text(
                  data['region'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    color: AppColors.primaryNavy,
                    letterSpacing: 1,
                  ),
                ),
                const Spacer(),
                if (data['isPusat'])
                  const Icon(Icons.verified, size: 16, color: Colors.blue),
              ],
            ),
          ),

          // Bagian 2: Agency Information
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['agency'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    color: AppColors.primaryNavy,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.business_rounded,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        data['address'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bagian 3: PIC Info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.primaryNavy.withOpacity(0.1),
                    backgroundImage: AssetImage(data['image']),
                    onBackgroundImageError: (_, __) =>
                        const Icon(Icons.person, color: AppColors.primaryNavy),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['pic_name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        data['pic_role'],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Bagian 4: Action Buttons (FULL CONTACT)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                _buildQuickAction(
                  icon: Icons.phone_forwarded_rounded,
                  label: "Call",
                  color: Colors.blue.shade700,
                  onTap: () => _launchAction("tel:${data['tel']}"),
                ),
                const SizedBox(width: 10),
                _buildQuickAction(
                  icon: Icons.chat_bubble_rounded,
                  label: "WhatsApp",
                  color: Colors.green.shade600,
                  onTap: () {
                    final cleanPhone = data['phone'].replaceAll(
                      RegExp(r'[^0-9]'),
                      '',
                    );
                    _launchAction("https://wa.me/$cleanPhone");
                  },
                ),
                const SizedBox(width: 10),
                _buildQuickAction(
                  icon: Icons.alternate_email_rounded,
                  label: "Email",
                  color: Colors.red.shade400,
                  onTap: () => _launchAction("mailto:${data['email']}"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
