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

import 'package:flutter_swipe_button/flutter_swipe_button.dart' as fsb;
import 'package:shimmer/shimmer.dart';

class SwipeButton extends StatefulWidget {
  const SwipeButton({
    super.key,
    this.width,
    this.height,
    this.action,
  });

  final double? width;
  final double? height;
  final Future Function()? action;

  @override
  State<SwipeButton> createState() => _SwipeButtonState();
}

class _SwipeButtonState extends State<SwipeButton> {
  bool isProcessing = false;

  Future<void> _handleSwipe() async {
    if (isProcessing) return;

    setState(() => isProcessing = true);

    if (widget.action != null) {
      await widget.action!();
    }

    await Future.delayed(const Duration(milliseconds: 600));

    if (mounted) {
      setState(() => isProcessing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double buttonHeight = widget.height ?? 64;
    final double buttonWidth = widget.width ?? double.infinity;

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          /// Green Background
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1E8E5A),
              borderRadius: BorderRadius.circular(buttonHeight),
            ),
          ),

          /// ✨ Strong Shimmer (Correct API)
          IgnorePointer(
            child: Shimmer(
              direction: ShimmerDirection.ltr,
              period: const Duration(milliseconds: 1400),
              gradient: const LinearGradient(
                begin: Alignment(-1.0, -0.3),
                end: Alignment(1.0, 0.3),
                colors: [
                  Color(0x66FFFFFF),
                  Color(0xFFFFFFFF),
                  Color(0x66FFFFFF),
                ],
                stops: [0.2, 0.5, 0.8],
              ),
              child: Text(
                "เลื่อนเพื่อสิ้นสุดการใช้งาน",
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      fontFamily: 'Outfit',
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
              ),
            ),
          ),

          /// Swipe Layer
          ClipRRect(
            borderRadius: BorderRadius.circular(buttonHeight),
            child: fsb.SwipeButton(
              child: const SizedBox(),
              thumb: Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Container(
                  width: buttonHeight,
                  height: buttonHeight,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Color(0xFF1E8E5A),
                    ),
                  ),
                ),
              ),
              borderRadius: BorderRadius.circular(buttonHeight),
              activeTrackColor: Colors.transparent,
              inactiveTrackColor: Colors.transparent,
              activeThumbColor: Colors.transparent,
              inactiveThumbColor: Colors.transparent,
              elevationThumb: 3,
              elevationTrack: 0,
              onSwipe: _handleSwipe,
            ),
          ),

          /// Loading Overlay
          if (isProcessing)
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.25),
                borderRadius: BorderRadius.circular(buttonHeight),
              ),
              child: const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
