import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mall_connect/constants/theme.dart';
import 'package:mall_connect/models/deal_model.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class DealCard extends StatelessWidget {
  final DealModel deal;
  final VoidCallback onTap;
  final bool isHorizontal;
  final bool showStoreName;
  final bool showExpiryDate;

  const DealCard({
    super.key,
    required this.deal,
    required this.onTap,
    this.isHorizontal = false,
    this.showStoreName = true,
    this.showExpiryDate = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: isHorizontal ? _buildHorizontalCard() : _buildVerticalCard(),
      ),
    );
  }

  Widget _buildVerticalCard() {
    return SizedBox(
      height: 240,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDealImage(),
          Expanded(
            child: _buildDealInfo(),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalCard() {
    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: _buildDealImage(),
          ),
          Expanded(child: _buildDealInfo()),
        ],
      ),
    );
  }

  Widget _buildDealImage() {
    final imageHeight = isHorizontal ? 120 : (showStoreName ? 150 : 120);
    return Stack(
      children: [
        if (deal.imageUrl != null)
          CachedNetworkImage(
            imageUrl: deal.imageUrl!,
            height: imageHeight.toDouble(),
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppColors.divider,
              child: const Icon(
                Icons.local_offer_outlined,
                size: 50,
                color: AppColors.textSecondary,
              ),
            ),
          )
        else
          Container(
            height: imageHeight.toDouble(),
            width: double.infinity,
            color: AppColors.divider,
            child: const Icon(
              Icons.local_offer_outlined,
              size: 50,
              color: AppColors.textSecondary,
            ),
          ),
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primary.withOpacity(0.9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              '-${deal.discountPercentage.toStringAsFixed(0)}%',
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 12,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
        if (deal.isHotDeal)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.error, AppColors.error.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.error.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Text(
                'HOT',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDealInfo() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            deal.title,
            style: GoogleFonts.inter(
              fontSize: showStoreName ? 15 : 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.2,
            ),
            maxLines: showStoreName ? 2 : 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (showStoreName && deal.storeName != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                if (deal.storeLogoUrl != null)
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: AppColors.divider, width: 1),
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: deal.storeLogoUrl!,
                        width: 18,
                        height: 18,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const SizedBox.shrink(),
                        errorWidget: (context, url, error) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                if (deal.storeLogoUrl != null) const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    deal.storeName!,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
          SizedBox(height: showStoreName ? 6 : 4),
          Expanded(
            child: Text(
              deal.description,
              style: GoogleFonts.inter(
                fontSize: showStoreName ? 12 : 12,
                color: AppColors.textSecondary,
                height: 1.3,
              ),
              maxLines: showStoreName ? 2 : 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 6),
          if (showExpiryDate) 
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.divider, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.schedule_outlined,
                    size: 10,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    'Expires ${DateFormat('MMM dd').format(deal.endDate)}',
                    style: GoogleFonts.inter(
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          if (deal.status == DealStatus.upcoming) ...[
            if (showExpiryDate) const SizedBox(height: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: AppColors.secondary, width: 1),
              ),
              child: Text(
                'Coming Soon',
                style: GoogleFonts.inter(
                  fontSize: 9,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          if (deal.status == DealStatus.expired) ...[
            if (showExpiryDate) const SizedBox(height: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: AppColors.error, width: 1),
              ),
              child: Text(
                'Expired',
                style: GoogleFonts.inter(
                  fontSize: 9,
                  color: AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}