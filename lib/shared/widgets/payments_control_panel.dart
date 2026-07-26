import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:treasury_department/controllers/transactions_page/bloc/payment_screen_bloc.dart';
import 'package:treasury_department/shared/enums/department.dart';
import 'package:treasury_department/shared/enums/level.dart';
import 'package:trina_grid/trina_grid.dart';

class PaymentsControlPanel extends StatefulWidget {
  final bool isVisible;
  final ValueGetter<TrinaGridStateManager?> stateManager;
  final VoidCallback onClose;

  const PaymentsControlPanel({
    super.key,
    required this.isVisible,
    required this.stateManager,
    required this.onClose,
  });

  @override
  State<PaymentsControlPanel> createState() => _PaymentsControlPanelState();
}

class _PaymentsControlPanelState extends State<PaymentsControlPanel> {
  // 1. Filter States
  String _searchQuery = '';
  Level _selectedLevel = Level.unknown;
  Department _selectedDepartment = Department.unknown;

  // Date Range States
  DateTime? _fromDate;
  DateTime? _toDate;

  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// 2. Applies all active filters in a combined "stacked" condition
  void _applyFilters() {
    final manager = widget.stateManager();
    if (manager == null) return;

    // Clear filters if nothing is active
    if (_searchQuery.isEmpty &&
        _selectedLevel == Level.unknown &&
        _selectedDepartment == Department.unknown &&
        _fromDate == null &&
        _toDate == null) {
      manager.setFilter(null);
      return;
    }

    manager.setFilter((row) {
      // 1. Text Search Filter
      bool matchesSearch = true;
      if (_searchQuery.isNotEmpty) {
        matchesSearch = row.cells.values.any(
          (cell) => cell.value.toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        );
      }

      // 2. Dropdown Filters
      bool matchesLevel =
          _selectedLevel == Level.unknown ||
          row.cells['level']?.value == _selectedLevel.arabic;

      bool matchesDepartment =
          _selectedDepartment == Department.unknown ||
          row.cells['department']?.value == _selectedDepartment.arabic;

      // 3. Date Range Filter (payment_date)
      bool matchesDateRange = true;
      final rawDateValue = row.cells['payment_date']?.value;
      if (rawDateValue != null) {
        final paymentDate = DateTime.tryParse(rawDateValue.toString());
        if (paymentDate != null) {
          if (_fromDate != null && paymentDate.isBefore(_fromDate!)) {
            matchesDateRange = false;
          }
          if (_toDate != null &&
              paymentDate.isAfter(_toDate!.add(const Duration(days: 1)))) {
            // Inclusive of full end day
            matchesDateRange = false;
          }
        }
      }

      // 4. Amount Range Filter (amount_paid)

      // Stacked AND comparison
      return matchesSearch &&
          matchesLevel &&
          matchesDepartment &&
          matchesDateRange;
    });
  }

  Future<void> _pickDate({required bool isFromDate}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: (isFromDate ? _fromDate : _toDate) ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isFromDate) {
          _fromDate = DateTime(picked.year, picked.month, picked.day);
        } else {
          _toDate = DateTime(picked.year, picked.month, picked.day);
        }
      });
      _applyFilters();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentScreenBloc, PaymentScreenState>(
      builder: (context, state) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          width: widget.isVisible ? 280 : 0,
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topRight,
              minWidth: 0,
              maxWidth: 280,
              child: SizedBox(
                width: 280,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header Actions
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'لوحة التحكم',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.refresh),
                                  tooltip: 'تحديث البيانات',
                                  onPressed: () {
                                    context.read<PaymentScreenBloc>().add(
                                      LoadPaymentEvent(),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close),
                                  tooltip: 'إغلاق لوحة التحكم',
                                  onPressed: widget.onClose,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Quick Search Field
                        TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            labelText: 'بحث متقدم',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.search),
                          ),
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value.trim();
                            });
                            _applyFilters();
                          },
                        ),
                        const SizedBox(height: 16),

                        // Filter Section Title
                        Row(
                          children: [
                            Text(
                              'تصنيفات',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              Icons.filter_list_alt,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Level Dropdown
                        DropdownMenu<Level>(
                          key: ValueKey(_selectedLevel),
                          width: 264,
                          initialSelection: _selectedLevel,
                          dropdownMenuEntries: [
                            const DropdownMenuEntry(
                              value: Level.unknown,
                              label: 'المستوى الدراسي',
                            ),
                            ...Level.values
                                .where((level) => level != Level.unknown)
                                .map(
                                  (level) => DropdownMenuEntry(
                                    value: level,
                                    label: level.arabic,
                                  ),
                                ),
                          ],
                          onSelected: (value) {
                            setState(() {
                              _selectedLevel = value ?? Level.unknown;
                            });
                            _applyFilters();
                          },
                        ),
                        const SizedBox(height: 16),

                        // Department Dropdown
                        DropdownMenu<Department>(
                          key: ValueKey(_selectedDepartment),
                          width: 264,
                          initialSelection: _selectedDepartment,

                          dropdownMenuEntries: [
                            const DropdownMenuEntry(
                              value: Department.unknown,
                              label: 'القسم',
                            ),
                            ...Department.values
                                .where((dept) => dept != Department.unknown)
                                .map(
                                  (dept) => DropdownMenuEntry(
                                    value: dept,
                                    label: dept.arabic,
                                  ),
                                ),
                          ],
                          onSelected: (value) {
                            setState(() {
                              _selectedDepartment = value ?? Department.unknown;
                            });
                            _applyFilters();
                          },
                        ),
                        const SizedBox(height: 20),

                        // --- DATE RANGE FILTER ---
                        Text(
                          'تاريخ العملية',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () => _pickDate(isFromDate: true),
                                child: InputDecorator(
                                  decoration: InputDecoration(
                                    labelText: 'من',
                                    border: const OutlineInputBorder(),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 8,
                                    ),
                                    suffixIcon: _fromDate != null
                                        ? IconButton(
                                            icon: const Icon(
                                              Icons.clear,
                                              size: 16,
                                            ),
                                            onPressed: () {
                                              setState(() => _fromDate = null);
                                              _applyFilters();
                                            },
                                          )
                                        : null,
                                  ),
                                  child: Text(
                                    _fromDate != null
                                        ? _dateFormat.format(_fromDate!)
                                        : 'تاريخ',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: InkWell(
                                onTap: () => _pickDate(isFromDate: false),
                                child: InputDecorator(
                                  decoration: InputDecoration(
                                    labelText: 'إلى',
                                    border: const OutlineInputBorder(),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 8,
                                    ),
                                    suffixIcon: _toDate != null
                                        ? IconButton(
                                            icon: const Icon(
                                              Icons.clear,
                                              size: 16,
                                            ),
                                            onPressed: () {
                                              setState(() => _toDate = null);
                                              _applyFilters();
                                            },
                                          )
                                        : null,
                                  ),
                                  child: Text(
                                    _toDate != null
                                        ? _dateFormat.format(_toDate!)
                                        : 'تاريخ',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        FilledButton(
                          onPressed: () {
                            setState(() {
                              _searchQuery = '';
                              _searchController.clear();
                              _selectedLevel = Level.unknown;
                              _selectedDepartment = Department.unknown;
                              _fromDate = null;
                              _toDate = null;
                            });
                            _applyFilters();
                            context.read<PaymentScreenBloc>().add(
                              ResetFiltersEvent(),
                            );
                          },
                          child: const Text('إعادة تعيين الفلاتر'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
