import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'rating_bar_item_model.dart';
export 'rating_bar_item_model.dart';

class RatingBarItemWidget extends StatefulWidget {
  const RatingBarItemWidget({
    super.key,
    required this.reviewRef,
    required this.currentRating,
  });

  final DocumentReference? reviewRef;
  final int? currentRating;

  @override
  State<RatingBarItemWidget> createState() => _RatingBarItemWidgetState();
}

class _RatingBarItemWidgetState extends State<RatingBarItemWidget> {
  late RatingBarItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RatingBarItemModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await widget.reviewRef!.update(createReviewRecordData(
        rating: _model.ratingBarValue?.round(),
      ));
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      onRatingUpdate: (newValue) =>
          safeSetState(() => _model.ratingBarValue = newValue),
      itemBuilder: (context, index) => Icon(
        Icons.star_rounded,
        color: Color(0xFFF8DD7D),
      ),
      direction: Axis.horizontal,
      initialRating: _model.ratingBarValue ??=
          widget.currentRating!.toDouble(),
      unratedColor: Color(0x90F8DD7D),
      itemCount: 5,
      itemSize: 24.0,
      glowColor: Color(0xFFF8DD7D),
    );
  }
}
