import 'book.dart';

enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
}

enum PaymentMethod {
  creditCard,
  debitCard,
  paypal,
  bankTransfer,
  cashOnDelivery,
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final double totalAmount;
  final double shippingCost;
  final double taxAmount;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final DateTime orderDate;
  final DateTime? deliveryDate;
  final String? trackingNumber;
  final String? notes;
  final ShippingAddress shippingAddress;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalAmount,
    required this.shippingCost,
    required this.taxAmount,
    required this.status,
    required this.paymentMethod,
    required this.orderDate,
    this.deliveryDate,
    this.trackingNumber,
    this.notes,
    required this.shippingAddress,
  });

  double get finalAmount => totalAmount + shippingCost + taxAmount;

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List)
          .map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      shippingCost: (json['shippingCost'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString() == 'OrderStatus.${json['status']}',
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.toString() == 'PaymentMethod.${json['paymentMethod']}',
      ),
      orderDate: DateTime.parse(json['orderDate'] as String),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'] as String)
          : null,
      trackingNumber: json['trackingNumber'] as String?,
      notes: json['notes'] as String?,
      shippingAddress: ShippingAddress.fromJson(
        json['shippingAddress'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'shippingCost': shippingCost,
      'taxAmount': taxAmount,
      'status': status.toString().split('.').last,
      'paymentMethod': paymentMethod.toString().split('.').last,
      'orderDate': orderDate.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'trackingNumber': trackingNumber,
      'notes': notes,
      'shippingAddress': shippingAddress.toJson(),
    };
  }
}

class OrderItem {
  final String bookId;
  final String bookTitle;
  final String bookAuthor;
  final String bookCoverUrl;
  final double unitPrice;
  final int quantity;

  OrderItem({
    required this.bookId,
    required this.bookTitle,
    required this.bookAuthor,
    required this.bookCoverUrl,
    required this.unitPrice,
    required this.quantity,
  });

  double get totalPrice => unitPrice * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      bookId: json['bookId'] as String,
      bookTitle: json['bookTitle'] as String,
      bookAuthor: json['bookAuthor'] as String,
      bookCoverUrl: json['bookCoverUrl'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bookId': bookId,
      'bookTitle': bookTitle,
      'bookAuthor': bookAuthor,
      'bookCoverUrl': bookCoverUrl,
      'unitPrice': unitPrice,
      'quantity': quantity,
    };
  }
}

class ShippingAddress {
  final String fullName;
  final String address;
  final String city;
  final String postalCode;
  final String country;
  final String? phoneNumber;

  ShippingAddress({
    required this.fullName,
    required this.address,
    required this.city,
    required this.postalCode,
    required this.country,
    this.phoneNumber,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      fullName: json['fullName'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
      postalCode: json['postalCode'] as String,
      country: json['country'] as String,
      phoneNumber: json['phoneNumber'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'address': address,
      'city': city,
      'postalCode': postalCode,
      'country': country,
      'phoneNumber': phoneNumber,
    };
  }
}
