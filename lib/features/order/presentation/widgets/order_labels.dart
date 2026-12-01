import '../../../../core/l10n/app_l10n.dart';
import '../../domain/entities/order_entities.dart';
import '../../domain/entities/order_item_action.dart';
import '../../domain/entities/order_payment.dart';
import '../controllers/takeaway_orders_controller.dart';

/// Localized labels for order domain enums. The domain keeps its Vietnamese
/// `.label` fields (pure Dart); UI code should call these instead.
String serviceTypeLabel(AppLocalizations l10n, ServiceType value) =>
    switch (value) {
      ServiceType.dineIn => l10n.orderLabelServiceDineIn,
      ServiceType.takeaway => l10n.orderLabelServiceTakeaway,
    };

String orderStatusLabel(AppLocalizations l10n, OrderStatus value) =>
    switch (value) {
      OrderStatus.open => l10n.orderLabelStatusOpen,
      OrderStatus.confirmed => l10n.orderLabelStatusConfirmed,
      OrderStatus.preparing => l10n.orderLabelStatusPreparing,
      OrderStatus.ready => l10n.orderLabelStatusReady,
      OrderStatus.served => l10n.orderLabelStatusServed,
      OrderStatus.completed => l10n.orderLabelStatusCompleted,
      OrderStatus.cancelled => l10n.orderLabelStatusCancelled,
    };

String orderItemStatusLabel(AppLocalizations l10n, OrderItemStatus value) =>
    switch (value) {
      OrderItemStatus.pending => l10n.orderLabelItemPending,
      OrderItemStatus.cooking => l10n.orderLabelItemCooking,
      OrderItemStatus.ready => l10n.orderLabelItemReady,
      OrderItemStatus.served => l10n.orderLabelItemServed,
      OrderItemStatus.cancelled => l10n.orderLabelItemCancelled,
    };

String orderPaymentStatusLabel(
  AppLocalizations l10n,
  OrderPaymentStatus value,
) => switch (value) {
  OrderPaymentStatus.unpaid => l10n.orderLabelPayUnpaid,
  OrderPaymentStatus.partiallyPaid => l10n.orderLabelPayPartiallyPaid,
  OrderPaymentStatus.paid => l10n.orderLabelPayPaid,
  OrderPaymentStatus.partiallyRefunded => l10n.orderLabelPayPartiallyRefunded,
  OrderPaymentStatus.refunded => l10n.orderLabelPayRefunded,
};

String orderPaymentMethodLabel(
  AppLocalizations l10n,
  OrderPaymentMethod value,
) => switch (value) {
  OrderPaymentMethod.cash => l10n.orderLabelMethodCash,
  OrderPaymentMethod.transfer => l10n.orderLabelMethodTransfer,
};

String orderItemActionLabel(AppLocalizations l10n, OrderItemAction value) =>
    switch (value) {
      OrderItemAction.startCooking => l10n.orderLabelActionStartCooking,
      OrderItemAction.markReady => l10n.orderLabelActionMarkReady,
      OrderItemAction.markServed => l10n.orderLabelActionMarkServed,
    };

String takeawayStageLabel(AppLocalizations l10n, TakeawayStage stage) =>
    switch (stage) {
      TakeawayStage.waiting => l10n.orderTakeawayStageWaiting,
      TakeawayStage.cooking => l10n.orderTakeawayStageCooking,
      TakeawayStage.handover => l10n.orderTakeawayStageHandover,
    };
