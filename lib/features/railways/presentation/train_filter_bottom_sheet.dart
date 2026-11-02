import 'package:flutter/material.dart';

class TrainFilterBottomSheet extends StatefulWidget {
  final Map<String, dynamic>? initialFilters;
  final Function(Map<String, dynamic>)? onApply;

  const TrainFilterBottomSheet({
    super.key,
    this.initialFilters,
    this.onApply,
  });

  @override
  State<TrainFilterBottomSheet> createState() =>
      _TrainFilterBottomSheetState();
}

class _TrainFilterBottomSheetState
    extends State<TrainFilterBottomSheet> {
  bool availableOnly = false;
  bool acOnly = false;

  String departureTime = 'Any Time';
  String arrivalTime = 'Any Time';
  String departingFrom = 'Any Station';
  String arrivingAt = 'Any Station';
  String sortBy = 'Departure Time';

  final List<String> timeOptions = [
   // 'Any Time',
    'Early Morning (00-06)',
    'Morning (06-12)',
    'Afternoon (12-18)',
    'Night (18-24)',
  ];

  final List<String> sortOptions = [
    'Departure Time',
    'Arrival Time',
    'Duration',
    'Train Name',
  ];

  final List<String> stationOptions = [
    'Any Station',
    'Source Station',
    'Destination Station',
  ];

  @override
  void initState() {
    super.initState();

    final filters = widget.initialFilters;
    if (filters != null) {
      availableOnly = filters['availableOnly'] ?? false;
      acOnly = filters['acOnly'] ?? false;
      departureTime = filters['departureTime'] ?? 'Any Time';
      arrivalTime = filters['arrivalTime'] ?? 'Any Time';
      departingFrom = filters['departingFrom'] ?? 'Any Station';
      arrivingAt = filters['arrivingAt'] ?? 'Any Station';
      sortBy = filters['sortBy'] ?? 'Departure Time';
    }

   // final filters = widget.initialFilters;

    if (filters != null) {
      availableOnly = filters['availableOnly'] ?? false;
      acOnly = filters['acOnly'] ?? false;

      departureTime =
          filters['departureTime'] ?? 'Any Time';

      arrivalTime =
          filters['arrivalTime'] ?? 'Any Time';

      departingFrom =
          filters['departingFrom'] ?? 'Any Station';

      arrivingAt =
          filters['arrivingAt'] ?? 'Any Station';

      sortBy =
          filters['sortBy'] ?? 'Departure Time';
    }


  }

  void resetFilters() {
    setState(() {
      availableOnly = false;
      acOnly = false;
      departureTime = 'Any Time';
      arrivalTime = 'Any Time';
      departingFrom = 'Any Station';
      arrivingAt = 'Any Station';
      sortBy = 'Departure Time';
    });
  }

  void applyFilters() {
    final filters = <String, dynamic>{
      'availableOnly': availableOnly,
      'acOnly': acOnly,
      'departureTime': departureTime,
      'arrivalTime': arrivalTime,
      'departingFrom': departingFrom,
      'arrivingAt': arrivingAt,
      'sortBy': sortBy,
    };

    widget.onApply?.call(filters);
    Navigator.pop(context, filters);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Train Filters',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

            const Divider(height: 1),

            // Scrollable filters
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  // _sectionTitle('Availability'),
                  //
                  // _switchTile(
                  //   title: 'Available Seats Only',
                  //   subtitle: 'Show trains with available seats',
                  //   value: availableOnly,
                  //   onChanged: (value) {
                  //     setState(() => availableOnly = value);
                  //   },
                  // ),
                  //
                  // const Divider(height: 28),

                  //_sectionTitle('Class'),

                  _switchTile(
                    title: 'AC Only',
                    subtitle: 'Show AC classes only',
                    value: acOnly,
                    onChanged: (value) {
                      setState(() => acOnly = value);
                    },
                  ),

                  const Divider(height: 28),

                  _sectionTitle('Departure Time'),

                  _optionChips(
                    options: timeOptions,
                    selected: departureTime,
                    onSelected: (value) {
                      setState(() {
                        departureTime = value.isEmpty ? 'Any Time' : value;
                      });
                    },
                  ),

                  const SizedBox(height: 24),

                  _sectionTitle('Arrival Time'),

                  _optionChips(
                    options: timeOptions,
                    selected: arrivalTime,
                    onSelected: (value) {
                      setState(() {
                        arrivalTime = value.isEmpty ? 'Any Time' : value;
                      });
                    },
                  ),

                  // const SizedBox(height: 24),
                  //
                  // _sectionTitle('Departing From'),
                  //
                  // _dropdown(
                  //   value: departingFrom,
                  //   options: stationOptions,
                  //   onChanged: (value) {
                  //     setState(() => departingFrom = value);
                  //   },
                  // ),
                  //
                  // const SizedBox(height: 24),
                  //
                  // _sectionTitle('Arriving At'),
                  //
                  // _dropdown(
                  //   value: arrivingAt,
                  //   options: stationOptions,
                  //   onChanged: (value) {
                  //     setState(() => arrivingAt = value);
                  //   },
                  // ),
                  //
                   const SizedBox(height: 24),

                  _sectionTitle('Sort By'),

                  ...sortOptions.map(
                        (option) => RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      title: Text(
                        option,
                        style: const TextStyle(fontSize: 14),
                      ),
                      value: option,
                      groupValue: sortBy,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => sortBy = value);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Bottom buttons
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: resetFilters,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        side: const BorderSide(color: Colors.blue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: applyFilters,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Apply Filters',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12),
      ),
      value: value,
      activeTrackColor: Colors.blue,
      onChanged: onChanged,
    );
  }

  // Widget _optionChips({
  //   required List<String> options,
  //   required String selected,
  //   required ValueChanged<String> onSelected,
  // }) {
  //   return Wrap(
  //     spacing: 8,
  //     runSpacing: 8,
  //     children: options.map((option) {
  //       final isSelected = selected == option;
  //
  //       return ChoiceChip(
  //         label: Text(
  //           option,
  //           style: TextStyle(
  //             fontSize: 12,
  //             color: isSelected ? Colors.white : Colors.black87,
  //           ),
  //         ),
  //         selected: isSelected,
  //         selectedColor: Colors.blue,
  //         backgroundColor: Colors.grey.shade100,
  //         onSelected: (_) => onSelected(option),
  //       );
  //     }).toList(),
  //   );
  // }



  Widget _optionChips({
    required List<String> options,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        mainAxisExtent: 42,
      ),
      itemBuilder: (context, index) {
        final option = options[index];
        final isSelected = selected == option;


        return SizedBox.expand(
          child: ChoiceChip(
            label: SizedBox(
              width: double.infinity,
              child: Text(
                option,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ),
            selected: isSelected,
            selectedColor: Colors.blue,
            backgroundColor: Colors.grey.shade100,
              onSelected: (value) {
                if (isSelected) {
                  onSelected(''); // Deselect
                } else {
                  onSelected(option); // Select
                }
              },
          ),
        );;
      },
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      items: options.map((option) {
        return DropdownMenuItem<String>(
          value: option,
          child: Text(
            option,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
    );
  }
}
