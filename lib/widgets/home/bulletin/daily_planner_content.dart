import 'package:flutter/material.dart';
import 'planner_date_card.dart';
import 'planner_service_info.dart';

class DailyPlannerContent extends StatelessWidget {
  const DailyPlannerContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PlannerDateCard(
            day: 'Thu',
            date: '04',
            month: 'December',
            status: 'SCHEDULED',
            time: '10:00a - 12:00p',
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: PlannerServiceInfo(
              serviceNumber: 'SERVICE-00771:',
              serviceTitle: 'Essential Security System',
              customerName: 'Shelley & Herbert Manigault',
              phone: '(251) 666-7961',
              address: '1701 Pine Forest Court\nMobile, AL 36609',
              amount: '0.00',
            ),
          ),
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 20,
            child: Icon(Icons.person, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}