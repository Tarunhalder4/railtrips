import 'package:flutter/material.dart';
import 'package:makeyourtripapp/core/storage/shared_pref.dart';
import 'package:makeyourtripapp/features/profile/data/passenger_model.dart';

/// Simple holder for a passenger name split into first and last parts.
class SplitPassengerName {
  final String firstName;
  final String lastName;

  const SplitPassengerName(this.firstName, this.lastName);
}

/// Splits a full name string into first and last name using the last space.
SplitPassengerName splitPassengerFullName(String fullName) {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty || (parts.length == 1 && parts.first.isEmpty)) {
    return const SplitPassengerName('', '');
  }
  if (parts.length == 1) {
    return SplitPassengerName(parts.first, '');
  }
  return SplitPassengerName(
    parts.sublist(0, parts.length - 1).join(' '),
    parts.last,
  );
}

/// Resolves a [PassengerModel] into first and last names, using the stored
/// [PassengerModel.lastName] when available and falling back to splitting
/// [PassengerModel.fullName] for older saved entries.
SplitPassengerName resolvePassengerName(PassengerModel passenger) {
  if (passenger.lastName.trim().isNotEmpty) {
    return SplitPassengerName(
      passenger.fullName.trim(),
      passenger.lastName.trim(),
    );
  }
  return splitPassengerFullName(passenger.fullName);
}

/// Parses a `DD/MM/YYYY` date string into a [DateTime], or returns null.
DateTime? parsePassengerDob(String dob) {
  final parts = dob.trim().split('/');
  if (parts.length != 3) return null;
  final day = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);
  if (day == null || month == null || year == null) return null;
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  return DateTime(year, month, day);
}

/// Reusable compact button used on passenger/guest forms to open the saved
/// passenger picker dialog.
class SavedPassengerPickerButton extends StatelessWidget {
  final ValueChanged<PassengerModel> onSelected;
  final Color? accentColor;
  final String label;
  final bool expanded;

  const SavedPassengerPickerButton({
    super.key,
    required this.onSelected,
    this.accentColor,
    this.label = 'Saved',
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = accentColor ?? Theme.of(context).primaryColor;
    final button = OutlinedButton.icon(
      onPressed: () async {
        final selected = await showSavedPassengerDialog(
          context,
          accentColor: color,
        );
        if (selected != null) {
          onSelected(selected);
        }
      },
      icon: Icon(Icons.people_outline, size: 18, color: color),
      label: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color),
        padding: EdgeInsets.symmetric(
          horizontal: expanded ? 16 : 10,
          vertical: expanded ? 12 : 6,
        ),
        minimumSize: expanded ? const Size(double.infinity, 44) : Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );

    if (expanded) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}

/// Opens a dialog listing passengers loaded from [SharedPref.getPassengerData]
/// and returns the chosen [PassengerModel], or null if dismissed.
Future<PassengerModel?> showSavedPassengerDialog(
  BuildContext context, {
  Color? accentColor,
}) {
  final primary = accentColor ?? Theme.of(context).primaryColor;

  return showDialog<PassengerModel>(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Icon(Icons.people_alt_outlined, color: primary, size: 22),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Select Saved Passenger',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(dialogContext).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 12),

              // Body
              FutureBuilder<List<PassengerModel>>(
                future: SharedPref.getPassengerData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: CircularProgressIndicator(color: primary),
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'Failed to load saved passengers.',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    );
                  }

                  final passengers = snapshot.data ?? [];
                  if (passengers.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.person_off_outlined,
                              size: 48,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'No saved passengers found',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Add passengers from My Account to reuse them here.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.5,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: passengers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final passenger = passengers[index];
                        final subtitleParts = <String>[
                          if ((passenger.gender ?? '').trim().isNotEmpty)
                            passenger.gender!.trim(),
                          if (passenger.age.trim().isNotEmpty)
                            'Age: ${passenger.age.trim()}',
                          if (passenger.mobileNumber.trim().isNotEmpty)
                            passenger.mobileNumber.trim(),
                          if (passenger.dateOfBirth.trim().isNotEmpty)
                            'DOB: ${passenger.dateOfBirth.trim()}',
                          if (passenger.passportNumber.trim().isNotEmpty)
                            'Passport: ${passenger.passportNumber.trim()}',
                        ];

                        final displayName = passenger.displayName;
                        final initial = displayName.isNotEmpty
                            ? displayName[0].toUpperCase()
                            : '?';

                        return Material(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () =>
                                Navigator.of(dialogContext).pop(passenger),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor:
                                        primary.withValues(alpha: 0.12),
                                    child: Text(
                                      initial,
                                      style: TextStyle(
                                        color: primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          displayName.isNotEmpty
                                              ? displayName
                                              : 'Unnamed Passenger',
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        if (subtitleParts.isNotEmpty) ...[
                                          const SizedBox(height: 2),
                                          Text(
                                            subtitleParts.join(' • '),
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Add',
                                    style: TextStyle(
                                      color: primary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(
                    'Close',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
