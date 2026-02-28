import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';
import '../../../core/constants/app_colors.dart';

class DocsPage extends StatelessWidget {
  const DocsPage({super.key});

  Future<void> _downloadAndOpenFile(BuildContext context, String title) async {
    final Map<String, String> fileMapping = {
      "SIUPAL": "siupal.pdf",
      "SKT": "skt.pdf",
      "Sertifikat Izin Usaha": "izin_usaha.pdf",
      "Izin Gangguan (HO)": "ho.pdf",
      "MENKUMHAM": "menkumham.pdf",
      "Domisili": "domisili.pdf",
      "Armada Kapal": "armada.pdf",
    };

    String? fileName = fileMapping[title];
    if (fileName == null) return;

    try {
      // Show Modern Loading Dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(color: AppColors.goldMaritime),
        ),
      );

      final byteData = await rootBundle.load("assets/docs/$fileName");
      final directory = await getTemporaryDirectory();
      final file = File("${directory.path}/$fileName");

      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
      );

      Navigator.pop(context); // Close Loading
      await OpenFilex.open(file.path);
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("File assets/docs/$fileName not found!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(child: _buildHeaderStats()),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildSectionTitle("Legal Company Documents"),
                const SizedBox(height: 15),
                _buildDocCard(
                  context,
                  "SIUPAL",
                  "Surat Izin Usaha Perusahaan Angkutan Laut",
                  "1.2 MB",
                ),
                _buildDocCard(
                  context,
                  "SKT",
                  "Surat Keterangan Terdaftar",
                  "850 KB",
                ),
                _buildDocCard(
                  context,
                  "MENKUMHAM",
                  "Akta Pengesahan Badan Hukum",
                  "3.4 MB",
                ),
                _buildDocCard(
                  context,
                  "Domisili",
                  "Surat Keterangan Domisili",
                  "600 KB",
                ),
                const SizedBox(height: 20),
                _buildSectionTitle("Operational Permits"),
                const SizedBox(height: 15),
                _buildDocCard(
                  context,
                  "Sertifikat Izin Usaha",
                  "Izin Usaha Niaga & Umum",
                  "2.1 MB",
                ),
                _buildDocCard(
                  context,
                  "Izin Gangguan (HO)",
                  "Dokumen Lingkungan & HO",
                  "1.5 MB",
                ),
                _buildDocCard(
                  context,
                  "Armada Kapal",
                  "Grosse Akta & Daftar Armada",
                  "5.0 MB",
                ),
                const SizedBox(height: 100), // Bottom Spacer
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryNavy,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 20),
        title: const Text(
          "Digital Repository",
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryNavy, Color(0xFF1E293B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Positioned(
              right: -20,
              top: -10,
              child: Opacity(
                opacity: 0.1,
                child: Icon(
                  Icons.folder_copy_rounded,
                  size: 200,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.goldMaritime,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryNavy,
          ),
        ),
      ],
    );
  }

  Widget _buildDocCard(
    BuildContext context,
    String title,
    String desc,
    String size,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _downloadAndOpenFile(context, title),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildFileIcon(),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        desc,
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.storage_rounded,
                            size: 12,
                            color: AppColors.goldMaritime,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            size,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.circle, size: 4, color: Colors.grey),
                          const SizedBox(width: 12),
                          const Text(
                            "PDF DOCUMENT",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: const Icon(
                    Icons.open_in_new_rounded,
                    size: 18,
                    color: AppColors.primaryNavy,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileIcon() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red.shade400, Colors.red.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Icon(
        Icons.picture_as_pdf_rounded,
        color: Colors.white,
        size: 26,
      ),
    );
  }

  Widget _buildHeaderStats() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(25),
        image: DecorationImage(
          image: const NetworkImage(
            "https://www.transparenttextures.com/patterns/carbon-fibre.png",
          ),
          opacity: 0.1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem("Total Files", "7 Docs", Icons.insert_drive_file_rounded),
          Container(width: 1, height: 30, color: Colors.white24),
          _statItem("Status", "Offline", Icons.cloud_done_rounded),
          Container(width: 1, height: 30, color: Colors.white24),
          _statItem("Type", "Verified", Icons.verified_user_rounded),
        ],
      ),
    );
  }

  Widget _statItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppColors.goldMaritime, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 10),
        ),
      ],
    );
  }
}
