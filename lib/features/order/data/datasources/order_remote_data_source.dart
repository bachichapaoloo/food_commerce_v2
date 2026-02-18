import 'package:food_commerce_v2/features/order/data/models/order_detail_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/exceptions.dart';
import '../../../cart/domain/entities/cart_item.dart';
import '../models/order_model.dart'; // You need to create this model extending OrderEntity!

abstract class OrderRemoteDataSource {
  Future<OrderModel> placeOrder(String userId, List<CartItemEntity> items, double total);

  Future<List<OrderModel>> getOrders(String userId);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final SupabaseClient supabaseClient;

  OrderRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<OrderModel> placeOrder(String userId, List<CartItemEntity> items, double total) async {
    try {
      // 1. Insert Order and Get ID
      final orderData = await supabaseClient
          .from('orders')
          .insert({'user_id': userId, 'total_price': total, 'status': 'pending'})
          .select()
          .single(); // .single() returns the inserted row immediately

      final orderId = orderData['id'] as int;

      // 2. Prepare Order Items
      // We map the CartItems into a list of Maps for Supabase
      // final List<Map<String, dynamic>> orderItemsData = items.map((item) {
      //   return {
      //     'order_id': orderId,
      //     'product_id': item.product.id,
      //     'quantity': item.quantity,
      //     'price': item.product.price,
      //   };
      // }).toList();

      final List<Map<String, dynamic>> orderDetailsData = items.map((item) {
        // Calculate unit price including options
        double optionsPrice = 0;
        List<String> modifiers = [];

        for (var option in item.selectedOptions) {
          if (option.shouldUsePriceDelta) {
            optionsPrice += option.priceDelta;
          }
          final priceStr = option.shouldUsePriceDelta && option.priceDelta > 0 ? " (+${option.priceDelta})" : "";
          modifiers.add("${option.alias ?? option.barcode}$priceStr");
        }

        final unitPrice = item.product.price + optionsPrice;

        return {
          'order_id': orderId,
          'name': item.product.name,
          'price_at_purchase': unitPrice,

          'product_id': item.product.id,
          'qty': item.quantity,
          'modifiers': modifiers, // Supabase handles List<String> -> text[]

          'status': 'pending',
        };
      }).toList();

      // 3. Insert All Items (Batch Insert)
      // await supabaseClient.from('order_items').insert(orderItemsData);
      await supabaseClient.from('order_details').insert(orderDetailsData);

      // 4. Return the Order Model
      return OrderModel.fromJson(orderData);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<OrderModel>> getOrders(String userId) async {
    try {
      final response = await supabaseClient
          .from('orders')
          .select('*, order_details(*)')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List).map((json) => OrderModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
