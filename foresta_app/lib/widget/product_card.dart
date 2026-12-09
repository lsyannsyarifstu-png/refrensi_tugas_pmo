import 'package:flutter/material.dart';
import '../helpers/app_theme.dart';
import '../helpers/format_helper.dart';
import '../model/produk.dart';

class ProductCard extends StatelessWidget {
  final Produk produk;
  final VoidCallback onTap;
  final bool isGrid;
  final Widget? trailingAction;

  const ProductCard({
    Key? key,
    required this.produk,
    required this.onTap,
    this.isGrid = true,
    this.trailingAction,
  }) : super(key: key);

  static IconData iconForCategory(String? kategori) {
    switch (kategori) {
      case 'Tenda':
        return Icons.holiday_village_outlined;
      case 'Alat Pendakian':
        return Icons.backpack_outlined;
      case 'Pakaian & Sepatu':
        return Icons.checkroom_outlined;
      case 'Alat Masak':
        return Icons.outdoor_grill_outlined;
      default:
        return Icons.terrain_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return isGrid ? _buildGridCard() : _buildListCard();
  }

  Widget _buildGridCard() {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1.5,
        color: AppTheme.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    iconForCategory(produk.kategori),
                    size: 48,
                    color: AppTheme.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                produk.namaProduk ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${FormatHelper.formatRupiah(produk.hargaProduk ?? 0)}/hari',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(height: 6),
              _statusBadge(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListCard() {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1.5,
        margin: const EdgeInsets.only(bottom: 12),
        color: AppTheme.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  iconForCategory(produk.kategori),
                  size: 38,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            produk.namaProduk ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ),
                        if (trailingAction != null) trailingAction!,
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      produk.spesifikasiSingkat ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textGrey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${FormatHelper.formatRupiah(produk.hargaProduk ?? 0)}/hari',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                        _statusBadge(),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge() {
    final bool tersedia = (produk.status ?? 'Tersedia') == 'Tersedia';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: tersedia
            ? AppTheme.accentGreen.withOpacity(0.15)
            : AppTheme.errorRed.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        produk.status ?? 'Tersedia',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: tersedia ? AppTheme.secondaryGreen : AppTheme.errorRed,
        ),
      ),
    );
  }
}
