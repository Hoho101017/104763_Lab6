import 'room_list_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTime? checkInDate;
  DateTime? checkOutDate;

  // Display the selected date in a readable format.
  String formatDate(DateTime? date) {
    if (date == null) {
      return 'Select date';
    }

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  // Show the date picker.
  Future<void> selectDate(bool isCheckIn) async {
    final DateTime today = DateTime.now();

    final DateTime initialDate = isCheckIn
        ? (checkInDate ?? today)
        : (checkOutDate ??
        (checkInDate ?? today).add(const Duration(days: 1)));

    final DateTime firstDate = isCheckIn
        ? today
        : (checkInDate ?? today.add(const Duration(days: 1)));

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime(2030, 12, 31),
      helpText: isCheckIn ? 'Select Check-in Date' : 'Select Check-out Date',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2196F3),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF263238),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        if (isCheckIn) {
          checkInDate = pickedDate;

          // Reset check-out date if it is before or equal to check-in.
          if (checkOutDate == null ||
              !checkOutDate!.isAfter(pickedDate)) {
            checkOutDate = pickedDate.add(const Duration(days: 1));
          }
        } else {
          checkOutDate = pickedDate;
        }
      });
    }
  }

  Widget buildDateSelector({
    required String title,
    required DateTime? date,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E6ED)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: const Color(0xFF2196F3), size: 18),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF607D8B),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                formatDate(date),
                style: const TextStyle(
                  color: Color(0xFF263238),
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(
              Icons.hotel,
              color: Color(0xFF2196F3),
              size: 26,
            ),
            SizedBox(width: 8),
            Text(
              'StayEase',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile page is not included in this UI.'),
                ),
              );
            },
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Color(0xFF263238),
              size: 28,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome section
            const Text(
              'Hello, Guest! 👋',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF607D8B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Find Your Perfect Stay',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Discover comfortable hotels for your next trip.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF78909C),
              ),
            ),

            const SizedBox(height: 22),

            // Hotel banner
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1000',
                    height: 210,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 210,
                        width: double.infinity,
                        color: const Color(0xFFDCEBFA),
                        child: const Icon(
                          Icons.hotel,
                          size: 60,
                          color: Color(0xFF2196F3),
                        ),
                      );
                    },
                  ),
                  Positioned(
                    left: 18,
                    bottom: 18,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Next Getaway',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Relax, recharge and enjoy your stay.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // Featured hotel section
            const Text(
              'Featured Hotel',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=500',
                      width: 105,
                      height: 105,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 105,
                          height: 105,
                          color: const Color(0xFFDCEBFA),
                          child: const Icon(
                            Icons.hotel,
                            color: Color(0xFF2196F3),
                            size: 35,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Grand Blue Hotel',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF263238),
                          ),
                        ),
                        SizedBox(height: 7),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: Color(0xFF78909C),
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Kuala Lumpur, Malaysia',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF78909C),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 17,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '4.8  (120 reviews)',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF607D8B),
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

            const SizedBox(height: 26),

            // Date selection section
            const Text(
              'Plan Your Stay',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                buildDateSelector(
                  title: 'Check-in',
                  date: checkInDate,
                  icon: Icons.calendar_today_outlined,
                  onTap: () => selectDate(true),
                ),
                const SizedBox(width: 12),
                buildDateSelector(
                  title: 'Check-out',
                  date: checkOutDate,
                  icon: Icons.event_available_outlined,
                  onTap: () => selectDate(false),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Search rooms button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (checkInDate == null || checkOutDate == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please select your check-in and check-out dates.'),
                      ),
                    );
                    return;
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RoomListScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.search),
                label: const Text(
                  'Search Rooms',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2196F3),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
