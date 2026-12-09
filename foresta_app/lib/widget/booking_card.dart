import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/pemesanan.dart';
import 'product_card.dart';

class BookingCard extends StatelessWidget {
  final Pemesanan pemesanan;
  final VoidCallback onTap;

  const BookingCard({
    Key? key,
    required this.pemesanan,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color badgeColor = AppTheme.secondaryGreen;
    if (pemesanan.statusPesanan == 'Dibatalkan') {
      badgeColor = AppTheme.errorRed;
    } else if (pemesanan.statusPesanan == 'Proses') {
      badgeColor = AppTheme.warningYellow;
    }

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1.5,
        margin: const EdgeInsets.only(bottom: 12),
        color: AppTheme.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    pemesanan.kodeBooking,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: badgeColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      pemesanan.statusPesanan,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: badgeColor,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 18),
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryGreen.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      ProductCard.iconForCategory(pemesanan.kategori),
                      color: AppTheme.primaryGreen,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pemesanan.namaProduk,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${pemesanan.tanggalAmbil} s/d ${pemesanan.tanggalKembali}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textGrey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${FormatHelper.formatRupiah(pemesanan.totalHarga)} • ${pemesanan.metodePembayaran}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
