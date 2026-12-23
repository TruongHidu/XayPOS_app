import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../app/providers.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/result/result.dart';
import '../../../tables/domain/use_cases/restaurant_table_use_cases.dart';
import '../../../tables/presentation/controllers/table_events.dart';
import '../../data/data_sources/payment_group_remote_data_source.dart';
import '../../data/repositories/payment_group_repository_impl.dart';
import '../../domain/entities/payment_group.dart';
import '../../domain/repositories/payment_group_repository.dart';
import '../../domain/use_cases/order_use_cases.dart';
import '../../domain/use_cases/payment_group_use_cases.dart';
import '../controllers/payment_group_checkout_controller.dart';

final paymentGroupRepositoryProvider = Provider<PaymentGroupRepository>(
  (ref) => PaymentGroupRepositoryImpl(
    PaymentGroupRemoteDataSource(ref.watch(apiClientsProvider).authenticated),
  ),
);

final paymentGroupCheckoutProvider =
    ChangeNotifierProvider.autoDispose<PaymentGroupCheckoutController>((ref) {
      ref.watch(orderScopeProvider);
      final auth = ref.read(authControllerProvider);
      final repo = ref.watch(paymentGroupRepositoryProvider);
      final controller = PaymentGroupCheckoutController(
        session: () => auth.state.session,
        events: ref.read(orderEventsProvider),
        onAccessDenied: ref.read(orderRecoveryProvider).handle,
        getOrders: GetOrders(ref.watch(orderRepositoryProvider)),
        listTables: ListRestaurantTable(
          ref.watch(restaurantTableRepositoryProvider),
        ),
        previewGroup: PreviewPaymentGroup(repo),
        getTransferQr: GetPaymentGroupTransferQr(repo),
        createGroup: CreatePaymentGroup(repo),
        completeGroupOrders: CompletePaymentGroupOrders(repo),
        keys: ref.watch(orderKeyGeneratorProvider),
        onTablesChanged: (sessions) {
          ref
              .read(tableEventsProvider)
              .emit(
                TableChange(
                  TableChangeKind.refresh,
                  '',
                  relatedTableIds: sessions,
                ),
              );
        },
        onCashbookChanged: () {
          ref.read(cashbookChangesProvider.notifier).notifyChanged();
        },
      );
      void Function()? release;
      void retainIntent() {
        if (controller.lockExit) {
          release ??= ref.keepAlive().close;
        } else {
          release?.call();
          release = null;
        }
      }

      controller.addListener(retainIntent);
      ref.onDispose(() => controller.removeListener(retainIntent));
      return controller;
    });

final paymentGroupDetailProvider = FutureProvider.autoDispose
    .family<PaymentGroupDetail, String>((ref, groupId) async {
      ref.watch(orderScopeProvider);
      final session = ref.read(authControllerProvider).state.session;
      if (!AccessPolicy.canViewPaymentGroups(session)) {
        throw StateError('Missing PAYMENT_VIEW permission');
      }
      final result = await GetPaymentGroupDetail(
        ref.watch(paymentGroupRepositoryProvider),
      )(groupId);
      return switch (result) {
        Success(:final value) => value,
        Error(:final failure) => throw failure,
      };
    }, retry: (_, _) => null);

final paymentGroupListProvider = FutureProvider.autoDispose
    .family<PaymentGroupPage, int>((ref, page) async {
      ref.watch(orderScopeProvider);
      final session = ref.read(authControllerProvider).state.session;
      if (!AccessPolicy.canViewPaymentGroups(session)) {
        throw StateError('Missing PAYMENT_VIEW permission');
      }
      final result = await ListPaymentGroups(
        ref.watch(paymentGroupRepositoryProvider),
      )(page: page, size: 20);
      return switch (result) {
        Success(:final value) => value,
        Error(:final failure) => throw failure,
      };
    }, retry: (_, _) => null);

/// Looks up the `paymentGroupId` of a paid order (if paid via a payment group).
/// Fails silently with `null` so order detail never breaks on lookup failure.
final orderPaymentGroupIdProvider = FutureProvider.autoDispose
    .family<String?, String>((ref, orderId) async {
      ref.watch(orderScopeProvider);
      final session = ref.read(authControllerProvider).state.session;
      if (!AccessPolicy.canViewPaymentGroups(session)) return null;
      final result = await ref
          .watch(paymentGroupRepositoryProvider)
          .orderPayments(orderId);
      if (result case Success(value: final payments)) {
        for (final p in payments) {
          if (p.paymentGroupId != null && p.paymentGroupId!.trim().isNotEmpty) {
            return p.paymentGroupId;
          }
        }
      }
      return null;
    }, retry: (_, _) => null);
