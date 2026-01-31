import 'package:freezed_annotation/freezed_annotation.dart';
part 'models.freezed.dart';
part 'models.g.dart';

enum UserRole { STORE, DELIVERY }

enum OrderStatus {
  BIDDING,
  AWAITING_ESCROW,
  READY_FOR_PICKUP,
  IN_TRANSIT,
  DELIVERED,
  CANCELLED
}

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String name,
    required UserRole role,
    @Default(0) double balance,
    @Default(0) double escrow,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Bid with _$Bid {
  const factory Bid({
    required String id,
    required String deliveryGuyId,
    required String deliveryGuyName,
    required double amount,
    required DateTime timestamp,
  }) = _Bid;

  factory Bid.fromJson(Map<String, dynamic> json) => _$BidFromJson(json);
}

@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    required String storeId,
    required String storeName,
    required String productName,
    required double productPrice,
    required double deliveryFeeOffer,
    required String deliveryAddress,
    String? clientName,
    String? clientPhone,
    required OrderStatus status,
    @Default(<Bid>[]) List<Bid> bids,
    String? selectedBidId,
    String? deliveryGuyId,
    @Default(false) bool storeEscrowPaid,
    @Default(false) bool deliveryEscrowPaid,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
