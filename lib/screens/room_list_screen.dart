
import 'package:flutter/material.dart';

class RoomListScreen extends StatefulWidget {
  const RoomListScreen({super.key});

  @override
  State<RoomListScreen> createState() => _RoomListScreenState();
}

class _RoomListScreenState extends State<RoomListScreen> {
  // Slider: Maximum room price
  double maxPrice = 500;

  // Checkbox: Selected facilities
  final List<String> facilities = [
    'Wi-Fi',
    'Breakfast',
    'Parking',
    'Swimming Pool',
  ];

  final Set<String> selectedFacilities = {};

  // Radio Button: Selected room type
  String selectedRoomType = 'All';

  // Expansion Panel: Track expanded room
  final Set<int> expandedRooms = {};

  // Sample room data for UI demonstration
  final List<Map<String, dynamic>> rooms = [
    {
      'name': 'Standard Room',
      'type': 'Standard',
      'price': 120.0,
      'description': 'A comfortable room suitable for solo travellers.',
      'facilities': ['Wi-Fi', 'Parking'],
      'image':
      'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=700',
      'capacity': '2 Guests',
      'size': '25 m²',
    },
    {
      'name': 'Deluxe Room',
      'type': 'Deluxe',
      'price': 250.0,
      'description': 'A spacious room with modern furniture and city views.',
      'facilities': ['Wi-Fi', 'Breakfast', 'Parking'],
      'image':
      'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=700',
      'capacity': '2 Guests',
      'size': '35 m²',
    },
    {
      'name': 'Family Suite',
      'type': 'Suite',
      'price': 450.0,
      'description': 'A large suite designed for families and groups.',
      'facilities': [
        'Wi-Fi',
        'Breakfast',
        'Parking',
        'Swimming Pool',
      ],
      'image':
      'https://images.unsplash.com/photo-1566665797739-1674de7a421a?w=700',
      'capacity': '4 Guests',
      'size': '55 m²',
    },
    {
      'name': 'Executive Suite',
      'type': 'Suite',
      'price': 500.0,
      'description': 'A premium suite with elegant interiors and luxury comfort.',
      'facilities': [
        'Wi-Fi',
        'Breakfast',
        'Swimming Pool',
      ],
      'image':
      'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=700',
      'capacity': '3 Guests',
      'size': '60 m²',
    },
  ];

  // Filter rooms according to selected preferences.
  List<Map<String, dynamic>> get filteredRooms {
    return rooms.where((room) {
      final matchesPrice = room['price'] <= maxPrice;

      final matchesType = selectedRoomType == 'All' ||
          room['type'] == selectedRoomType;

      final roomFacilities = room['facilities'] as List<String>;

      final matchesFacilities = selectedFacilities.every(
            (facility) => roomFacilities.contains(facility),
      );

      return matchesPrice && matchesType && matchesFacilities;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final displayedRooms = filteredRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Available Rooms',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF263238),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF263238),
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page heading
            const Text(
              'Find Your Room',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Choose a room that suits your preferences.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF78909C),
              ),
            ),

            const SizedBox(height: 24),

            // 1. SLIDER
            const Text(
              'Maximum Price',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'RM 100',
                  style: TextStyle(color: Color(0xFF78909C)),
                ),
                Text(
                  'Up to RM ${maxPrice.toInt()}',
                  style: const TextStyle(
                    color: Color(0xFF2196F3),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            Slider(
              value: maxPrice,
              min: 100,
              max: 500,
              divisions: 8,
              activeColor: const Color(0xFF2196F3),
              label: 'RM ${maxPrice.toInt()}',
              onChanged: (value) {
                setState(() {
                  maxPrice = value;
                });
              },
            ),

            const Divider(height: 30),

            // 2. CHECKBOXES
            const Text(
              'Facilities',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 12,
              runSpacing: 0,
              children: facilities.map((facility) {
                return SizedBox(
                  width: 145,
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(
                      facility,
                      style: const TextStyle(fontSize: 14),
                    ),
                    value: selectedFacilities.contains(facility),
                    activeColor: const Color(0xFF2196F3),
                    controlAffinity: ListTileControlAffinity.leading,
                    onChanged: (checked) {
                      setState(() {
                        if (checked == true) {
                          selectedFacilities.add(facility);
                        } else {
                          selectedFacilities.remove(facility);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),

            const Divider(height: 30),

            // 3. RADIO BUTTONS
            const Text(
              'Room Type',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              children: ['All', 'Standard', 'Deluxe', 'Suite'].map((type) {
                return SizedBox(
                  width: 145,
                  child: RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(
                      type,
                      style: const TextStyle(fontSize: 14),
                    ),
                    value: type,
                    groupValue: selectedRoomType,
                    activeColor: const Color(0xFF2196F3),
                    onChanged: (value) {
                      setState(() {
                        selectedRoomType = value!;
                      });
                    },
                  ),
                );
              }).toList(),
            ),

            const Divider(height: 30),

            // ROOM LIST
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Available Rooms',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263238),
                  ),
                ),
                Text(
                  '${displayedRooms.length} rooms found',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF78909C),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),


// 4. EXPANSION PANELS
            if (displayedRooms.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.search_off,
                      size: 45,
                      color: Color(0xFF90A4AE),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'No rooms found.',
                      style: TextStyle(
                        color: Color(0xFF607D8B),
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Try changing your filters.',
                      style: TextStyle(
                        color: Color(0xFF90A4AE),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              )
            else
              ExpansionPanelList.radio(
                elevation: 1,
                expandedHeaderPadding: EdgeInsets.zero,
                children: displayedRooms.map((room) {
                  return ExpansionPanelRadio(
                    value: room['name'],

                    canTapOnHeader: true,

                    headerBuilder: (context, isExpanded) {
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            room['image'],
                            width: 75,
                            height: 75,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 75,
                                height: 75,
                                color: const Color(0xFFDCEBFA),
                                child: const Icon(
                                  Icons.hotel,
                                  color: Color(0xFF2196F3),
                                ),
                              );
                            },
                          ),
                        ),
                        title: Text(
                          room['name'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF263238),
                          ),
                        ),
                        subtitle: Text(
                          'RM ${room['price'].toStringAsFixed(0)} / night',
                          style: const TextStyle(
                            color: Color(0xFF2196F3),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    },

                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room['description'],
                            style: const TextStyle(
                              color: Color(0xFF607D8B),
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Row(
                            children: [
                              const Icon(
                                Icons.people_outline,
                                color: Color(0xFF2196F3),
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(room['capacity']),
                              const SizedBox(width: 20),
                              const Icon(
                                Icons.square_foot,
                                color: Color(0xFF2196F3),
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(room['size']),
                            ],
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Facilities:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF263238),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children:
                            (room['facilities'] as List<String>).map((facility) {
                              return Chip(
                                avatar: const Icon(
                                  Icons.check_circle,
                                  color: Color(0xFF2196F3),
                                  size: 16,
                                ),
                                label: Text(facility),
                                backgroundColor: const Color(0xFFEAF3FE),
                                side: BorderSide.none,
                                labelStyle: const TextStyle(fontSize: 12),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 12),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${room['name']} selected!'),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2196F3),
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Select Room'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
