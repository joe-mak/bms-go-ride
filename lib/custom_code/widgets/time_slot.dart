// Automatic FlutterFlow imports
import "package:u_i_library_3c2hbt/backend/schema/structs/index.dart"
    as u_i_library_3c2hbt_data_schema;
import "package:u_i_library_3c2hbt/backend/schema/enums/enums.dart"
    as u_i_library_3c2hbt_enums;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class TimeSlot extends StatefulWidget {
  const TimeSlot({
    super.key,
    this.width,
    this.height,
    this.isSelecting,
  });

  final double? width;
  final double? height;
  final Future Function(bool? isSelecting)? isSelecting;

  @override
  State<TimeSlot> createState() => _TimeSlotState();
}

class _TimeSlotState extends State<TimeSlot> {
  int? selectedStartIndex;
  int? selectedEndIndex;
  int? pressedIndex;

  late List<DateTime> slotTimes;
  late List<String> slotLabels;

  @override
  void initState() {
    super.initState();
    _generateSlots();
  }

  void _generateSlots() {
    slotTimes = [];
    slotLabels = [];

    DateTime start = DateTime(2020, 1, 1, 8, 0);

    for (int i = 0; i < 21; i++) {
      DateTime end = start.add(const Duration(minutes: 30));
      slotTimes.add(start);
      slotLabels.add("${_formatTime(start)}\n${_formatTime(end)}");
      start = end;
    }
  }

  String _formatTime(DateTime time) {
    return "${time.hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')}";
  }

  // 🔴 BOOKED: 8:00 - 11:00 (index 0–5)
  bool isBooked(int index) {
    return index == 6;
  }

  // ⏳ PAST SLOT: 11:00 - 11:30 (index 6)
  bool isPast(int index) {
    return index >= 0 && index <= 5;
  }

  bool rangeContainsBlocked(int start, int end) {
    for (int i = start; i <= end; i++) {
      if (isBooked(i) || isPast(i)) return true;
    }
    return false;
  }

  Future<void> _notifySelection(bool value) async {
    if (widget.isSelecting != null) {
      await widget.isSelecting!(value);
    }
  }

  void handleSelection(int index) async {
    if (isBooked(index) || isPast(index)) return;

    if (selectedStartIndex == null) {
      setState(() {
        selectedStartIndex = index;
        selectedEndIndex = null;
      });
      await _notifySelection(true);
      return;
    }

    int start = selectedStartIndex!;
    int end = index;

    int realStart = start < end ? start : end;
    int realEnd = start < end ? end : start;

    if (rangeContainsBlocked(realStart, realEnd)) return;

    setState(() {
      selectedStartIndex = realStart;
      selectedEndIndex = realEnd;
    });

    await _notifySelection(true);
  }

  void clearSelection() async {
    setState(() {
      selectedStartIndex = null;
      selectedEndIndex = null;
    });
    await _notifySelection(false);
  }

  @override
  Widget build(BuildContext context) {
    bool hasRange = selectedStartIndex != null && selectedEndIndex != null;

    return Container(
      width: widget.width,
      height: widget.height,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 120),
        itemCount: slotLabels.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1.2,
        ),
        itemBuilder: (context, index) {
          bool booked = isBooked(index);
          bool past = isPast(index);

          bool inRange = hasRange &&
              index >= selectedStartIndex! &&
              index <= selectedEndIndex!;

          bool isStart = selectedStartIndex == index;

          Color backgroundColor;
          Color borderColor;
          Color startTextColor;
          Color endTextColor;

          if (booked) {
            backgroundColor = const Color(0x19FF424B);
            borderColor = Colors.red;
            startTextColor = Colors.red;
            endTextColor = Colors.red;
          } else if (past) {
            backgroundColor = Colors.grey.shade200;
            borderColor = Colors.grey.shade400;
            startTextColor = Colors.grey;
            endTextColor = Colors.grey;
          } else if (isStart) {
            backgroundColor = FlutterFlowTheme.of(context).primary;
            borderColor = FlutterFlowTheme.of(context).primary;
            startTextColor = Colors.white;
            endTextColor = Colors.white;
          } else if (inRange) {
            backgroundColor =
                FlutterFlowTheme.of(context).primary.withOpacity(0.15);
            borderColor = FlutterFlowTheme.of(context).primary;
            startTextColor = FlutterFlowTheme.of(context).primaryText;
            endTextColor = FlutterFlowTheme.of(context).secondaryText;
          } else {
            backgroundColor = Colors.white;
            borderColor = Colors.grey.shade300;
            startTextColor = FlutterFlowTheme.of(context).primaryText;
            endTextColor = FlutterFlowTheme.of(context).secondaryText;
          }

          return Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTapDown: (_) => setState(() => pressedIndex = index),
              onTapUp: (_) => setState(() => pressedIndex = null),
              onTapCancel: () => setState(() => pressedIndex = null),
              onTap: (booked || past) ? null : () => handleSelection(index),
              child: AnimatedScale(
                scale: pressedIndex == index ? 0.92 : 1.0,
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                child: Container(
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: borderColor,
                      width: 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 2),
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: slotLabels[index].split("\n")[0] + "\n",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: startTextColor,
                              ),
                            ),
                            TextSpan(
                              text: slotLabels[index].split("\n")[1],
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: endTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
