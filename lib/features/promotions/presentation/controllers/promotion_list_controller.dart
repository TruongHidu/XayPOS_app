import 'package:flutter/foundation.dart';

import '../../../../core/auth/access_policy.dart';
import '../../../../core/auth/app_session.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/paging/endless_pages.dart';
import '../../../../core/result/result.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_enums.dart';
import '../../domain/entities/promotion_inputs.dart';
import '../../domain/use_cases/promotion_use_cases.dart';

class PromotionListController extends ChangeNotifier {
  PromotionListController({
    required AppSession? Function() session,
    required GetPromotions getPromotions,
    required GetPromotionDetail getPromotionDetail,
    required CreatePromotion createPromotion,
    required UpdatePromotion updatePromotion,
    required ChangePromotionStatus changePromotionStatus,
    this.onAccessDenied,
  }) : _session = session,
       _getPromotions = getPromotions,
       _getPromotionDetail = getPromotionDetail,
       _createPromotion = createPromotion,
       _updatePromotion = updatePromotion,
       _changePromotionStatus = changePromotionStatus,
       _scope = AccessPolicy.promotionScope(session());

  final AppSession? Function() _session;
  final GetPromotions _getPromotions;
  final GetPromotionDetail _getPromotionDetail;
  final CreatePromotion _createPromotion;
  final UpdatePromotion _updatePromotion;
  final ChangePromotionStatus _changePromotionStatus;
  final Future<void> Function(Failure)? onAccessDenied;
  final Object? _scope;

  final EndlessPages<PromotionSummary> _pages = EndlessPages((p) => p.id);

  PromotionQuery _query = const PromotionQuery();
  List<PromotionSummary> _items = const [];
  int _totalElements = 0;
  int _totalPages = 0;
  bool _loading = false;
  bool _initialized = false;
  bool _submitting = false;
  Failure? _failure;
  Failure? _lastMutationFailure;
  int _generation = 0;
  bool _disposed = false;

  PromotionQuery get query => _query;
  List<PromotionSummary> get items => _items;
  int get totalElements => _totalElements;
  int get totalPages => _totalPages;
  bool get loading => _loading;
  bool get initialized => _initialized;
  bool get submitting => _submitting;
  bool get loadingMore => _pages.loadingMore;
  Failure? get failure => _failure;
  Failure? get loadMoreFailure => _pages.failure;
  Failure? get lastMutationFailure => _lastMutationFailure;
  bool get hasMore => _query.page + 1 < _totalPages;
  bool get hasFilters => _query.q.trim().isNotEmpty || _query.activeFilterCount > 0;

  bool get _current =>
      !_disposed && _scope == AccessPolicy.promotionScope(_session());

  bool can(String permission) =>
      _current && AccessPolicy.canPromotions(_session(), permission);

  static Failure get _deniedFailure => Failure(
    type: FailureType.forbidden,
    code: 'PROMOTION_ACCESS_CHANGED',
    message: currentL10n.promotionErrAccessChanged,
  );

  void _notify() {
    if (_current) notifyListeners();
  }

  Future<void> _reportIfAccessError(Failure failure) async {
    if (_current &&
        const {
          FailureType.forbidden,
          FailureType.unauthorized,
          FailureType.featureNotEntitled,
          FailureType.subscriptionNotActive,
          FailureType.restaurantInactive,
        }.contains(failure.type)) {
      await onAccessDenied?.call(failure);
    }
  }

  Future<void> loadInitial() => _loadPage(resetPage: true);

  Future<void> refresh() => _loadPage(resetPage: false);

  Future<void> _loadPage({required bool resetPage}) async {
    if (!can('PROMOTION_VIEW')) return;
    final gen = ++_generation;
    if (resetPage) {
      _query = _query.copyWith(page: 0);
    }
    _loading = true;
    _failure = null;
    _notify();

    final read = await _pages.read<PromotionPage>(
      page: _query.page,
      fetch: (page) => _getPromotions(_query.copyWith(page: page)),
      content: (p) => p.content,
      totalPages: (p) => p.totalPages,
      active: () => _current && gen == _generation && can('PROMOTION_VIEW'),
    );
    if (!_current || gen != _generation) return;

    switch (read) {
      case Success(value: final value):
        _items = value.rows;
        _query = _query.copyWith(page: value.lastPage);
        _totalElements = value.last.totalElements;
        _totalPages = value.last.totalPages;
        _failure = null;
      case Error(failure: final f):
        await _reportIfAccessError(f);
        if (!_current || gen != _generation) return;
        _failure = f;
    }
    _initialized = true;
    _loading = false;
    _notify();
  }

  Future<void> loadMore() async {
    if (!can('PROMOTION_VIEW') || _loading || _pages.loadingMore || !hasMore) {
      return;
    }
    final gen = _generation;
    final nextPage = _query.page + 1;
    _pages.begin();
    _notify();

    final result = await _getPromotions(_query.copyWith(page: nextPage));
    if (!_current || gen != _generation) return;

    switch (result) {
      case Success(value: final page):
        _items = _pages.append(_items, page.content);
        _query = _query.copyWith(page: page.page);
        _totalElements = page.totalElements;
        _totalPages = page.totalPages;
      case Error(failure: final f):
        await _reportIfAccessError(f);
        if (!_current || gen != _generation) return;
        _pages.fail(f);
    }
    _notify();
  }

  void setSearchQuery(String value) {
    if (_query.q == value) return;
    _query = _query.copyWith(q: value, page: 0);
    loadInitial();
  }

  void setStatusFilter(PromotionStatus? status) {
    if (_query.status == status) return;
    _query = _query.copyWith(status: status, page: 0);
    loadInitial();
  }

  void setDiscountTypeFilter(DiscountType? discountType) {
    if (_query.discountType == discountType) return;
    _query = _query.copyWith(discountType: discountType, page: 0);
    loadInitial();
  }

  void setActiveOnDateFilter(ReportDate? date) {
    if (_query.activeOnDate == date) return;
    _query = _query.copyWith(activeOnDate: date, page: 0);
    loadInitial();
  }

  void setSort(PromotionSortBy sortBy, PromotionSortDirection direction) {
    if (_query.sortBy == sortBy && _query.direction == direction) return;
    _query = _query.copyWith(sortBy: sortBy, direction: direction, page: 0);
    loadInitial();
  }

  void clearFilters() {
    _query = PromotionQuery(q: _query.q);
    loadInitial();
  }

  void clearAllFiltersAndSearch() {
    _query = const PromotionQuery();
    loadInitial();
  }

  Future<Result<PromotionDetail>> loadDetail(String promotionId) async {
    if (!can('PROMOTION_VIEW')) return Error(_deniedFailure);
    final result = await _getPromotionDetail(promotionId);
    if (result case Error(failure: final f)) {
      await _reportIfAccessError(f);
      _lastMutationFailure = f;
      _notify();
    }
    return result;
  }

  Future<Result<PromotionDetail>> create(CreatePromotionInput input) =>
      _runMutation(() => _createPromotion(input));

  Future<Result<PromotionDetail>> update(
    String promotionId,
    UpdatePromotionInput input,
  ) => _runMutation(() => _updatePromotion(promotionId, input));

  Future<Result<PromotionDetail>> changeStatus(
    String promotionId,
    ChangePromotionStatusInput input,
  ) => _runMutation(() => _changePromotionStatus(promotionId, input));

  Future<Result<PromotionDetail>> _runMutation(
    Future<Result<PromotionDetail>> Function() call,
  ) async {
    if (!can('PROMOTION_MANAGE')) return Error(_deniedFailure);
    _submitting = true;
    _lastMutationFailure = null;
    _notify();
    try {
      final result = await call();
      if (!_current) return Error(_deniedFailure);
      switch (result) {
        case Success():
          _lastMutationFailure = null;
          await refresh();
        case Error(failure: final f):
          await _reportIfAccessError(f);
          _lastMutationFailure = f;
      }
      return result;
    } finally {
      _submitting = false;
      _notify();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
