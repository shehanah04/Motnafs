const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.cancelNotification = functions.firestore

  .document("Sessions/{sessionId}")

  .onUpdate(async (change, context) => {
    const newData = change.after.data();

    const oldData = change.before.data();

    // 1. Trigger when Vendor changes Session status to 'Canceled'

    // Using lowercase 'status' to match your Sessions schema screenshot

    if (oldData.status !== "Canceled" && newData.status === "Canceled") {
      const attendeesList = newData.attendees || [];

      const sessionRef = change.after.ref;

      const now = admin.firestore.Timestamp.now();

      if (attendeesList.length === 0) return null;

      const batch = db.batch();

      for (const hobbyistRef of attendeesList) {
        // 2. Find the Booking for this Hobbyist in this Session

        // Using uppercase 'Status' to match your Booking schema screenshot

        const bookingSnap = await db
          .collection("Booking")

          .where("Session", "==", sessionRef)

          .where("Hobbyist", "==", hobbyistRef)

          .limit(1)

          .get();

        if (!bookingSnap.empty) {
          const bookingDoc = bookingSnap.docs[0];

          const bookingRef = bookingDoc.ref;

          batch.update(bookingRef, { Status: "Canceled" });

          // 3. Find the Payment record linked to this Booking

          const paymentSnap = await db
            .collection("Payment")

            .where("Booking", "==", bookingRef)

            .limit(1)

            .get();

          if (!paymentSnap.empty) {
            const paymentData = paymentSnap.docs[0].data();

            const pointsUsed = paymentData.Points || 0;

            // 4. REFUND POINTS logic

            // If Points attribute > 0, return them to the Hobbyist wallet

            if (pointsUsed > 0) {
              batch.update(hobbyistRef, {
                Points: admin.firestore.FieldValue.increment(pointsUsed),
              });

              // Mark Payment as Refunded for your records

              batch.update(paymentSnap.docs[0].ref, { Status: "Refunded" });
            }
          }
        }

        // 5. SEND NOTIFICATION to the User

        const hobbyistDoc = await hobbyistRef.get();

        if (hobbyistDoc.exists) {
          const userUID = hobbyistDoc.data().UID;

          if (userUID) {
            const notificationRef = db.collection("Notifications").doc();

            batch.set(notificationRef, {
              title: "نعتذر، تم إلغاء موعد ورشتك ⚠️",

              body: `إشعار إلغاء: تم إلغاء حجزك من قبل المنظم، وتمت إعادة الرسوم لمحفظتك.`,

              type: "cancel",

              is_read: false,

              recipient_ref: userUID,

              created_at: now,
            });
          }
        }
      }

      // Execute all refunds, status updates, and notifications in one go

      return batch.commit();
    }

    return null;
  });
