const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.autoCompleteAndDistributePoints = functions.pubsub

  .schedule("every 1 minutes")

  .onRun(async (context) => {
    try {
      const now = admin.firestore.Timestamp.now();

      // 1. FIND ACTIVE SESSIONS THAT HAVE ENDED

      const expiredSessionsSnap = await db
        .collection("Sessions")

        .where("status", "==", "Active")

        .where("end_time", "<", now)

        .get();

      if (expiredSessionsSnap.empty) {
        return null;
      }

      for (const sessionDoc of expiredSessionsSnap.docs) {
        const sessionData = sessionDoc.data();

        const sessionRef = sessionDoc.ref;

        const workshopRef = sessionData.workshop_ref;

        // Get Workshop Details for the Notification Body

        let pointsReward = 0;

        let workshopName = "الورشة";

        if (workshopRef) {
          const workshopDoc = await workshopRef.get();

          if (workshopDoc.exists) {
            const wData = workshopDoc.data();

            pointsReward = wData.Points || wData.points || 0;

            workshopName = wData.Name || "الورشة";
          }
        }

        // 2. FIND ATTENDEES (BOOKINGS)

        const bookingsSnap = await db
          .collection("Booking")

          .where("Session", "==", sessionRef)

          .where("Status", "==", "Active")

          .get();

        const batch = db.batch();

        // Mark the main Session as Completed

        batch.update(sessionRef, { status: "Completed" });

        for (const bookingDoc of bookingsSnap.docs) {
          const bookingData = bookingDoc.data();

          const hobbyistRef = bookingData.Hobbyist;

          if (hobbyistRef) {
            // A. Complete the individual Booking

            batch.update(bookingDoc.ref, {
              Status: "Completed",

              CompletedAt: now,
            });

            // B. Award Points to Hobbyist

            batch.update(hobbyistRef, {
              Points: admin.firestore.FieldValue.increment(pointsReward),
            });

            // C. GET THE UID FIELD FOR NOTIFICATION

            const hobbyistDoc = await hobbyistRef.get();

            if (hobbyistDoc.exists) {
              const hobbyistUID = hobbyistDoc.data().UID; // Matches your "UID" field

              if (hobbyistUID) {
                const notificationRef = db.collection("Notifications").doc();
                batch.set(notificationRef, {
                  title: "مبروك ! تم إضافة نقاط لحسابك 🚀 ",

                  body: `تم اضافة ${pointsReward}  نقطة الى حسابك لإنهائك ${workshopName}`,

                  type: "point",
                  is_read: false,
                  recipient_ref: hobbyistUID,
                  created_at: now, // Records exactly when points were given
                });
              }
            }
          }
        }

        await batch.commit();
      }
      return null;
    } catch (error) {
      console.error("Error in Master Function:", error);
      return null;
    }
  });
