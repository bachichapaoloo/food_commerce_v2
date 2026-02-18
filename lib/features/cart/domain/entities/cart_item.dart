import 'package:equatable/equatable.dart';
import '../../../../features/admin/domain/entities/option_value.dart';
import 'package:food_commerce_v2/features/menu/domain/enitities/product_entity.dart';

class CartItemEntity extends Equatable {
  final ProductEntity product;
  final int quantity;
  final List<OptionValue> selectedOptions;

  const CartItemEntity({required this.product, this.quantity = 1, this.selectedOptions = const []});

  // Helper to calculate total for this specific line item
  double get totalPrice {
    double optionsPrice = 0;
    for (var option in selectedOptions) {
      if (option.shouldUsePriceDelta) {
        optionsPrice += option.priceDelta;
      }
    }
    return (product.price + optionsPrice) * quantity;
  }

  // Helper to change quantity (since class is immutable)
  CartItemEntity copyWith({int? quantity, List<OptionValue>? selectedOptions}) {
    return CartItemEntity(
      product: product,
      quantity: quantity ?? this.quantity,
      selectedOptions: selectedOptions ?? this.selectedOptions,
    );
  }

  @override
  List<Object> get props => [product, quantity, selectedOptions];
}
