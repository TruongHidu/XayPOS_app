import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/providers.dart' show currentSessionProvider;
import '../../../../app/theme/app_status_colors.dart';
import '../../../../app/theme/app_tokens.dart';
import '../../../../core/auth/access_policy.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/ui/widgets/status_badge.dart';
import '../../../reports/domain/entities/report_money.dart';
import '../../domain/entities/cashbook_enums.dart';
import '../../domain/entities/cashbook_inputs.dart';
import '../../domain/entities/cashbook_records.dart';
import '../../domain/policies/expense_validation.dart';
import '../providers/cashbook_providers.dart';
import 'cashbook_common.dart';
import 'cashbook_dialog_frame.dart';
import 'cashbook_format.dart';
import 'stock_receipt_picker_dialog.dart';
import 'stock_receipts_table.dart';

/// Optional initial values when opening [ExpenseFormDialog] from another flow,
/// such as recording a payment right after confirming a stock receipt.
class ExpenseFormPrefill {
  const ExpenseFormPrefill({this.categoryCode, this.receipt, this.amount});

  final String? categoryCode;
  final CashbookStockReceipt? receipt;
  final ReportMoney? amount;
}

/// Records money that was already paid. After a successful save the cashbook
/// rereads every tab and the caller gets the stored voucher.
Future<void> showExpenseFormDialog(
  BuildContext context, {
  ExpenseFormPrefill? prefill,
}) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.maybeOf(context);
  final result = await showDialog<ExpenseCreateResult>(
    context: context,
    barrierDismissible: false,
    builder: (_) => ExpenseFormDialog(prefill: prefill),
  );
  if (result == null) return;
  final code = result.expense.expenseCode;
  messenger?.showSnackBar(
    SnackBar(
      content: Text(
        result.replayed
            ? l10n.cashbookCreateReplayed(code)
            : l10n.cashbookCreateSuccess(code),
      ),
    ),
  );
}

class ExpenseFormDialog extends ConsumerStatefulWidget {
  const ExpenseFormDialog({super.key, this.prefill});

  final ExpenseFormPrefill? prefill;

  @override
  ConsumerState<ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends ConsumerState<ExpenseFormDialog> {
  final _amount = TextEditingController();
  final _reference = TextEditingController();
  final _payee = TextEditingController();
  final _note = TextEditingController();
  Object? _scope;
  String? _categoryCode;
  CashbookPaymentMethod _method = CashbookPaymentMethod.cash;
  late DateTime _paidAt;
  CashbookStockReceipt? _receipt;
  Map<String, String> _errors = const {};
  String? _notice;
  bool _submitted = false;

  String? get _zone => ref.read(cashbookRangeProvider).meta?.timezone;

  @override
  void initState() {
    super.initState();
    _scope = AccessPolicy.cashbookScope(ref.read(currentSessionProvider));
    final wall = cashbookWallTime(DateTime.now(), _zone);
    _paidAt = DateTime(wall.year, wall.month, wall.day, wall.hour, wall.minute);
    final prefill = widget.prefill;
    if (prefill != null) {
      _categoryCode =
          prefill.categoryCode ??
          (prefill.receipt != null
              ? CashbookCategoryCodes.ingredientPurchase
              : null);
      _receipt = prefill.receipt;
      final initialAmount =
          prefill.amount ??
          prefill.receipt?.remainingExpenseLimit ??
          prefill.receipt?.totalCost;
      if (initialAmount != null && initialAmount.isPositive) {
        _amount.text = cashbookAmountInput(initialAmount);
      }
    }
    for (final field in [_amount, _reference, _payee, _note]) {
      field.addListener(_edited);
    }
  }

  @override
  void dispose() {
    for (final field in [_amount, _reference, _payee, _note]) {
      field.dispose();
    }
    super.dispose();
  }

  void _edited() {
    if (_submitted) setState(() => _errors = _validate());
  }

  DateTime get _instant => cashbookInstantFromWallTime(_paidAt, _zone);

  Map<String, String> _validate() => validateExpenseDraft(
    categoryCode: _categoryCode,
    amountText: _amount.text,
    expenseAt: _instant,
    now: DateTime.now().add(const Duration(minutes: 1)),
    stockDocumentId: _receipt?.stockDocumentId,
    linkedReceipt: _receipt,
    referenceNo: _reference.text,
    payeeName: _payee.text,
    note: _note.text,
  );

  String? get _currency {
    final receipt = _receipt;
    if (receipt != null && !receipt.currencyUnknown) {
      return receipt.currencyCode;
    }
    final range = ref.read(cashbookRangeProvider);
    return range.applied.currencyCode ?? range.meta?.currencyCode;
  }

  Future<void> _submit() async {
    _submitted = true;
    final errors = _validate();
    setState(() {
      _errors = errors;
      _notice = null;
    });
    if (errors.isNotEmpty) return;
    final receipt = _receipt;
    final range = ref.read(cashbookRangeProvider).applied;
    final input = CreateExpenseInput(
      categoryCode: _categoryCode!,
      amount: parseExpenseAmount(_amount.text).value!,
      paymentMethod: _method,
      expenseAt: _instant,
      // A known receipt currency must match; otherwise the server falls back
      // to the restaurant currency unless the cashbook is pinned to another.
      currencyCode: receipt != null && !receipt.currencyUnknown
          ? receipt.currencyCode
          : range.currencyCode,
      stockDocumentId: receipt?.stockDocumentId,
      referenceNo: _reference.text,
      payeeName: _payee.text,
      note: _note.text,
    );
    final submitter = ref.read(expenseSubmitProvider);
    final result = await submitter.submit(input);
    if (!mounted) return;
    if (result == null) {
      final failure = submitter.failure;
      setState(() => _errors = {..._errors, ...?failure?.fieldErrors});
      return;
    }
    ref.read(cashbookChangesProvider.notifier).notifyChanged();
    if (result.replayed && result.expense.isVoided) {
      setState(
        () => _notice = context.l10n.cashbookCreateReplayedVoided(
          result.expense.expenseCode,
        ),
      );
      return;
    }
    Navigator.of(context).pop(result);
  }

  Future<void> _pickDate() async {
    final today = cashbookToday(_zone).toDateTime();
    final picked = await showDatePicker(
      context: context,
      initialDate: _paidAt.isAfter(today) ? today : _paidAt,
      firstDate: DateTime(2020),
      lastDate: today,
      helpText: context.l10n.cashbookPickDateHelp,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _paidAt = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _paidAt.hour,
        _paidAt.minute,
      );
      if (_submitted) _errors = _validate();
    });
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_paidAt),
      helpText: context.l10n.cashbookPickTimeHelp,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _paidAt = DateTime(
        _paidAt.year,
        _paidAt.month,
        _paidAt.day,
        picked.hour,
        picked.minute,
      );
      if (_submitted) _errors = _validate();
    });
  }

  Future<void> _pickReceipt() async {
    final picked = await showStockReceiptPicker(context);
    if (picked == null || !mounted) return;
    setState(() {
      _receipt = picked;
      if (_amount.text.trim().isEmpty &&
          !picked.isZeroTotal &&
          !picked.isFullyExpensed) {
        final suggested = picked.remainingExpenseLimit ?? picked.totalCost;
        if (suggested.isPositive) {
          _amount.text = cashbookAmountInput(suggested);
        }
      }
      if (_submitted) _errors = _validate();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final session = ref.watch(currentSessionProvider);
    if (AccessPolicy.cashbookScope(session) != _scope ||
        !AccessPolicy.canCashbook(session, 'CASHBOOK_CREATE')) {
      final route = ModalRoute.of(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && route != null && route.isActive) {
          Navigator.of(context).removeRoute(route);
        }
      });
      return const SizedBox.shrink();
    }
    final submitter = ref.watch(expenseSubmitProvider);
    final categories = ref.watch(cashbookCategoriesProvider);
    final canLink = AccessPolicy.canLinkCashbookStockReceipt(session);
    final busy = submitter.submitting;
    final expenseCategories = [
      for (final c in categories.value ?? const <CashbookCategory>[])
        if (c.type == CashbookEntryType.expense && c.active) c,
    ];
    final ingredient =
        _categoryCode == CashbookCategoryCodes.ingredientPurchase;
    final currency = _currency;
    final receipt = _receipt;

    return PopScope(
      canPop: !busy,
      child: CashbookDialogFrame(
        title: l10n.cashbookRecordExpenseTitle,
        subtitle: l10n.cashbookRecordExpenseSubtitle,
        icon: Icons.request_quote_outlined,
        actions: [
          TextButton(
            onPressed: busy ? null : () => Navigator.of(context).pop(),
            child: Text(l10n.commonCancel),
          ),
          FilledButton.icon(
            key: const ValueKey('expense-form-submit'),
            onPressed: busy ? null : _submit,
            icon: busy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.check),
            label: Text(l10n.cashbookRecordSubmitBtn),
          ),
        ],
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CashbookNotice(message: l10n.cashbookRecordNotice),
            if (_notice != null) ...[
              const SizedBox(height: 8),
              CashbookNotice(
                message: _notice!,
                tone: CashbookNoticeTone.warning,
              ),
            ],
            if (submitter.failure != null) ...[
              const SizedBox(height: 8),
              CashbookNotice(
                message: submitter.failure!.isNetwork
                    ? l10n.cashbookNetworkRetrySuffix(submitter.failure!.message)
                    : submitter.failure!.message,
                tone: CashbookNoticeTone.error,
              ),
            ],
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              key: const ValueKey('expense-form-category'),
              value: expenseCategories.any((c) => c.code == _categoryCode)
                  ? _categoryCode
                  : null,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.cashbookCategoryRequiredLabel,
                border: const OutlineInputBorder(),
                errorText: _errors['categoryCode'],
                helperText: categories.isLoading
                    ? l10n.cashbookCategoryLoading
                    : categories.hasError
                    ? l10n.cashbookCategoryLoadError
                    : null,
              ),
              items: [
                for (final c in expenseCategories)
                  DropdownMenuItem(value: c.code, child: Text(c.name)),
              ],
              onChanged: busy
                  ? null
                  : (value) => setState(() {
                      _categoryCode = value;
                      if (value != CashbookCategoryCodes.ingredientPurchase) {
                        _receipt = null;
                      }
                      if (_submitted) _errors = _validate();
                    }),
            ),
            if (categories.isLoading)
              const Padding(
                padding: EdgeInsets.only(top: AppSpacing.xs),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            const SizedBox(height: 16),
            TextField(
              key: const ValueKey('expense-form-amount'),
              controller: _amount,
              enabled: !busy,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                labelText: l10n.cashbookAmountRequiredLabel,
                hintText: l10n.cashbookAmountHint,
                border: const OutlineInputBorder(),
                suffixText: currency ?? l10n.cashbookRestaurantCurrencySuffix,
                errorText: _errors['amount'],
              ),
            ),
            const SizedBox(height: 16),
            Text(l10n.cashbookMethodLabel, style: theme.textTheme.labelLarge),
            const SizedBox(height: 6),
            SegmentedButton<CashbookPaymentMethod>(
              segments: [
                ButtonSegment(
                  value: CashbookPaymentMethod.cash,
                  icon: const Icon(Icons.payments_outlined),
                  label: Text(l10n.reportPaymentCash),
                ),
                ButtonSegment(
                  value: CashbookPaymentMethod.transfer,
                  icon: const Icon(Icons.account_balance_outlined),
                  label: Text(l10n.reportPaymentTransfer),
                ),
              ],
              selected: {_method},
              onSelectionChanged: busy
                  ? null
                  : (value) => setState(() => _method = value.first),
            ),
            const SizedBox(height: 16),
            _PaidAtField(
              value: _paidAt,
              zone: _zone,
              error: _errors['expenseAt'],
              onPickDate: busy ? null : _pickDate,
              onPickTime: busy ? null : _pickTime,
            ),
            if (ingredient && canLink) ...[
              const SizedBox(height: 16),
              _ReceiptField(
                receipt: receipt,
                error: _errors['stockDocumentId'],
                onPick: busy ? null : _pickReceipt,
                onClear: busy ? null : () => setState(() => _receipt = null),
                onUseValue:
                    busy ||
                        receipt == null ||
                        receipt.isZeroTotal ||
                        receipt.isFullyExpensed
                    ? null
                    : () {
                        final suggested =
                            receipt.remainingExpenseLimit ?? receipt.totalCost;
                        if (suggested.isPositive) {
                          _amount.text = cashbookAmountInput(suggested);
                        }
                      },
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _reference,
              enabled: !busy,
              maxLength: ExpenseLimits.referenceNo,
              decoration: InputDecoration(
                labelText: _method == CashbookPaymentMethod.transfer
                    ? l10n.cashbookBankTxLabel
                    : l10n.cashbookDetailRefNo,
                helperText: _method == CashbookPaymentMethod.transfer
                    ? l10n.cashbookBankTxHelper
                    : l10n.cashbookRefNoHelper,
                border: const OutlineInputBorder(),
                errorText: _errors['referenceNo'],
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _payee,
              enabled: !busy,
              maxLength: ExpenseLimits.payeeName,
              decoration: InputDecoration(
                labelText: l10n.cashbookDetailPayee,
                hintText: l10n.cashbookPayeeHint,
                border: const OutlineInputBorder(),
                errorText: _errors['payeeName'],
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _note,
              enabled: !busy,
              minLines: 2,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: l10n.qrReviewNoteLabel,
                border: const OutlineInputBorder(),
                errorText: _errors['note'],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaidAtField extends StatelessWidget {
  const _PaidAtField({
    required this.value,
    required this.zone,
    required this.error,
    required this.onPickDate,
    required this.onPickTime,
  });

  final DateTime value;
  final String? zone;
  final String? error;
  final VoidCallback? onPickDate, onPickTime;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String two(int n) => n.toString().padLeft(2, '0');
    return InputDecorator(
      decoration: InputDecoration(
        labelText: l10n.cashbookPaidAtRequiredLabel,
        border: const OutlineInputBorder(),
        errorText: error,
        helperText: l10n.cashbookPaidAtHelper(
          zone ?? l10n.cashbookDeviceTimezone,
        ),
        helperMaxLines: 2,
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton.icon(
            onPressed: onPickDate,
            icon: const Icon(Icons.event, size: 18),
            label: Text('${two(value.day)}/${two(value.month)}/${value.year}'),
          ),
          OutlinedButton.icon(
            onPressed: onPickTime,
            icon: const Icon(Icons.schedule, size: 18),
            label: Text('${two(value.hour)}:${two(value.minute)}'),
          ),
        ],
      ),
    );
  }
}

class _ReceiptField extends StatelessWidget {
  const _ReceiptField({
    required this.receipt,
    required this.error,
    required this.onPick,
    required this.onClear,
    required this.onUseValue,
  });

  final CashbookStockReceipt? receipt;
  final String? error;
  final VoidCallback? onPick, onClear, onUseValue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final receipt = this.receipt;
    final remaining = receipt == null ? null : receiptRemaining(receipt);
    final warningTone = context.tone(AppTone.warning);
    return InputDecorator(
      decoration: InputDecoration(
        labelText: l10n.cashbookLinkedReceiptLabel,
        border: const OutlineInputBorder(),
        errorText: error,
        helperText: l10n.cashbookLinkedReceiptHelper,
        helperMaxLines: 3,
      ),
      child: receipt == null
          ? Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const ValueKey('expense-form-pick-receipt'),
                onPressed: onPick,
                icon: const Icon(Icons.inventory_2_outlined, size: 18),
                label: Text(l10n.cashbookPickReceiptBtn),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${receipt.documentCode} · ${receipt.warehouseName}',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.cashbookUnlinkReceiptTooltip,
                      onPressed: onClear,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                Text(
                  l10n.cashbookReceiptSummaryLine(
                    receiptMoney(receipt),
                    receiptRecorded(receipt),
                  ),
                  style: theme.textTheme.bodySmall,
                ),
                if (remaining != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      l10n.cashbookReceiptRemainingPrefix(remaining),
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: receipt.isFullyExpensed
                            ? warningTone.foreground
                            : theme.colorScheme.primary,
                      ),
                    ),
                  ),
                if (!receipt.isZeroTotal && receipt.isFullyExpensed) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: StatusBadge(
                      label: l10n.cashbookReceiptFullyPaidBadge,
                      tone: AppTone.success,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      l10n.cashbookReceiptLimitReachedNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: warningTone.foreground,
                      ),
                    ),
                  ),
                ],
                if (receipt.currencyUnknown)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(
                      l10n.cashbookLegacyReceiptCurrencyNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.tertiary,
                      ),
                    ),
                  ),
                TextButton(
                  key: const ValueKey('expense-form-use-receipt-value'),
                  onPressed: onUseValue,
                  child: Text(
                    remaining != null
                        ? l10n.cashbookUseRemainingValueBtn
                        : l10n.cashbookUseReceiptValueBtn,
                  ),
                ),
              ],
            ),
    );
  }
}
