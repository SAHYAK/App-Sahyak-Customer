// Domain models for Sahyak Customer App (Chayan-Karo exact structural clone).
// Pure Dart: zero Flutter or storage dependencies.

class SubCategorySpec {
  final String id;
  final String title;
  final String imageAsset;

  const SubCategorySpec({
    required this.id,
    required this.title,
    required this.imageAsset,
  });
}

class RateCardLine {
  final String itemName;
  final String rateLabel;

  const RateCardLine({
    required this.itemName,
    required this.rateLabel,
  });
}

class ServiceItemSpec {
  final String id;
  final String categoryId;
  final String subCategoryId;
  final String title;
  final int price;
  final int? originalPrice;
  final double rating;
  final String durationLabel;
  final String imageAsset;
  final String description;
  final List<String> bullets;
  final bool isNew;
  final bool isAddon;

  const ServiceItemSpec({
    required this.id,
    required this.categoryId,
    required this.subCategoryId,
    required this.title,
    required this.price,
    this.originalPrice,
    this.rating = 4.8,
    this.durationLabel = '45min',
    required this.imageAsset,
    required this.description,
    this.bullets = const [],
    this.isNew = false,
    this.isAddon = false,
  });
}

class ServiceCategorySpec {
  final String id;
  final String title;
  final String tagline;
  final String iconKey;
  final String bannerAsset;
  final String bannerTitle;
  final String bannerSubtitle;
  final double rating;
  final int categoryCount;
  final bool hasRateCard;
  final List<SubCategorySpec> subCategories;
  final List<RateCardLine> rateCardLines;

  const ServiceCategorySpec({
    required this.id,
    required this.title,
    this.tagline = '',
    required this.iconKey,
    required this.bannerAsset,
    required this.bannerTitle,
    required this.bannerSubtitle,
    required this.rating,
    required this.categoryCount,
    required this.hasRateCard,
    required this.subCategories,
    this.rateCardLines = const [],
  });
}

class CartLineItem {
  final ServiceItemSpec service;
  final int quantity;

  const CartLineItem({
    required this.service,
    required this.quantity,
  });

  int get lineTotal => service.price * quantity;

  CartLineItem copyWith({int? quantity}) {
    return CartLineItem(
      service: service,
      quantity: quantity ?? this.quantity,
    );
  }
}

class ActiveBookingSpec {
  final String bookingId;
  final String serviceSummary;
  final String scheduledDate;
  final String preferredTime;
  final String address;
  final String proName;
  final String proMeta;
  final String paymentMethod;
  final int totalAmount;
  final int itemCount;
  final String startOtp;
  final String status;
  final String problemPhotoAsset;
  final String problemNote;
  final List<String> assignedTrades;
  final bool isPaid;

  const ActiveBookingSpec({
    required this.bookingId,
    required this.serviceSummary,
    required this.scheduledDate,
    required this.preferredTime,
    required this.address,
    required this.proName,
    required this.proMeta,
    required this.paymentMethod,
    required this.totalAmount,
    required this.itemCount,
    required this.startOtp,
    required this.status,
    this.problemPhotoAsset = '',
    this.problemNote = '',
    this.assignedTrades = const [],
    this.isPaid = false,
  });

  ActiveBookingSpec copyWith({
    String? bookingId,
    String? scheduledDate,
    String? preferredTime,
    String? startOtp,
    String? status,
    String? paymentMethod,
    bool? isPaid,
  }) {
    return ActiveBookingSpec(
      bookingId: bookingId ?? this.bookingId,
      serviceSummary: serviceSummary,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      preferredTime: preferredTime ?? this.preferredTime,
      address: address,
      proName: proName,
      proMeta: proMeta,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      totalAmount: totalAmount,
      itemCount: itemCount,
      startOtp: startOtp ?? this.startOtp,
      status: status ?? this.status,
      problemPhotoAsset: problemPhotoAsset,
      problemNote: problemNote,
      assignedTrades: assignedTrades,
      isPaid: isPaid ?? this.isPaid,
    );
  }
}
