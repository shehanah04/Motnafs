// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<int> autoCompleteBookings(String authUserId) async {
  int totalPointsEarned = 0;
  final firestore = FirebaseFirestore.instance;
  final now = DateTime.now();

  print('DEBUG: Starting Auto-Complete for User ID: $authUserId');

  try {
    // 1. FIND THE HOBBYIST DOCUMENT
    DocumentReference hobbyistRef =
        firestore.collection('Hobbyist').doc(authUserId);
    DocumentSnapshot hobbyistSnap = await hobbyistRef.get();

    if (!hobbyistSnap.exists) {
      print('DEBUG: Hobbyist doc not found by ID. Searching by field "uid"...');
      QuerySnapshot querySnap = await firestore
          .collection('Hobbyist')
          .where('UID', isEqualTo: authUserId)
          .limit(1)
          .get();

      if (querySnap.docs.isEmpty) {
        print('ERROR: No Hobbyist profile found!');
        return 0;
      }
      hobbyistRef = querySnap.docs.first.reference;
    }

    // 2. GET ACTIVE BOOKINGS
    QuerySnapshot bookingsSnapshot = await firestore
        .collection('Booking')
        .where('Hobbyist', isEqualTo: hobbyistRef)
        .where('Status', isEqualTo: 'Active')
        .get();

    print('DEBUG: Found ${bookingsSnapshot.docs.length} active bookings.');

    // 3. LOOP
    for (var bookingDoc in bookingsSnapshot.docs) {
      DocumentReference sessionRef = bookingDoc['Session'];
      DocumentSnapshot sessionSnap = await sessionRef.get();

      if (!sessionSnap.exists) continue;

      // Check Time
      if (!sessionSnap.data().toString().contains('end_time')) {
        print('ERROR: "end_time" missing in Session!');
        continue;
      }

      Timestamp endTimestamp = sessionSnap['end_time'];
      DateTime sessionEnd = endTimestamp.toDate();

      if (now.isAfter(sessionEnd)) {
        print('DEBUG: Session is OVER. Fetching Reward...');

        // 4. FIND REWARD POINTS
        int pointsReward = 0;

        // FIX: Using 'workshop_ref' (Correct spelling from your logs)
        if (sessionSnap.data().toString().contains('workshop_ref')) {
          DocumentReference workshopRef = sessionSnap.get('workshop_ref');
          DocumentSnapshot workshopSnap = await workshopRef.get();

          if (workshopSnap.exists) {
            // Try 'Points' (Capital)
            if (workshopSnap.data().toString().contains('Points')) {
              pointsReward = workshopSnap.get('Points');
            }
            // Try 'points' (Lowercase) just in case
            else if (workshopSnap.data().toString().contains('points')) {
              pointsReward = workshopSnap.get('points');
            } else if (workshopSnap
                .data()
                .toString()
                .contains('earnedPoints')) {
              pointsReward = workshopSnap.get('earnedPoints');
            }

            print('DEBUG: Found reward of $pointsReward points.');
          }
        } else {
          print('WARNING: "workshop_ref" missing in Session.');
        }

        // 5. UPDATE DATABASE
        await firestore.runTransaction((transaction) async {
          transaction.update(bookingDoc.reference, {
            'Status': 'Completed',
            'CompletedAt': endTimestamp,
          });

          // Ensure we update the correct field in Hobbyist
          transaction.update(
              hobbyistRef, {'Points': FieldValue.increment(pointsReward)});
        });

        print('SUCCESS: Transaction Complete. Points Added: $pointsReward');
        totalPointsEarned += pointsReward;
      }
    }

    return totalPointsEarned;
  } catch (e) {
    print('CRITICAL ERROR: $e');
    return 0;
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
