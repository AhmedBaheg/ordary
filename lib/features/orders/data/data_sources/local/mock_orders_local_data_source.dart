import '../../../domain/entities/order_entity.dart';
import '../../models/order_model.dart';

/// Mock local data source supplying current, completed, and cancelled orders.
abstract interface class MockOrdersLocalDataSource {
  Future<List<OrderModel>> getOrders();
}

class MockOrdersLocalDataSourceImpl implements MockOrdersLocalDataSource {
  const MockOrdersLocalDataSourceImpl();

  @override
  Future<List<OrderModel>> getOrders() async {
    return const [
      OrderModel(
        id: 'order_current_1',
        orderNumber: '12584',
        titleAr: 'حذاء أديداس',
        titleEn: 'Adidas Shoes',
        price: 500,
        status: OrderStatus.current,
        statusNoteAr: 'الطلب قيد التجهيز',
        statusNoteEn: 'Order is being prepared',
        dateTimeAr: '20 سبتمبر 2026 • 8:30 م',
        dateTimeEn: '20 Sep 2026 • 8:30 PM',
      ),
      OrderModel(
        id: 'order_completed_1',
        orderNumber: '12584',
        titleAr: 'حذاء أديداس',
        titleEn: 'Adidas Shoes',
        price: 500,
        status: OrderStatus.completed,
        statusNoteAr: 'تم تسليم الطلب بنجاح',
        statusNoteEn: 'Order delivered successfully',
        dateTimeAr: '20 سبتمبر 2026 • 8:30 م',
        dateTimeEn: '20 Sep 2026 • 8:30 PM',
      ),
      OrderModel(
        id: 'order_cancelled_1',
        orderNumber: '12584',
        titleAr: 'حذاء أديداس',
        titleEn: 'Adidas Shoes',
        price: 500,
        status: OrderStatus.cancelled,
        statusNoteAr: 'تم إلغاء الطلب',
        statusNoteEn: 'Order was cancelled',
        dateTimeAr: '20 سبتمبر 2026 • 8:30 م',
        dateTimeEn: '20 Sep 2026 • 8:30 PM',
      ),
    ];
  }
}
