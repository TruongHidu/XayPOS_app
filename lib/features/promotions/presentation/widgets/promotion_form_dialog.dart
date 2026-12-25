import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/formatters/money_format.dart';
import '../../../../core/l10n/app_l10n.dart';
import '../../../../core/result/result.dart';
import '../../../../core/ui/widgets/list_states.dart';
import '../../../../core/ui/widgets/responsive_dialog.dart';
import '../../../../core/ui/widgets/section_header.dart';
import '../../../menu/domain/entities/menu_price.dart';
import '../../../reports/domain/entities/report_date.dart';
import '../../domain/entities/promotion_entities.dart';
import '../../domain/entities/promotion_enums.dart';
import '../../domain/entities/promotion_inputs.dart';
import '../../domain/policies/promotion_validation.dart';
import 'promotion_labels.dart';

class PromotionFormDialog extends StatefulWidget {
  const PromotionFormDialog({
    super.key,
    this.initial,
    required this.onCreate,
    required this.onUpdate,
    this.onReloadLatest,
  });

  final PromotionDetail? initial;
  final Future<Result<PromotionDetail>> Function(CreatePromotionInput input)
  onCreate;
  final Future<Result<PromotionDetail>> Function(
    String id,
    UpdatePromotionInput input,
  )
  onUpdate;
  final Future<Result<PromotionDetail>> Function(String id)? onReloadLatest;

  bool get isEditing => initial != null;

  @override
  State<PromotionFormDialog> createState() => _PromotionFormDialogState();
}

class _PromotionFormDialogState extends State<PromotionFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late PromotionDetail? _editing = widget.initial;
  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _discountValueController;
  late final TextEditingController _maxDiscountController;
  late final TextEditingController _minOrderController;
  late final TextEditingController _usageLimitController;

  late DiscountType _discountType;
  late ReportDate _startDate;
  late ReportDate _endDate;

  bool _submitting = false;
  bool _reloading = false;
  Failure? _failure;
  Map<String, String> _fieldErrors = const {};

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _discountValueController = TextEditingController();
    _maxDiscountController = TextEditingController();
    _minOrderController = TextEditingController();
    _usageLimitController = TextEditingController();
    _hydrateFrom(_editing);
  }

  void _hydrateFrom(PromotionDetail? detail) {
    final today = ReportDate.today();
    if (detail == null) {
      _codeController.text = '';
      _nameController.text = '';
      _descriptionController.text = '';
      _discountType = DiscountType.percentage;
      _discountValueController.text = '';
      _maxDiscountController.text = '';
      _minOrderController.text = '';
      _usageLimitController.text = '';
      _startDate = today;
      _endDate = today.addDays(7);
      return;
    }
    _codeController.text = detail.code;
    _nameController.text = detail.name;
    _descriptionController.text = detail.description ?? '';
    _discountType = detail.discountType;
    _discountValueController.text = _formatInputPrice(detail.discountValue);
    _maxDiscountController.text = detail.maxDiscountAmount == null
        ? ''
        : _formatInputPrice(detail.maxDiscountAmount!);
    _minOrderController.text = detail.minOrderAmount.minorUnits == 0
        ? ''
        : _formatInputPrice(detail.minOrderAmount);
    _usageLimitController.text = detail.usageLimit?.toString() ?? '';
    _startDate = detail.startDate;
    _endDate = detail.endDate;
  }

  String _formatInputPrice(MenuPrice price) => formatDecimal(price.toString());

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _discountValueController.dispose();
    _maxDiscountController.dispose();
    _minOrderController.dispose();
    _usageLimitController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isStart}) async {
    final current = isStart ? _startDate : _endDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: current.toDateTime(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      final selected = ReportDate.fromDateTime(picked);
      if (isStart) {
        _startDate = selected;
        if (_endDate < _startDate) _endDate = _startDate;
      } else {
        _endDate = selected;
      }
      _fieldErrors = Map.of(_fieldErrors)..remove('endDate');
    });
  }

  void _changeDiscountType(DiscountType next) {
    if (_discountType == next) return;
    setState(() {
      _discountType = next;
      if (next == DiscountType.fixedAmount) {
        _maxDiscountController.clear();
      }
      _fieldErrors = Map.of(_fieldErrors)
        ..remove('discountValue')
        ..remove('maxDiscountAmount');
    });
  }

  Future<void> _reloadLatest() async {
    final editing = _editing;
    final reload = widget.onReloadLatest;
    if (editing == null || reload == null || _reloading) return;
    setState(() => _reloading = true);
    final result = await reload(editing.id);
    if (!mounted) return;
    setState(() {
      _reloading = false;
      switch (result) {
        case Success(value: final latest):
          _editing = latest;
          _hydrateFrom(latest);
          _failure = null;
          _fieldErrors = const {};
        case Error(failure: final f):
          _failure = f;
      }
    });
  }

  Map<String, String> _validateAndBuildErrors(AppLocalizations l10n) {
    final errors = <String, String>{};
    if (!widget.isEditing) {
      final code = _codeController.text.trim().toUpperCase();
      if (code.isEmpty) {
        errors['code'] = l10n.promotionValCodeRequired;
      } else if (!PromotionValidation.codePattern.hasMatch(code)) {
        errors['code'] = l10n.promotionValCodeFormat;
      }
    }

    final name = _nameController.text.trim();
    if (name.isEmpty) {
      errors['name'] = l10n.promotionValNameRequired;
    } else if (name.length > PromotionValidation.maxNameLength) {
      errors['name'] = l10n.promotionValNameTooLong;
    }

    final description = _descriptionController.text.trim();
    if (description.length > PromotionValidation.maxDescriptionLength) {
      errors['description'] = l10n.promotionValDescriptionTooLong;
    }

    final discountValue = PromotionValidation.tryParseAmount(
      _discountValueController.text,
    );
    if (_discountType == DiscountType.percentage) {
      if (discountValue == null ||
          discountValue.minorUnits <= 0 ||
          discountValue.minorUnits >=
              PromotionValidation.maxPercentExclusiveMinor) {
        errors['discountValue'] = l10n.promotionValPercentRange;
      }
      if (_maxDiscountController.text.trim().isNotEmpty) {
        final maxDiscount = PromotionValidation.tryParseAmount(
          _maxDiscountController.text,
        );
        if (maxDiscount == null || maxDiscount.minorUnits <= 0) {
          errors['maxDiscountAmount'] = l10n.promotionValMaxDiscountPositive;
        }
      }
    } else {
      if (discountValue == null || discountValue.minorUnits <= 0) {
        errors['discountValue'] = l10n.promotionValAmountPositive;
      }
    }

    if (_minOrderController.text.trim().isNotEmpty) {
      final minOrder = PromotionValidation.tryParseAmount(
        _minOrderController.text,
      );
      if (minOrder == null || minOrder.minorUnits < 0) {
        errors['minOrderAmount'] = l10n.promotionValMinOrderNonNegative;
      }
    }

    if (_endDate < _startDate) {
      errors['endDate'] = l10n.promotionValDateRange;
    }

    if (_usageLimitController.text.trim().isNotEmpty) {
      final usageLimit = PromotionValidation.tryParsePositiveInt(
        _usageLimitController.text,
      );
      final used = _editing?.usedCount ?? 0;
      if (usageLimit == null || usageLimit < 1) {
        errors['usageLimit'] = l10n.promotionValUsageLimitMin;
      } else if (usageLimit < used) {
        errors['usageLimit'] = l10n.promotionValUsageLimitBelowUsed(used);
      }
    }

    return errors;
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final l10n = context.l10n;
    final errors = _validateAndBuildErrors(l10n);
    if (errors.isNotEmpty) {
      setState(() {
        _fieldErrors = errors;
        _failure = null;
      });
      return;
    }

    final discountValue = PromotionValidation.tryParseAmount(
      _discountValueController.text,
    )!;
    final maxDiscount = _discountType == DiscountType.percentage &&
            _maxDiscountController.text.trim().isNotEmpty
        ? PromotionValidation.tryParseAmount(_maxDiscountController.text)
        : null;
    final minOrder = _minOrderController.text.trim().isEmpty
        ? MenuPrice.zero
        : PromotionValidation.tryParseAmount(_minOrderController.text)!;
    final usageLimit = _usageLimitController.text.trim().isEmpty
        ? null
        : PromotionValidation.tryParsePositiveInt(_usageLimitController.text);

    setState(() {
      _submitting = true;
      _failure = null;
      _fieldErrors = const {};
    });

    final Result<PromotionDetail> result;
    if (_editing case final detail?) {
      result = await widget.onUpdate(
        detail.id,
        UpdatePromotionInput(
          expectedVersion: detail.version,
          name: _nameController.text,
          description: _descriptionController.text,
          discountType: _discountType,
          discountValue: discountValue,
          maxDiscountAmount: maxDiscount,
          minOrderAmount: minOrder,
          startDate: _startDate,
          endDate: _endDate,
          usageLimit: usageLimit,
        ),
      );
    } else {
      result = await widget.onCreate(
        CreatePromotionInput(
          code: _codeController.text,
          name: _nameController.text,
          description: _descriptionController.text,
          discountType: _discountType,
          discountValue: discountValue,
          maxDiscountAmount: maxDiscount,
          minOrderAmount: minOrder,
          startDate: _startDate,
          endDate: _endDate,
          usageLimit: usageLimit,
        ),
      );
    }

    if (!mounted) return;
    setState(() => _submitting = false);

    switch (result) {
      case Success(value: final saved):
        Navigator.of(context).pop(saved);
      case Error(failure: final f):
        setState(() {
          _failure = f;
          _fieldErrors = f.fieldErrors;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final editing = _editing;
    final currencyHint = editing?.currencyCode ?? 'VND';
    final busy = _submitting || _reloading;

    return PopScope(
      canPop: !busy,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ResponsiveDialog(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.isEditing
                              ? l10n.promotionEditTitle
                              : l10n.promotionCreateTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.commonClose,
                        onPressed: busy
                            ? null
                            : () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  if (busy) ...[
                    const SizedBox(height: AppSpacing.xs),
                    const LinearProgressIndicator(),
                  ],
                  if (_failure != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    ErrorBanner(
                      message: _failure!.message,
                      actions: [
                        if (_failure!.code == 'CONCURRENT_PROMOTION_UPDATE' &&
                            widget.onReloadLatest != null)
                          TextButton.icon(
                            onPressed: busy ? null : _reloadLatest,
                            icon: const Icon(Icons.refresh),
                            label: Text(l10n.promotionReloadLatest),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-code'),
                    controller: _codeController,
                    enabled: !busy && !widget.isEditing,
                    textCapitalization: TextCapitalization.characters,
                    maxLength: 50,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9_-]')),
                      const _UppercaseFormatter(),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.promotionFieldCode,
                      hintText: l10n.promotionFieldCodeHint,
                      helperText: widget.isEditing
                          ? l10n.promotionFieldCodeLockedHelper
                          : l10n.promotionFieldCodeHelper,
                      helperMaxLines: 2,
                      errorText: _fieldErrors['code'],
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-name'),
                    controller: _nameController,
                    enabled: !busy,
                    maxLength: PromotionValidation.maxNameLength,
                    decoration: InputDecoration(
                      labelText: l10n.promotionFieldName,
                      hintText: l10n.promotionFieldNameHint,
                      errorText: _fieldErrors['name'],
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-description'),
                    controller: _descriptionController,
                    enabled: !busy,
                    maxLength: PromotionValidation.maxDescriptionLength,
                    minLines: 2,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.promotionFieldDescription,
                      hintText: l10n.promotionFieldDescriptionHint,
                      errorText: _fieldErrors['description'],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SectionHeader(
                    l10n.promotionFieldDiscountType,
                    size: SectionHeaderSize.label,
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  ),
                  SegmentedButton<DiscountType>(
                    key: const ValueKey('promotion-discount-type'),
                    segments: [
                      ButtonSegment(
                        value: DiscountType.percentage,
                        label: Text(
                          discountTypeLabel(l10n, DiscountType.percentage),
                        ),
                        icon: const Icon(Icons.percent),
                      ),
                      ButtonSegment(
                        value: DiscountType.fixedAmount,
                        label: Text(
                          discountTypeLabel(l10n, DiscountType.fixedAmount),
                        ),
                        icon: const Icon(Icons.payments_outlined),
                      ),
                    ],
                    selected: {_discountType},
                    onSelectionChanged: busy
                        ? null
                        : (selected) => _changeDiscountType(selected.first),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-discount-value'),
                    controller: _discountValueController,
                    enabled: !busy,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: _discountType == DiscountType.percentage
                          ? l10n.promotionFieldDiscountPercent
                          : l10n.promotionFieldDiscountAmount,
                      suffixText: _discountType == DiscountType.percentage
                          ? '%'
                          : currencyHint,
                      errorText: _fieldErrors['discountValue'],
                    ),
                  ),
                  if (_discountType == DiscountType.percentage) ...[
                    const SizedBox(height: AppSpacing.md),
                    TextFormField(
                      key: const ValueKey('promotion-field-max-discount'),
                      controller: _maxDiscountController,
                      enabled: !busy,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.promotionFieldMaxDiscount,
                        helperText: l10n.promotionFieldMaxDiscountHelper,
                        helperMaxLines: 2,
                        suffixText: currencyHint,
                        errorText: _fieldErrors['maxDiscountAmount'],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-min-order'),
                    controller: _minOrderController,
                    enabled: !busy,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.promotionFieldMinOrder,
                      helperText: l10n.promotionFieldMinOrderHelper,
                      helperMaxLines: 2,
                      suffixText: currencyHint,
                      errorText: _fieldErrors['minOrderAmount'],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final stacked = constraints.maxWidth < 360;
                      final startField = _DatePickerTile(
                        fieldKey: const ValueKey('promotion-field-start-date'),
                        label: l10n.promotionFieldStartDate,
                        value: _startDate.toDisplayString(),
                        enabled: !busy,
                        onTap: () => _pickDate(isStart: true),
                      );
                      final endField = _DatePickerTile(
                        fieldKey: const ValueKey('promotion-field-end-date'),
                        label: l10n.promotionFieldEndDate,
                        value: _endDate.toDisplayString(),
                        errorText: _fieldErrors['endDate'],
                        enabled: !busy,
                        onTap: () => _pickDate(isStart: false),
                      );
                      if (stacked) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            startField,
                            const SizedBox(height: AppSpacing.sm),
                            endField,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: startField),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(child: endField),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    key: const ValueKey('promotion-field-usage-limit'),
                    controller: _usageLimitController,
                    enabled: !busy,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l10n.promotionFieldUsageLimit,
                      helperText: editing != null && editing.usedCount > 0
                          ? l10n.promotionFieldUsageLimitUsedHelper(
                              editing.usedCount,
                            )
                          : l10n.promotionFieldUsageLimitHelper,
                      helperMaxLines: 2,
                      errorText: _fieldErrors['usageLimit'],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    alignment: WrapAlignment.end,
                    children: [
                      TextButton(
                        onPressed: busy
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: Text(l10n.commonCancel),
                      ),
                      FilledButton(
                        key: const ValueKey('promotion-submit-btn'),
                        onPressed: busy ? null : _submit,
                        child: Text(l10n.commonSave),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DatePickerTile extends StatelessWidget {
  const _DatePickerTile({
    required this.fieldKey,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onTap,
    this.errorText,
  });

  final Key fieldKey;
  final String label;
  final String value;
  final bool enabled;
  final VoidCallback onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: fieldKey,
      onTap: enabled ? onTap : null,
      borderRadius: AppRadius.mdAll,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
        ),
        child: Text(value),
      ),
    );
  }
}

class _UppercaseFormatter extends TextInputFormatter {
  const _UppercaseFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) => newValue.copyWith(text: newValue.text.toUpperCase());
}
