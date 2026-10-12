import 'package:flutter/material.dart';
import '../Model/TrainModel/get_tarin_payment_response.dart';

class TrainPaymentHistoryScreen extends StatefulWidget {
  const TrainPaymentHistoryScreen({super.key});

  @override
  State<TrainPaymentHistoryScreen> createState() =>
      _TrainPaymentHistoryScreenState();
}

class _TrainPaymentHistoryScreenState
    extends State<TrainPaymentHistoryScreen> {
  List<TrainPaymentItem> _payments = [];

  bool _isLoading = true;
  String? _errorMessage;

  String _selectedFilter = 'All';
  String _searchQuery = '';

  int _total = 0;
  int _pageNumber = 1;
  int _pages = 1;

  @override
  void initState() {
    super.initState();
    _fetchPayments();
  }

  Future<void> _fetchPayments() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = fakePaymentResponse;
      //await TrainApi.customersPayments();

      if (!mounted) return;

      setState(() {
        _payments = response.items;
        _total = response.total;
        _pageNumber = response.pageNumber;
        _pages = response.pages;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Unable to load payments. Please try again.';
        _isLoading = false;
      });
    }
  }

  // API ke status values ke according mapping adjust kar sakte hain.
  String _category(String status) {
    final value = status.toLowerCase().trim();

    if ([
      'success',
      'successful',
      'paid',
      'completed',
      'confirmed',
    ].contains(value)) {
      return 'Success';
    }

    if ([
      'pending',
      'processing',
      'initiated',
    ].contains(value)) {
      return 'Pending';
    }

    if ([
      'failed',
      'failure',
      'cancelled',
      'canceled',
      'rejected',
    ].contains(value)) {
      return 'Failed';
    }

    return 'Other';
  }

  Color _statusColor(String status, ColorScheme scheme) {
    switch (_category(status)) {
      case 'Success':
        return Colors.green;
      case 'Pending':
        return Colors.orange.shade800;
      case 'Failed':
        return scheme.error;
      default:
        return scheme.primary;
    }
  }

  List<TrainPaymentItem> get _filteredPayments {
    return _payments.where((payment) {
      final category = _category(payment.status);

      final matchesFilter = _selectedFilter == 'All' ||
          category == _selectedFilter;

      final query = _searchQuery.trim().toLowerCase();

      final matchesSearch = query.isEmpty ||
          payment.order.toLowerCase().contains(query) ||
          payment.trainName.toLowerCase().contains(query) ||
          payment.trainNumber.toLowerCase().contains(query) ||
          payment.from.toLowerCase().contains(query) ||
          payment.to.toLowerCase().contains(query);

      return matchesFilter && matchesSearch;
    }).toList();
  }

  int get _successfulCount => _payments
      .where((p) => _category(p.status) == 'Success')
      .length;

  int get _pendingCount => _payments
      .where((p) => _category(p.status) == 'Pending')
      .length;

  // amountPaise ko rupees mein convert karna.
  String _formatAmount(int amountPaise) {
    return '₹${(amountPaise / 100).toStringAsFixed(2)}';
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;

    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text(
          'Train Payments',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: scheme.surface,
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _isLoading ? null : _fetchPayments,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildSummary(theme),
            _buildSearch(theme),
            _buildFilters(theme),
            Expanded(child: _buildBody(theme)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummary(ThemeData theme) {
    final scheme = theme.colorScheme;

    // Total amount is across all returned items, not only filtered ones.
    final totalAmount = _payments.fold<int>(
      0,
          (sum, payment) => sum + payment.amountPaise,
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            scheme.primary,
            Color.lerp(scheme.primary, scheme.tertiary, 0.5)!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.account_balance_wallet_rounded,
                color: Colors.white,
                size: 25,
              ),
              const SizedBox(width: 10),
              Text(
                'Total payment amount',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
          //const SizedBox(height: 4),
          Text(
            _formatAmount(totalAmount),
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          //const SizedBox(height: 4),
          Text(
            '$_total total transactions',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
       //   const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: _summaryItem(
                  'Success',
                  '$_successfulCount',
                  Icons.check_circle_outline,
                ),
              ),
              Expanded(
                child: _summaryItem(
                  'Pending',
                  '$_pendingCount',
                  Icons.hourglass_top_rounded,
                ),
              ),
              Expanded(
                child: _summaryItem(
                  'Failed',
                  '${_payments.where((p) => _category(p.status) == 'Failed').length}',
                  Icons.error_outline_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(
      String label,
      String value,
      IconData icon,
      ) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 19),
        const SizedBox(width: 6),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearch(ThemeData theme) {
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        onChanged: (value) {
          setState(() => _searchQuery = value);
        },
        decoration: InputDecoration(
          hintText: 'Search order, train or route',
          prefixIcon: const Icon(Icons.search_rounded),
          filled: true,
          fillColor: scheme.surfaceContainerHighest
              .withValues(alpha: 0.45),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilters(ThemeData theme) {
    const filters = ['All', 'Success', 'Pending', 'Failed'];

    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final selected = _selectedFilter == filter;

          return ChoiceChip(
            label: Text(filter),
            selected: selected,
            showCheckmark: false,
            onSelected: (_) {
              setState(() => _selectedFilter = filter);
            },
            labelStyle: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurface,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(ThemeData theme) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return _buildMessage(
        icon: Icons.cloud_off_rounded,
        title: 'Payment history unavailable',
        message: _errorMessage!,
        buttonText: 'Try Again',
        onPressed: _fetchPayments,
      );
    }

    final payments = _filteredPayments;

    if (payments.isEmpty) {
      return _buildMessage(
        icon: Icons.receipt_long_outlined,
        title: _payments.isEmpty
            ? 'No payments yet'
            : 'No matching payments',
        message: _payments.isEmpty
            ? 'Your train payment history will appear here.'
            : 'Try another filter or search term.',
        buttonText: _payments.isEmpty ? 'Refresh' : 'Clear filters',
        onPressed: () {
          if (_payments.isEmpty) {
            _fetchPayments();
          } else {
            setState(() {
              _selectedFilter = 'All';
              _searchQuery = '';
            });
          }
        },
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchPayments,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: payments.length,
        itemBuilder: (context, index) {
          return _buildPaymentCard(payments[index], theme);
        },
      ),
    );
  }

  Widget _buildPaymentCard(
      TrainPaymentItem payment,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;
    final statusColor = _statusColor(payment.status, scheme);

    return Card(
      elevation: 0,
      color: scheme.surfaceContainerLow,
       margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    Icons.train_rounded,
                    color: scheme.onPrimaryContainer,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payment.trainName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Train No. ${payment.trainNumber}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      payment.status.toUpperCase(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            Row(
              children: [
                Expanded(
                  child: _station(
                    payment.from,
                    'FROM',
                    CrossAxisAlignment.start,
                    theme,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    color: scheme.primary,
                  ),
                ),
                Expanded(
                  child: _station(
                    payment.to,
                    'TO',
                    CrossAxisAlignment.end,
                    theme,
                  ),
                ),
              ],
            ),

         //   const SizedBox(height: 4),

            Container(
              //padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest
                    .withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        color: scheme.primary,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _formatDate(payment.date),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        payment.classCode,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Divider(
                    height: 1,
                    color: scheme.outlineVariant,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ORDER ID',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              payment.order,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'AMOUNT',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatAmount(payment.amountPaise),
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _station(
      String name,
      String label,
      CrossAxisAlignment alignment,
      ThemeData theme,
      ) {
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: scheme.onSurfaceVariant,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildMessage({
    required IconData icon,
    required String title,
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: scheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(buttonText),
            ),
          ],
        ),
      ),
    );
  }
}
