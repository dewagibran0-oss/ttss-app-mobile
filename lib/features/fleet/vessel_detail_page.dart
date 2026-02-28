import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../dashboard/domain/vessel_model.dart';

class VesselDetailPage extends StatelessWidget {
  final Vessel vessel;
  const VesselDetailPage({super.key, required this.vessel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F9),
      appBar: AppBar(
        title: Text(
          vessel.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primaryNavy,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Info Card
            _buildTopProfile(),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildSpecSection("PRINCIPAL PARTICULARS", [
                    _specRow("Type of Vessel", vessel.specs['type']),
                    _specRow("Flag", vessel.specs['flag']),
                    _specRow("Year Built", vessel.specs['built']),
                    _specRow("Material", vessel.specs['material']),
                    _specRow("LOA", vessel.specs['loa']),
                    _specRow("GRT / GT", vessel.specs['gt']),
                    _specRow("DWT", vessel.specs['dwt']),
                  ]),
                  const SizedBox(height: 20),
                  _buildSpecSection("PROPULSION & PERFORMANCE", [
                    _specRow("Main Engine", vessel.specs['engine']),
                    _specRow("Max Speed", vessel.specs['speed']),
                    _specRow("Cargo Capacity", vessel.specs['cargo']),
                  ]),
                  const SizedBox(height: 20),
                  _buildSpecSection("OTHERS", [
                    _specRow("Crew", vessel.specs['crew']),
                    _specRow("Validity", vessel.specs['validity']),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopProfile() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: const BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.directions_boat,
            size: 80,
            color: AppColors.goldMaritime,
          ),
          const SizedBox(height: 15),
          Text(
            vessel.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: vessel.statusColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              vessel.status,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecSection(String title, List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
              fontSize: 16,
            ),
          ),
          const Divider(height: 30),
          ...children,
        ],
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
