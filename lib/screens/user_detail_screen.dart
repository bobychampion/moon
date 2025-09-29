import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import '../core/theme/app_theme.dart';
import '../widgets/main_layout.dart';

class UserDetailScreen extends StatefulWidget {
  final Map<String, dynamic> user;
  final String sourceRoute;

  const UserDetailScreen({
    super.key,
    required this.user,
    this.sourceRoute = '/users',
  });

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  bool isInverterActive = true;

  @override
  Widget build(BuildContext context) {
    return ResponsiveMainLayout(
      title: 'User Details',
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Screen-like container with reduced content (40%)
            Container(
              width: 507 * 0.8, // 40% of original width
              height: 1001 * 0.7, // 40% of original height
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with back button and device ID
                    _buildHeader(context),
                    
                    SizedBox(height: 43 * 0.4), // 40% of original spacing
                    
                    // Main content
                    _buildUserDetails(),
                    
                    SizedBox(height: 30 * 0.4), // 40% of original spacing
                    
                    // Battery usage chart
                    _buildBatteryUsageSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        // Back button
        Container(
          width: 30 * 0.7, // 40% of original size
          height: 30 * 0.7, // 40% of original size
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(200),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            iconSize: 20 * 0.4, // 40% of original size
            onPressed: () => Navigator.pop(context),
            icon: const HeroIcon(HeroIcons.arrowLeft),
            constraints: BoxConstraints(
              minWidth: 30 * 0.4,
              minHeight: 30 * 0.4,
            ),
          ),
        ),
        SizedBox(width: 14 * 0.4), // 40% of original spacing
        
        // Device ID
        Text(
          'MSIS-5X5XX',
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 34 * 0.7, // 40% of original font size
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0B0E0C),
          ),
        ),
      ],
    );
  }

  Widget _buildUserDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // User information rows
        _buildInfoRow('User Name:', 'Precious Otoibhili'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Device ID:', 'MSIS-5X5XX'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Email Address:', 'preciousotoibhili@gmail.com'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Phone Number:', '+234 816 867 1927'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildAddressRow('Address:', 'No 8, Ose street, Abesan Estate, Ipaja, Lagos. Nigeria.'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildToggleRow('Activate/Deactivate Inverter'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildStatusRow('Current Status:', 'Online'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('No of times alarm was triggered', '5'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Battery Level', '94%'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Power Generation', '94kwh'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Energy Usage', '32kwh'),
        SizedBox(height: 25 * 0.4), // 40% of original spacing
        _buildInfoRow('Data balance', '10GB'),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.8, // Increased further as requested
            fontWeight: FontWeight.w400,
            color: const Color(0xFF2A2B2B),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.8, // Increased further as requested
            fontWeight: FontWeight.w400,
            color: const Color(0xFF18181B),
          ),
          textAlign: TextAlign.right,
        ),
      ],
    );
  }

  Widget _buildAddressRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.8, // Increased further as requested
            fontWeight: FontWeight.w400,
            color: const Color(0xFF2A2B2B),
          ),
        ),
        SizedBox(width: 86 * 0.4), // 40% of original spacing
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontFamily: 'Product Sans',
              fontSize: 20 * 0.8, // Increased further as requested
              fontWeight: FontWeight.w400,
              color: const Color(0xFF0B0B0E),
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildToggleRow(String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.8, // Increased further as requested
            fontWeight: FontWeight.w400,
            color: const Color(0xFF0B0B0E),
          ),
        ),
        Transform.scale(
          scale: 0.8, // Increased further as requested
          child: Switch(
            value: isInverterActive,
            onChanged: (value) {
              setState(() {
                isInverterActive = value;
              });
            },
            activeColor: const Color(0xFF316AE7),
            activeTrackColor: const Color(0xFF316AE7),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusRow(String label, String status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.8, // Increased further as requested
            fontWeight: FontWeight.w400,
            color: const Color(0xFF000000),
          ),
        ),
        Row(
          children: [
            Container(
              width: 8 * 0.8, // Increased further as requested
              height: 8 * 0.8, // Increased further as requested
              decoration: const BoxDecoration(
                color: Color(0xFF60D669),
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 8 * 0.8), // Increased further as requested
            Text(
              status,
              style: TextStyle(
                fontFamily: 'Product Sans',
                fontSize: 20 * 0.8, // Increased further as requested
                fontWeight: FontWeight.w400,
                color: const Color(0xFF60D669),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBatteryUsageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Battery Usage',
          style: TextStyle(
            fontFamily: 'Product Sans',
            fontSize: 20 * 0.9, // Increased further as requested
            fontWeight: FontWeight.w700,
            color: const Color(0xFF000000),
          ),
        ),
        SizedBox(height: 30 * 0.4), // 40% of original spacing
        SizedBox(
          height: 255 * 0.4, // 40% of original height
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Y-axis labels
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '20kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                  Text(
                    '15kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                  Text(
                    '10kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                  Text(
                    '5kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                  Text(
                    '1kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                  Text(
                    '0kwh',
                    style: TextStyle(
                      fontFamily: 'Product Sans',
                      fontSize: 14 * 0.8, // Increased further as requested
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF000000),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 20 * 0.4), // 40% of original spacing
              
              // Bar chart
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildBar(0.8),
                          _buildBar(0.4),
                          _buildBar(1.0),
                          _buildBar(0.8),
                          _buildBar(0.8),
                          _buildBar(0.8),
                          _buildBar(0.8),
                        ],
                      ),
                    ),
                    SizedBox(height: 10 * 0.4), // 40% of original spacing
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Sun',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Mon',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Tue',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Wed',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Thu',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Fri',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                        Text(
                          'Sat',
                          style: TextStyle(
                            fontFamily: 'Product Sans',
                            fontSize: 14 * 0.8, // Increased further as requested
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF000000),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBar(double height) {
    return Container(
      width: 10 * 0.8, // Increased further as requested
      height: 186 * height * 0.8, // Increased further as requested
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF316AE7), Color(0xFF316AE7)],
        ),
        borderRadius: BorderRadius.circular(40 * 0.8), // Increased further as requested
      ),
    );
  }
}