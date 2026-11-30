import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/network/flight_api.dart';
import '../../../../core/storage/shared_pref.dart';
import '../../data/models/ResponseModel/response_model.dart';

class AirportSearchScreen extends StatefulWidget {
  /// `true` = user is selecting **FROM** (departure). `false` = selecting **TO** (arrival).
  final bool isDeparture;

  /// Shown in the **non-editable** row: opposite airport side
  /// (FROM flow → show arrival city; TO flow → show departure city).
  final String otherAirportDisplayText;

  /// Initial text in the active search field (current selection for that side).
  final String? initialActiveFieldText;

  const AirportSearchScreen({
    Key? key,
    required this.isDeparture,
    this.otherAirportDisplayText = '',
    this.initialActiveFieldText,
  }) : super(key: key);

  @override
  _AirportSearchScreenState createState() => _AirportSearchScreenState();
}

class _AirportSearchScreenState extends State<AirportSearchScreen> {
  static const String _kRecentAirportsKey = 'flight_recent_airport_searches_v1';
  static const int _kMaxRecentAirports = 10;

  final TextEditingController _controller = TextEditingController();
  List<Airport> _recentAirports = [];

  Airport airport = Airport(
      airportCode: '',
      airportName: '',
      terminal: '',
      cityCode: '',
      cityName: '',
      countryCode: '',
      countryName: '');

  final RxList<Airport> _filteredAirports = <Airport>[].obs;

  InputDecoration _fieldDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade100,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: Colors.grey.shade400),
      ),
    );
  }

  Widget _readOnlyAirportRow({
    required String hint,
    required IconData icon,
    required String text,
  }) {
    final display = text.trim().isEmpty ? '—' : text.trim();
    return InputDecorator(
      decoration: _fieldDecoration(hint, icon),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          display,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _searchAirportRow({
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: _controller,
      onChanged: _filterAirports,
      autofocus: true,
      decoration: _fieldDecoration(hint, icon),
    );
  }

  Future<void> _loadRecentFromStorage() async {
    final raw = await SharedPref.getDataString(_kRecentAirportsKey);
    if (raw == null || raw.trim().isEmpty) return;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final list = <Airport>[];
      for (final e in decoded) {
        if (e is Map<String, dynamic>) {
          list.add(Airport.fromJson(e));
        } else if (e is Map) {
          list.add(Airport.fromJson(Map<String, dynamic>.from(e)));
        }
      }
      if (!mounted) return;
      setState(() {
        _recentAirports = list;
      });
    } catch (_) {}
  }

  Future<void> _recordRecentSearch(Airport a) async {
    final code = (a.airportCode ?? '').trim();
    if (code.isEmpty) return;

    _recentAirports.removeWhere((x) => (x.airportCode ?? '').trim() == code);
    _recentAirports.insert(
      0,
      Airport(
        airportCode: a.airportCode,
        airportName: a.airportName ?? '',
        terminal: a.terminal ?? '',
        cityCode: a.cityCode ?? '',
        cityName: a.cityName ?? '',
        countryCode: a.countryCode ?? '',
        countryName: a.countryName ?? '',
      ),
    );
    if (_recentAirports.length > _kMaxRecentAirports) {
      _recentAirports =
          _recentAirports.sublist(0, _kMaxRecentAirports);
    }

    try {
      await SharedPref.saveDataInString(
        _kRecentAirportsKey,
        jsonEncode(_recentAirports.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}

    if (mounted) setState(() {});
  }

  Future<void> _selectAirportAndPop(Airport selected) async {
    await _recordRecentSearch(selected);
    airport.airportCode = selected.airportCode;
    airport.airportName = selected.airportName;
    airport.cityName = selected.cityName;
    airport.countryName = selected.countryName;
    airport.terminal = selected.terminal ?? '';
    airport.cityCode = selected.cityCode ?? '';
    airport.countryCode = selected.countryCode ?? '';
    print("tarun ${airport.cityName}");
    Get.back(result: airport);
  }

  @override
  void initState() {
    super.initState();
    _loadRecentFromStorage();
    final initial = widget.initialActiveFieldText?.trim() ?? '';
    if (initial.isNotEmpty) {
      _controller.text = initial;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _filterAirports(initial);
      });
    }
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _filterAirports(String query) async {
    if (query.trim().isEmpty) {
      _filteredAirports.clear();
      _filteredAirports.refresh();
      return;
    }
    await Future.delayed(const Duration(milliseconds: 200));
    final List<Airport> list = await FlightApi.getAirport(query);
    _filteredAirports
      ..clear()
      ..addAll(list);
    _filteredAirports.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final bool showSuggestions = _controller.text.trim().isEmpty;
    final visaFreeDestinations = [
      Airport(
        airportCode: 'MNL',
        airportName: "Ninoy Aquino Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Manila',
        countryCode: '',
        countryName: 'Philippines',
      ),
      Airport(
        airportCode: 'MLE',
        airportName: "Male Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Male',
        countryCode: '',
        countryName: 'Maldives',
      ),
      Airport(
        airportCode: 'KUL',
        airportName: 'Kuala Lum Intl.',
        terminal: '',
        cityCode: '',
        cityName: 'Kualalumpur',
        countryCode: '',
        countryName: 'Malaysia',
      ),
      Airport(
        airportCode: 'CMB',
        airportName: 'Katunayake',
        terminal: '',
        cityCode: '',
        cityName: 'Colombo',
        countryCode: '',
        countryName: 'Sri Lanka',
      ),
      Airport(
        airportCode: 'MRU',
        airportName: 'Sir Seewoosagur',
        terminal: '',
        cityCode: '',
        cityName: 'Mauritius',
        countryCode: '',
        countryName: 'Mauritius',
      ),
      Airport(
        airportCode: 'HKG',
        airportName: "Hong Kong Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Hong Kong',
        countryCode: '',
        countryName: 'Hong Kong',
      ),
      Airport(
        airportCode: 'PBH',
        airportName: 'Paro',
        terminal: '',
        cityCode: '',
        cityName: 'Paro',
        countryCode: '',
        countryName: 'Bhutan',
      ),
      Airport(
        airportCode: 'SEZ',
        airportName: "Seychelles Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Mahe Island',
        countryCode: '',
        countryName: 'Seychelles',
      ),
      Airport(
        airportCode: 'NAN',
        airportName: "Nadi Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Nadi',
        countryCode: '',
        countryName: 'Fiji Islands',
      ),
    ];
    final eVisaDestinations = [
      Airport(
        airportCode: 'DPS',
        airportName: 'Ngurah Rai',
        terminal: '',
        cityCode: '',
        cityName: 'Denpasar Bali',
        countryCode: '',
        countryName: 'Indonesia',
      ),
      Airport(
        airportCode: 'SGN',
        airportName: 'Ho Chi Minh',
        terminal: '',
        cityCode: '',
        cityName: 'Ho Chi Minh City',
        countryCode: '',
        countryName: 'Vietnam',
      ),
      Airport(
        airportCode: 'HND',
        airportName: 'Haneda',
        terminal: '',
        cityCode: '',
        cityName: 'Tokyo',
        countryCode: '',
        countryName: 'Japan',
      ),
      Airport(
        airportCode: 'REP',
        airportName: 'Siem Reap',
        terminal: '',
        cityCode: '',
        cityName: 'Siem Reap',
        countryCode: '',
        countryName: 'Cambodia',
      ),
      Airport(
        airportCode: 'TBS',
        airportName: 'Novo Alexeyevka',
        terminal: '',
        cityCode: '',
        cityName: 'Tbilisi',
        countryCode: '',
        countryName: 'Georgia',
      ),
    ];
    final popularSearches = [
      Airport(
        airportCode: 'DEL',
        airportName: 'Indira Gandhi Airport',
        terminal: '',
        cityCode: '',
        cityName: 'Delhi',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'BOM',
        airportName: 'Chhatrapati Shivaji International Airport',
        terminal: '',
        cityCode: '',
        cityName: 'Mumbai',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'MAA',
        airportName: 'Chennai',
        terminal: '',
        cityCode: '',
        cityName: 'Chennai',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'CCU',
        airportName: 'Calcutta',
        terminal: '',
        cityCode: '',
        cityName: 'Kolkata',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'GOI',
        airportName: 'Dabolim',
        terminal: '',
        cityCode: '',
        cityName: 'Goa',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'HYD',
        airportName: 'Shamsabad International Airport',
        terminal: '',
        cityCode: '',
        cityName: 'Hyderabad',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'DWC',
        airportName: 'Al Maktoum',
        terminal: '',
        cityCode: '',
        cityName: 'Dubai',
        countryCode: '',
        countryName: 'United Arab Emirates',
      ),
      Airport(
        airportCode: 'BLR',
        airportName: 'Bengaluru Intl',
        terminal: '',
        cityCode: '',
        cityName: 'Bangalore',
        countryCode: '',
        countryName: 'India',
      ),
      Airport(
        airportCode: 'BKK',
        airportName: "Bangkok Int'l",
        terminal: '',
        cityCode: '',
        cityName: 'Bangkok',
        countryCode: '',
        countryName: 'Thailand',
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 0, left: 16, right: 16, bottom: 16),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Get.back(),
                  ),
                  const Expanded(
                    child: Text(
                      'Search airport',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // FROM row
              widget.isDeparture
                  ? _searchAirportRow(
                      hint: 'FROM',
                      icon: Icons.flight_takeoff,
                    )
                  : _readOnlyAirportRow(
                      hint: 'FROM',
                      icon: Icons.flight_takeoff,
                      text: widget.otherAirportDisplayText,
                    ),
              const SizedBox(height: 12),
              // TO row
              widget.isDeparture
                  ? _readOnlyAirportRow(
                      hint: 'TO',
                      icon: Icons.flight_land,
                      text: widget.otherAirportDisplayText,
                    )
                  : _searchAirportRow(
                      hint: 'TO',
                      icon: Icons.flight_land,
                    ),
              const SizedBox(height: 12),
              if (showSuggestions)
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'RECENT SEARCHES',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (_recentAirports.isEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              'No recent searches yet',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                          )
                        else
                          ..._recentAirports.map((recent) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: InkWell(
                                onTap: () => _selectAirportAndPop(recent),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border:
                                        Border.all(color: Colors.grey.shade200),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color: Colors.grey.shade300),
                                        ),
                                        child: Text(
                                          recent.airportCode ?? '',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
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
                                              recent.cityName ?? '',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              recent.airportName ?? '',
                                              style: TextStyle(
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        const SizedBox(height: 18),
                        const Text(
                          'Visa-Free/Visa-on-Arrival Destinations',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: visaFreeDestinations
                              .map((item) => _DestinationChip(
                                    label: item.cityName ?? '',
                                    onTap: () => _selectAirportAndPop(item),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'E-Visa Destinations',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: eVisaDestinations
                              .map((item) => _DestinationChip(
                                    label: item.cityName ?? '',
                                    onTap: () => _selectAirportAndPop(item),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Popular Searches',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: popularSearches
                              .map((item) => _DestinationChip(
                                    label: item.cityName ?? '',
                                    onTap: () => _selectAirportAndPop(item),
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                )
              else
                Expanded(
                  child: Obx(() {
                    return ListView.builder(
                      itemCount: _filteredAirports.length,
                      itemBuilder: (context, index) {
                        final airportTemp = _filteredAirports[index];
                        return ListTile(
                          leading: const Icon(Icons.flight),
                          title: Text(airportTemp.airportCode ?? ''),
                          subtitle: Text(airportTemp.airportName ?? ''),
                          onTap: () => _selectAirportAndPop(airportTemp),
                        );
                      },
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DestinationChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
