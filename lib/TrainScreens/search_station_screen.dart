import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:makeyourtripapp/NetWork/ApiCalling/train_api.dart';
import 'package:makeyourtripapp/Model/TrainModel/train_station.dart';
import 'package:makeyourtripapp/Utils/shared_pref.dart';

// class SearchStationScreen extends StatefulWidget {
//   /// true  = user is selecting FROM station
//   /// false = user is selecting TO station
//   // final bool isDeparture;
//
//   /// Opposite station/city display
//   final String otherStationDisplayText;
//
//   /// Existing selected station text
//   final String? initialActiveFieldText;
//
//   const SearchStationScreen({
//     Key? key,
//     // required this.isDeparture,
//     this.otherStationDisplayText = '',
//     this.initialActiveFieldText,
//   }) : super(key: key);
//
//   @override
//   State<SearchStationScreen> createState() => _TrainSearchScreenState();
// }
//
// class _TrainSearchScreenState extends State<SearchStationScreen> {
//   static const String _kRecentStationsKey = 'train_recent_station_search';
//
//   static const int _kMaxRecentStations = 10;
//   TextEditingController _controller = TextEditingController();
//
//   final RxList<TrainStation> _filteredStations = <TrainStation>[].obs;
//   final RxBool isLoading = true.obs;
//
//   List<TrainStation> _recentStations = [];
//
//   TrainStation station = TrainStation(code: "", name: "");
//
//   InputDecoration _fieldDecoration(
//     String hint,
//     IconData icon,
//   ) {
//     return InputDecoration(
//       hintText: hint,
//       prefixIcon: Icon(icon),
//       filled: true,
//       fillColor: Colors.grey.shade100,
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(
//           color: Colors.grey.shade300,
//         ),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12),
//         borderSide: BorderSide(
//           color: Colors.grey.shade400,
//         ),
//       ),
//     );
//   }
//
//   // Widget _readOnlyStationRow({
//   //   required String hint,
//   //   required IconData icon,
//   //   required String text,
//   // }) {
//   //   final display = text.trim().isEmpty ? '—' : text.trim();
//   //
//   //   return InputDecorator(
//   //     decoration: _fieldDecoration(hint, icon),
//   //     child: Padding(
//   //       padding: const EdgeInsets.symmetric(vertical: 4),
//   //       child: Text(
//   //         display,
//   //         style: const TextStyle(
//   //           fontSize: 16,
//   //           fontWeight: FontWeight.w500,
//   //         ),
//   //       ),
//   //     ),
//   //   );
//   // }
//
//   Widget _searchStationRow({
//     required String hint,
//     required IconData icon,
//   }) {
//     return TextField(
//       controller: _controller,
//       onChanged: (query) => _filterStations(query, isLoading),
//       autofocus: true,
//       decoration: _fieldDecoration(
//         hint,
//         icon,
//       ),
//     );
//   }
//
//   Future<void> _loadRecentFromStorage() async {
//     final raw = await SharedPref.getDataString(
//       _kRecentStationsKey,
//     );
//
//     if (raw == null || raw.trim().isEmpty) {
//       return;
//     }
//
//     try {
//       final decoded = jsonDecode(raw) as List<dynamic>;
//
//       final list = <TrainStation>[];
//
//       for (final item in decoded) {
//         if (item is Map<String, dynamic>) {
//           list.add(
//             TrainStation.fromJson(item),
//           );
//         } else if (item is Map) {
//           list.add(
//             TrainStation.fromJson(
//               Map<String, dynamic>.from(item),
//             ),
//           );
//         }
//       }
//
//       if (!mounted) return;
//
//       setState(() {
//         _recentStations = list;
//       });
//     } catch (_) {
//       // Ignore invalid local storage data.
//     }
//   }
//
//   Future<void> _recordRecentSearch(
//     TrainStation selected,
//   ) async {
//     final code = (selected.code ?? '').trim();
//
//     if (code.isEmpty) {
//       return;
//     }
//
//     // Remove duplicate station
//     _recentStations.removeWhere(
//       (item) => (item.code ?? '').trim() == code,
//     );
//
//     // Add latest search at top
//     _recentStations.insert(
//       0,
//       TrainStation(
//         code: selected.code,
//         name: selected.name,
//       ),
//     );
//
//     // Keep maximum 10
//     if (_recentStations.length > _kMaxRecentStations) {
//       _recentStations = _recentStations.sublist(
//         0,
//         _kMaxRecentStations,
//       );
//     }
//
//     try {
//       await SharedPref.saveDataInString(
//         _kRecentStationsKey,
//         jsonEncode(
//           _recentStations.map((e) => e.toJson()).toList(),
//         ),
//       );
//     } catch (_) {}
//
//     if (mounted) {
//       setState(() {});
//     }
//   }
//
//   Future<void> _selectStationAndPop(
//     TrainStation selected,
//   ) async {
//     await _recordRecentSearch(selected);
//
//     station.code = selected.code;
//
//     station.name = selected.name;
//
//     Get.back(
//       result: station,
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     _loadRecentFromStorage();
//
//     final initial = widget.initialActiveFieldText?.trim() ?? '';
//
//     if (initial.isNotEmpty) {
//       _controller.text = initial;
//
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (mounted) {
//           _filterStations(initial, isLoading);
//         }
//       });
//     }
//
//     _controller.addListener(() {
//       if (mounted) {
//         setState(() {});
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _filterStations(String query, RxBool isLoading) async {
//     final search = query.trim();
//
//     if (search.isEmpty) {
//       _filteredStations.clear();
//       _filteredStations.refresh();
//       return;
//     }
//
//     isLoading.value = true;
//     // Small debounce
//     await Future.delayed(
//       const Duration(milliseconds: 300),
//     );
//
//     // TODO:
//     // Apne actual TrainApi method ke according
//     // is method ko change karein.
//     final List<TrainStation> list = await TrainApi.getStation(search);
//
//     _filteredStations
//       ..clear()
//       ..addAll(list);
//
//     _filteredStations.refresh();
//
//     isLoading.value = false;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final bool showSuggestions = _controller.text.trim().isEmpty;
//
//     final popularStations = [
//       TrainStation(code: "NDLS", name: "New Delhi"),
//       TrainStation(code: "DLE", name: "Delhi"),
//       TrainStation(code: "DEC", name: "Delhi Cantt"),
//       TrainStation(code: "MMCT", name: "Mumbai Central"),
//       TrainStation(code: "BCL", name: "Mumbai Central Local"),
//       TrainStation(code: "PNVL", name: "Navi-Mumbai"),
//       TrainStation(code: "KOAA", name: "Kolkata"),
//     ];
//
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.only(
//             top: 0,
//             left: 16,
//             right: 16,
//             bottom: 16,
//           ),
//           child: Column(
//             children: [
//               // HEADER
//               Row(
//                 children: [
//                   IconButton(
//                     icon: const Icon(
//                       Icons.arrow_back,
//                     ),
//                     onPressed: () => Get.back(),
//                   ),
//                   const Expanded(
//                     child: Text(
//                       'Search railway station',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 8),
//
//               // FROM
//               // widget.isDeparture
//               //     ?
//               _searchStationRow(
//                 hint: 'Search for a station/city',
//                 icon: Icons.train,
//               ),
//               //     : _readOnlyStationRow(
//               //   hint: 'FROM',
//               //   icon:
//               //   Icons.train,
//               //   text: widget
//               //       .otherStationDisplayText,
//               // ),
//
//               const SizedBox(height: 12),
//
//               // // TO
//               // widget.isDeparture
//               //     ? _readOnlyStationRow(
//               //   hint: 'TO',
//               //   icon:
//               //   Icons.train,
//               //   text: widget
//               //       .otherStationDisplayText,
//               // )
//               //     : _searchStationRow(
//               //   hint: 'TO',
//               //   icon:
//               //   Icons.train,
//               // ),
//               //
//               // const SizedBox(height: 12),
//
//               // SUGGESTIONS
//               if (showSuggestions)
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: SizedBox(
//                       width: double.infinity,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // RECENT
//                           const Text(
//                             'RECENT SEARCHES',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black87,
//                             ),
//                           ),
//
//                           const SizedBox(
//                             height: 12,
//                           ),
//
//                           if (_recentStations.isEmpty)
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 bottom: 8,
//                               ),
//                               child: Text(
//                                 'No recent searches yet',
//                                 style: TextStyle(
//                                   color: Colors.grey.shade600,
//                                   fontSize: 14,
//                                 ),
//                               ),
//                             )
//                           else
//                             ..._recentStations.map(
//                               (recent) {
//                                 return Padding(
//                                   padding: const EdgeInsets.only(
//                                     bottom: 8,
//                                   ),
//                                   child: _StationChip(
//                                       station: recent,
//                                       onTap: () => _selectStationAndPop(
//                                             recent,
//                                           )),
//                                 );
//                               },
//                             ),
//
//                           const SizedBox(
//                             height: 18,
//                           ),
//
//                           // POPULAR
//                           const Text(
//                             'Popular Railway Stations',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black87,
//                             ),
//                           ),
//
//                           const SizedBox(
//                             height: 10,
//                           ),
//
//                           Wrap(
//                             spacing: 10,
//                             runSpacing: 10,
//                             children: popularStations
//                                 .map(
//                                   (item) => _StationChip(
//                                     station: item,
//                                     onTap: () => _selectStationAndPop(
//                                       item,
//                                     ),
//                                   ),
//                                 )
//                                 .toList(),
//                           ),
//
//                           const SizedBox(
//                             height: 24,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 )
//               else
//                 // SEARCH RESULTS
//                 Expanded(
//                   child: Obx(
//                     () {
//                       if (isLoading.value) {
//                         return const Center(child: CircularProgressIndicator());
//                       }
//
//                       if (_filteredStations.isEmpty) {
//                         return const Center(
//                           child: Text(
//                             'No stations found',
//                           ),
//                         );
//                       }
//
//                       return ListView.builder(
//                         itemCount: _filteredStations.length,
//                         itemBuilder: (context, index) {
//                           final station = _filteredStations[index];
//
//                           return ListTile(
//                             leading: const Icon(
//                               Icons.train,
//                             ),
//                             title: Text(
//                               station.code ?? '',
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             subtitle: Text(
//                               '${station.name ?? ''}'
//                               '${(station.name ?? '').isNotEmpty ? ' • ${station.name}' : ''}',
//                             ),
//                             trailing: const Icon(
//                               Icons.chevron_right,
//                             ),
//                             onTap: () => _selectStationAndPop(
//                               station,
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class SearchStationScreen extends StatelessWidget {
  final String otherStationDisplayText;
  final String? initialActiveFieldText;

  SearchStationScreen({
    super.key,
    this.otherStationDisplayText = '',
    this.initialActiveFieldText,
  });

  late final SearchStationController controller = Get.put(
    SearchStationController(
      initialText: initialActiveFieldText,
    ),
  );

  InputDecoration fieldDecoration(
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade100,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.blue.shade400,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final popularStations = [
      TrainStation(code: 'NDLS', name: 'New Delhi'),
      TrainStation(code: 'DLI', name: 'Delhi'),
      TrainStation(code: 'DEC', name: 'Delhi Cantt'),
      TrainStation(code: 'MMCT', name: 'Mumbai Central'),
      TrainStation(code: 'BCL', name: 'Mumbai Central Local'),
      TrainStation(code: 'PNVL', name: 'Navi-Mumbai'),
      TrainStation(code: 'KOAA', name: 'Kolkata'),
    ];

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  IconButton(
                    onPressed: Get.back,
                    icon: const Icon(Icons.close),
                  ),
                  const Expanded(
                    child: Text(
                      'Search railway station',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Search field
              TextField(
                controller: controller.searchController,
                autofocus: true,
                onChanged: controller.filterStations,
                decoration: fieldDecoration(
                  'Search for a station/city',
                  Icons.train,
                ),
              ),

              const SizedBox(height: 12),

              // Recent / Popular / Search results
              Expanded(
                child: Obx(() {
                  if (controller.queryText.value.trim().isEmpty) {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'RECENT SEARCHES',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (controller.recentStations.isEmpty)
                            Text(
                              'No recent searches yet',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                              ),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: controller.recentStations
                                  .map(
                                    (station) => stationChip(
                                      station,
                                      () => controller.selectStation(
                                        station,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          const SizedBox(height: 20),
                          const Text(
                            'Popular Railway Stations',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: popularStations
                                .map(
                                  (station) => stationChip(
                                    station,
                                    () => controller.selectStation(
                                      station,
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    );
                  }

                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.filteredStations.isEmpty) {
                    return const Center(
                      child: Text('No stations found'),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.filteredStations.length,
                    itemBuilder: (context, index) {
                      final station = controller.filteredStations[index];

                      return ListTile(
                        leading: const Icon(Icons.train),
                        title: Text(
                          station.code ?? '',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(station.name ?? ''),
                        trailing: const Icon(
                          Icons.chevron_right,
                        ),
                        onTap: () => controller.selectStation(station),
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

  Widget stationChip(
    TrainStation station,
    VoidCallback onTap,
  ) {
    return ActionChip(
      avatar: const Icon(
        Icons.train,
        size: 16,
      ),
      label: Text(
        '${station.name ?? ''} (${station.code ?? ''})',
      ),
      onPressed: onTap,
    );
  }
}

class _StationChip extends StatelessWidget {
  final TrainStation station;
  final VoidCallback onTap;

  const _StationChip({
    required this.station,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),
          child: Container(
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  child: Icon(
                    Icons.train,
                    size: 30,
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        station.name ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(
                        height: 2,
                      ),
                      Text(
                        station.code ?? '',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  color: Colors.grey,
                ),
              ],
            ),
          )),
    );
  }
}

class SearchStationController extends GetxController {
  static const String recentStationsKey = 'train_recent_station_search';

  static const int maxRecentStations = 10;

  final TextEditingController searchController = TextEditingController();

  final RxList<TrainStation> filteredStations = <TrainStation>[].obs;

  final RxList<TrainStation> recentStations = <TrainStation>[].obs;

  final RxBool isLoading = false.obs;
  final RxString queryText = ''.obs;

  SearchStationController({String? initialText}) {
    final initial = initialText?.trim() ?? '';

    searchController.text = initial;
    queryText.value = initial;
  }

  @override
  void onInit() {
    super.onInit();

    loadRecentStations();

    if (queryText.value.isNotEmpty) {
      filterStations(queryText.value);
    }
  }

  Future<void> loadRecentStations() async {
    try {
      final raw = await SharedPref.getDataString(
        recentStationsKey,
      );

      if (raw == null || raw.trim().isEmpty) return;

      final decoded = jsonDecode(raw) as List<dynamic>;

      recentStations.assignAll(
        decoded.map(
          (item) => TrainStation.fromJson(
            Map<String, dynamic>.from(item as Map),
          ),
        ),
      );
    } catch (e) {
      debugPrint('Recent stations error: $e');
    }
  }

  Future<void> filterStations(String query) async {
    queryText.value = query;

    final search = query.trim();

    if (search.isEmpty) {
      filteredStations.clear();
      isLoading.value = false;
      return;
    }

    isLoading.value = true;

    // Chhota debounce
    await Future.delayed(
      const Duration(milliseconds: 300),
    );

    // Purani search ka result ignore karo
    if (search != queryText.value.trim()) return;

    try {
      final result = await TrainApi.getStation(search);

      // API response aane tak query badal gayi ho
      if (search != queryText.value.trim()) return;

      filteredStations.assignAll(result);
    } catch (e) {
      filteredStations.clear();
      debugPrint('Station search error: $e');
    } finally {
      if (search == queryText.value.trim()) {
        isLoading.value = false;
      }
    }
  }

  Future<void> recordRecentStation(
    TrainStation selected,
  ) async {
    final code = (selected.code ?? '').trim();

    if (code.isEmpty) return;

    recentStations.removeWhere(
      (item) => (item.code ?? '').trim() == code,
    );

    recentStations.insert(
      0,
      TrainStation(
        code: selected.code,
        name: selected.name,
      ),
    );

    if (recentStations.length > maxRecentStations) {
      recentStations.removeRange(
        maxRecentStations,
        recentStations.length,
      );
    }

    try {
      await SharedPref.saveDataInString(
        recentStationsKey,
        jsonEncode(
          recentStations.map((e) => e.toJson()).toList(),
        ),
      );
    } catch (e) {
      debugPrint('Save recent station error: $e');
    }
  }

  Future<void> selectStation(TrainStation selected) async {
    await recordRecentStation(selected);

    Get.back(result: selected);
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
