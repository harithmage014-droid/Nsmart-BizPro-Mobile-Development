import 'package:flutter/material.dart';

class PlannerServiceInfo extends StatelessWidget {
  final String serviceNumber;
  final String serviceTitle;
  final String customerName;
  final String phone;
  final String address;
  final String amount;

  const PlannerServiceInfo({
    Key? key,
    required this.serviceNumber,
    required this.serviceTitle,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.amount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          serviceNumber,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          serviceTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 12),
        _buildInfoRow(Icons.person, customerName),
        _buildInfoRow(Icons.phone, phone),
        _buildInfoRow(Icons.location_on, address),
        _buildInfoRow(Icons.attach_money, amount),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}