import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import '../core/theme/app_theme.dart';
import '../widgets/main_layout.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String selectedFilter = 'All Transactions';
  String selectedDateRange = 'Last 30 Days';
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> transactions = [
    {
      'id': 'TXN-001234',
      'userId': 'MSIS-5X5XX',
      'userName': 'Precious Otoibhii',
      'type': 'PAYG Payment',
      'amount': 5000.00,
      'currency': '₦',
      'status': 'Completed',
      'date': '2024-01-15 14:30',
      'method': 'Bank Transfer',
      'reference': 'REF-789456123',
      'description': 'Energy credit purchase',
    },
    {
      'id': 'TXN-001235',
      'userId': 'MSIS-6X6XX',
      'userName': 'John Doe',
      'type': 'Subscription',
      'amount': 15000.00,
      'currency': '₦',
      'status': 'Pending',
      'date': '2024-01-15 13:45',
      'method': 'Card Payment',
      'reference': 'REF-789456124',
      'description': 'Monthly subscription payment',
    },
    {
      'id': 'TXN-001236',
      'userId': 'MSIS-7X7XX',
      'userName': 'Jane Smith',
      'type': 'Data Purchase',
      'amount': 2500.00,
      'currency': '₦',
      'status': 'Failed',
      'date': '2024-01-15 12:20',
      'method': 'Mobile Money',
      'reference': 'REF-789456125',
      'description': 'Internet data bundle',
    },
    {
      'id': 'TXN-001237',
      'userId': 'MSIS-8X8XX',
      'userName': 'Michael Johnson',
      'type': 'PAYG Payment',
      'amount': 7500.00,
      'currency': '₦',
      'status': 'Completed',
      'date': '2024-01-15 11:15',
      'method': 'Bank Transfer',
      'reference': 'REF-789456126',
      'description': 'Energy credit top-up',
    },
    {
      'id': 'TXN-001238',
      'userId': 'MSIS-9X9XX',
      'userName': 'Sarah Wilson',
      'type': 'Refund',
      'amount': 3000.00,
      'currency': '₦',
      'status': 'Processing',
      'date': '2024-01-15 10:30',
      'method': 'Bank Transfer',
      'reference': 'REF-789456127',
      'description': 'Service refund',
    },
    {
      'id': 'TXN-001239',
      'userId': 'MSIS-1X1XX',
      'userName': 'David Brown',
      'type': 'Subscription',
      'amount': 25000.00,
      'currency': '₦',
      'status': 'Completed',
      'date': '2024-01-15 09:45',
      'method': 'Card Payment',
      'reference': 'REF-789456128',
      'description': 'Premium subscription',
    },
    {
      'id': 'TXN-001240',
      'userId': 'MSIS-2X2XX',
      'userName': 'Lisa Davis',
      'type': 'PAYG Payment',
      'amount': 4500.00,
      'currency': '₦',
      'status': 'Completed',
      'date': '2024-01-15 08:20',
      'method': 'Mobile Money',
      'reference': 'REF-789456129',
      'description': 'Energy credit purchase',
    },
    {
      'id': 'TXN-001241',
      'userId': 'MSIS-3X3XX',
      'userName': 'Robert Miller',
      'type': 'Data Purchase',
      'amount': 1800.00,
      'currency': '₦',
      'status': 'Failed',
      'date': '2024-01-15 07:10',
      'method': 'Card Payment',
      'reference': 'REF-789456130',
      'description': 'Data bundle purchase',
    },
  ];

  List<Map<String, dynamic>> get filteredTransactions {
    List<Map<String, dynamic>> filtered = transactions;

    // Filter by transaction type
    if (selectedFilter != 'All Transactions') {
      filtered = filtered.where((transaction) =>
        transaction['type'] == selectedFilter ||
        (selectedFilter == 'Payments' && ['PAYG Payment', 'Subscription'].contains(transaction['type'])) ||
        (selectedFilter == 'Completed' && transaction['status'] == 'Completed') ||
        (selectedFilter == 'Pending' && transaction['status'] == 'Pending') ||
        (selectedFilter == 'Failed' && transaction['status'] == 'Failed')
      ).toList();
    }

    // Filter by search query
    if (_searchController.text.isNotEmpty) {
      final query = _searchController.text.toLowerCase();
      filtered = filtered.where((transaction) =>
        transaction['id'].toLowerCase().contains(query) ||
        transaction['userName'].toLowerCase().contains(query) ||
        transaction['type'].toLowerCase().contains(query) ||
        transaction['reference'].toLowerCase().contains(query)
      ).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveMainLayout(
      title: 'Transactions',
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Summary Cards
            _buildSummaryCards(),
            const SizedBox(height: 24),

            // Controls Section
            _buildControlsSection(),
            const SizedBox(height: 24),

            // Transactions Table
            Expanded(
              child: _buildTransactionsTable(),
            ),

            // Pagination
            _buildPagination(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            '₦2,450,000',
            'Total Transaction Value',
            'Today',
            AppTheme.primaryColor,
            HeroIcons.banknotes,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryCard(
            '1,234',
            'Total Transactions',
            'Today',
            AppTheme.successColor,
            HeroIcons.receiptRefund,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryCard(
            '₦45,000',
            'Average Transaction',
            'Today',
            AppTheme.warningColor,
            HeroIcons.chartBar,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildSummaryCard(
            '98.5%',
            'Success Rate',
            'Today',
            AppTheme.infoColor,
            HeroIcons.star,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String value, String title, String period, Color color, HeroIcons icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: HeroIcon(
                  icon,
                  size: 20,
                  color: color,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.textSecondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  period,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsSection() {
    return Row(
      children: [
        // Search Bar
        Expanded(
          flex: 2,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.borderColor),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() {}),
              decoration: const InputDecoration(
                hintText: 'Search transactions...',
                prefixIcon: Icon(Icons.search, color: AppTheme.textSecondary),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),

        // Filter Dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: selectedFilter,
            underline: const SizedBox(),
            icon: const HeroIcon(HeroIcons.chevronDown, size: 16),
            items: [
              'All Transactions',
              'Payments',
              'Completed',
              'Pending',
              'Failed',
              'PAYG Payment',
              'Subscription',
              'Data Purchase',
              'Refund',
            ].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                selectedFilter = newValue!;
              });
            },
          ),
        ),
        const SizedBox(width: 16),

        // Date Range Dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: selectedDateRange,
            underline: const SizedBox(),
            icon: const HeroIcon(HeroIcons.chevronDown, size: 16),
            items: [
              'Today',
              'Last 7 Days',
              'Last 30 Days',
              'Last 3 Months',
              'Last 6 Months',
              'Last Year',
            ].map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                  ),
                ),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                selectedDateRange = newValue!;
              });
            },
          ),
        ),
        const SizedBox(width: 16),

        // Export Button
        OutlinedButton.icon(
          onPressed: () => _exportTransactions(),
          icon: const HeroIcon(HeroIcons.documentArrowDown, size: 16),
          label: const Text('Export CSV'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            side: const BorderSide(color: AppTheme.borderColor),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsTable() {
    final filtered = filteredTransactions;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFFAFAFA),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Checkbox(
                  value: false,
                  onChanged: (value) {},
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const SizedBox(width: 16),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Transaction ID',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'User',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Type',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Amount',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Status',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 2,
                  child: Text(
                    'Date',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6A6B6C),
                    ),
                  ),
                ),
                const SizedBox(width: 40), // Actions column
              ],
            ),
          ),

          // Table Rows
          Expanded(
            child: filtered.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      return _buildTransactionRow(filtered[index], index);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.borderColor.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const HeroIcon(
              HeroIcons.receiptRefund,
              size: 48,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No transactions found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Try adjusting your search or filter criteria',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(Map<String, dynamic> transaction, int index) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderColor.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Checkbox(
            value: false,
            onChanged: (value) {},
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          const SizedBox(width: 16),

          // Transaction ID
          Expanded(
            flex: 2,
            child: Text(
              transaction['id'],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.primaryColor,
              ),
            ),
          ),

          // User
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction['userName'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Text(
                  transaction['userId'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Type
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _getTypeColor(transaction['type']).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                transaction['type'],
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: _getTypeColor(transaction['type']),
                ),
              ),
            ),
          ),

          // Amount
          Expanded(
            flex: 2,
            child: Text(
              '${transaction['currency']}${transaction['amount'].toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
          ),

          // Status
          Expanded(
            flex: 2,
            child: _buildStatusBadge(transaction['status']),
          ),

          // Date
          Expanded(
            flex: 2,
            child: Text(
              transaction['date'],
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.textSecondary,
              ),
            ),
          ),

          // Actions
          SizedBox(
            width: 40,
            child: PopupMenuButton<String>(
              icon: const HeroIcon(HeroIcons.ellipsisVertical, size: 16),
              onSelected: (value) => _handleTransactionAction(value, transaction),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'view',
                  child: Text('View Details'),
                ),
                const PopupMenuItem(
                  value: 'receipt',
                  child: Text('Download Receipt'),
                ),
                if (transaction['status'] == 'Pending') ...[
                  const PopupMenuItem(
                    value: 'cancel',
                    child: Text('Cancel Transaction'),
                  ),
                ],
                if (transaction['status'] == 'Failed') ...[
                  const PopupMenuItem(
                    value: 'retry',
                    child: Text('Retry Transaction'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color backgroundColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'completed':
        backgroundColor = AppTheme.successColor.withOpacity(0.1);
        textColor = AppTheme.successColor;
        break;
      case 'pending':
        backgroundColor = AppTheme.warningColor.withOpacity(0.1);
        textColor = AppTheme.warningColor;
        break;
      case 'failed':
        backgroundColor = AppTheme.errorColor.withOpacity(0.1);
        textColor = AppTheme.errorColor;
        break;
      case 'processing':
        backgroundColor = AppTheme.infoColor.withOpacity(0.1);
        textColor = AppTheme.infoColor;
        break;
      default:
        backgroundColor = AppTheme.textSecondary.withOpacity(0.1);
        textColor = AppTheme.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'payg payment':
        return AppTheme.primaryColor;
      case 'subscription':
        return AppTheme.successColor;
      case 'data purchase':
        return AppTheme.infoColor;
      case 'refund':
        return AppTheme.warningColor;
      default:
        return AppTheme.textSecondary;
    }
  }

  Widget _buildPagination() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Show result dropdown
          Row(
            children: [
              const Text(
                'Show result:',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.borderColor),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropdownButton<int>(
                  value: 10,
                  underline: const SizedBox(),
                  icon: const HeroIcon(HeroIcons.chevronDown, size: 12),
                  items: [5, 10, 20, 50].map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(
                        value.toString(),
                        style: const TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (int? newValue) {},
                ),
              ),
            ],
          ),

          // Pagination controls
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const HeroIcon(HeroIcons.chevronLeft, size: 16),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppTheme.borderColor),
                ),
              ),
              const SizedBox(width: 8),

              // Page numbers
              ...List.generate(5, (index) {
                final pageNumber = index + 1;
                final isActive = pageNumber == 1;

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: isActive ? AppTheme.primaryColor : Colors.white,
                      foregroundColor: isActive ? Colors.white : AppTheme.textSecondary,
                      side: const BorderSide(color: AppTheme.borderColor),
                      minimumSize: const Size(32, 32),
                      padding: EdgeInsets.zero,
                    ),
                    child: Text(
                      pageNumber.toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              }),

              const SizedBox(width: 8),
              const Text('...', style: TextStyle(color: AppTheme.textSecondary)),
              const SizedBox(width: 8),

              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.textSecondary,
                  side: const BorderSide(color: AppTheme.borderColor),
                  minimumSize: const Size(32, 32),
                  padding: EdgeInsets.zero,
                ),
                child: const Text('20', style: TextStyle(fontSize: 14)),
              ),

              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: const HeroIcon(HeroIcons.chevronRight, size: 16),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AppTheme.borderColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _exportTransactions() {
    // Implement CSV export functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Exporting transactions to CSV...'),
        backgroundColor: AppTheme.successColor,
      ),
    );
  }

  void _handleTransactionAction(String action, Map<String, dynamic> transaction) {
    switch (action) {
      case 'view':
        _showTransactionDetails(transaction);
        break;
      case 'receipt':
        _downloadReceipt(transaction);
        break;
      case 'cancel':
        _cancelTransaction(transaction);
        break;
      case 'retry':
        _retryTransaction(transaction);
        break;
    }
  }

  void _showTransactionDetails(Map<String, dynamic> transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Transaction Details - ${transaction['id']}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('User', '${transaction['userName']} (${transaction['userId']})'),
              _buildDetailRow('Type', transaction['type']),
              _buildDetailRow('Amount', '${transaction['currency']}${transaction['amount'].toStringAsFixed(2)}'),
              _buildDetailRow('Status', transaction['status']),
              _buildDetailRow('Date', transaction['date']),
              _buildDetailRow('Method', transaction['method']),
              _buildDetailRow('Reference', transaction['reference']),
              _buildDetailRow('Description', transaction['description']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _downloadReceipt(Map<String, dynamic> transaction) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading receipt for ${transaction['id']}...'),
        backgroundColor: AppTheme.infoColor,
      ),
    );
  }

  void _cancelTransaction(Map<String, dynamic> transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Transaction'),
        content: Text('Are you sure you want to cancel transaction ${transaction['id']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Transaction ${transaction['id']} cancelled'),
                  backgroundColor: AppTheme.warningColor,
                ),
              );
            },
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _retryTransaction(Map<String, dynamic> transaction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Retry Transaction'),
        content: Text('Are you sure you want to retry transaction ${transaction['id']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Retrying transaction ${transaction['id']}...'),
                  backgroundColor: AppTheme.infoColor,
                ),
              );
            },
            child: const Text('Yes, Retry'),
          ),
        ],
      ),
    );
  }
}