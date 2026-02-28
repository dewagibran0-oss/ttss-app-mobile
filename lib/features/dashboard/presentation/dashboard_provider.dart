import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/vessel_model.dart';

final vesselListProvider = Provider<List<Vessel>>((ref) {
  return [
    // --- KAPAL UTAMA (SPOTLIGHT) ---
    Vessel(
      name: "DIAN YUSPA",
      image: "assets/images/dianyuspa.jpg",
      status: "Available",
      location: "Anchorage Balikpapan",
      statusColor: const Color(0xFF10B981), // Emerald Green
      specs: {
        'type': 'Self Propelled Oil Barge (SPOB)',
        'flag': 'Indonesia',
        'built': 'Samarinda, 2020',
        'gt': '125 GT',
        'dwt': '350.00 Ton',
        'engine': 'Yanmar 6AYM-WET',
        'speed': '9.00 Knot',
        'crew': '8 Persons',
        'validity': '22 Agustus 2027',
        'next_ss': 'Mei 2025',
        'cargo_type': 'Marine Fuel Oil / HSD',
      },
    ),

    // --- KAPAL DALAM STATUS TC (TIME CHARTER) ---
    Vessel(
      name: "TUJUH TUNAS",
      image: "assets/images/tujuhtunas.jpg",
      status: "On Time Charter",
      location: "Perairan Samarinda - Jetty Adani",
      statusColor: const Color(0xFFF59E0B), // Amber Gold
      specs: {
        'type': 'Self Propelled Oil Barge (SPOB)',
        'flag': 'Indonesia',
        'built': 'Samarinda, 2013',
        'gt': '82 GT',
        'dwt': '205.00 Ton',
        'engine': 'Mitsubishi 6B22 (2 x 230 HP)',
        'speed': '7.00 Knot',
        'crew': '6 Persons',
        'validity': '13 Januari 2026',
        'charterer': 'PT. Pertamina Patra Niaga',
        'contract_end': 'Desember 2026',
      },
    ),
    Vessel(
      name: "WALI WALI",
      image: "assets/images/wali.jpeg",
      status: "On Time Charter",
      location: "Muara Berau Transfer Point",
      statusColor: const Color(0xFFF59E0B),
      specs: {
        'type': 'Self Propelled Oil Barge (SPOB)',
        'flag': 'Indonesia',
        'built': 'Samarinda, 2015',
        'gt': '90 GT',
        'dwt': '220.00 Ton',
        'engine': 'Mitsubishi 6D16',
        'speed': '6.50 Knot',
        'crew': '6 Persons',
        'validity': '20 Mei 2026',
        'charterer': 'Private Charterer',
        'contract_end': 'Juni 2026',
      },
    ),
    Vessel(
      name: "BMP 1",
      image: "assets/images/bmp1.jpeg",
      status: "On Time Charter",
      location: "Perairan Mahakam",
      statusColor: const Color(0xFFF59E0B),
      specs: {
        'type': 'Self Propelled Oil Barge (SPOB)',
        'flag': 'Indonesia',
        'built': 'Samarinda, 2018',
        'gt': '110 GT',
        'dwt': '300.00 Ton',
        'engine': 'Mitsubishi 8DC9',
        'speed': '8.00 Knot',
        'crew': '8 Persons',
        'validity': '15 November 2026',
        'charterer': 'Logistics Supply Chain',
        'contract_end': 'Januari 2027',
      },
    ),
  ];
});

// Provider tambahan untuk menghitung statistik Dashboard secara otomatis
final fleetStatsProvider = Provider((ref) {
  final vessels = ref.watch(vesselListProvider);

  return {
    'total': vessels.length,
    'available': vessels.where((v) => v.status == 'Available').length,
    'on_tc': vessels.where((v) => v.status == 'On Time Charter').length,
    'total_dwt': vessels.fold<double>(0, (sum, v) {
      final dwtString = v.specs['dwt']?.split(' ')[0] ?? '0';
      return sum + double.parse(dwtString);
    }),
  };
});
