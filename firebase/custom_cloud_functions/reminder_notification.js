const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.reminderNotification = functions.pubsub

  .schedule("every 1 hours")

  .onRun(async (context) => {
    const now = admin.firestore.Timestamp.now();

    // 1. Define the 24-hour window (approx. 24 hours from now)

    const oneDayInMs = 24 * 60 * 60 * 1000;

    const startTimeWindow = new Date(
      now.toDate().getTime() + oneDayInMs - 30 * 60 * 1000,
    );

    const endTimeWindow = new Date(
      now.toDate().getTime() + oneDayInMs + 30 * 60 * 1000,
    );

    // 2. Query Sessions starting in ~24h that are NOT Canceled

    // Note: Logic uses 'status' (lowercase) per your Sessions schema

    const upcomingSessions = await db
      .collection("Sessions")

      .where("status", "!=", "Canceled")

      .where(
        "start_time",
        ">",
        admin.firestore.Timestamp.fromDate(startTimeWindow),
      )

      .where(
        "start_time",
        "<",
        admin.firestore.Timestamp.fromDate(endTimeWindow),
      )

      .get();

    if (upcomingSessions.empty) {
      console.log("No sessions starting in 24 hours.");

      return null;
    }

    for (const sessionDoc of upcomingSessions.docs) {
      const sessionData = sessionDoc.data();

      const sessionRef = sessionDoc.ref;

      const attendeesList = sessionData.attendees || [];

      if (attendeesList.length === 0) continue;

      // Get Workshop Name for the notification body

      let workshopName = "ورشة العمل";

      if (sessionData.workshop_ref) {
        const workshopDoc = await sessionData.workshop_ref.get();

        workshopName = workshopDoc.data()?.Name || "ورشة العمل";
      }

      const batch = db.batch();

      for (const hobbyistRef of attendeesList) {
        // 3. Double-check the Booking status is "Active"

        // Matches your 'Booking' collection schema

        const bookingQuery = await db
          .collection("Booking")

          .where("Session", "==", sessionRef)

          .where("Hobbyist", "==", hobbyistRef)

          .where("Status", "==", "Active")

          .limit(1)

          .get();

        if (!bookingQuery.empty) {
          const hobbyistDoc = await hobbyistRef.get();

          if (hobbyistDoc.exists) {
            // Use the 'UID' attribute as the recipient_ref

            const userUID = hobbyistDoc.data().UID;

            if (userUID) {
              const notificationRef = db.collection("Notifications").doc();

              batch.set(notificationRef, {
                title: "اقترب موعد ورشتك ⏳",

                body: `بقي ٢٤ ساعة على بدء ورشة ${workshopName}. ننتظرك بكل حماس!`,

                type: "reminder",

                is_read: false,

                recipient_ref: userUID,

                created_at: now,
              });
            }
          }
        }
      }

      // Commit all notifications for this session at once

      await batch.commit();
    }

    return null;
  });
