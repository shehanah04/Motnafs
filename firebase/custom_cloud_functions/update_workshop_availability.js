const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.updateWorkshopAvailability = functions.firestore
  .document("Sessions/{sessionId}")
  .onWrite(async (change, context) => {
    const sessionData = change.after.exists ? change.after.data() : null;
    const beforeData = change.before.exists ? change.before.data() : null;

    const workshopRef = sessionData
      ? sessionData.workshop_ref
      : beforeData
        ? beforeData.workshop_ref
        : null;

    if (!workshopRef) return null;

    try {
      const now = admin.firestore.Timestamp.now();

      // 1. Update Session Status if new/modified
      if (change.after.exists) {
        const attendeesList = sessionData.attendees || [];
        const currentCount = attendeesList.length;
        const startTime = sessionData.start_time;
        const currentStatus = sessionData.status;

        const workshopDoc = await workshopRef.get();
        const capacity = workshopDoc.exists
          ? workshopDoc.data().Capacity || 0
          : 0;

        if (
          startTime &&
          startTime > now &&
          currentCount < capacity &&
          currentStatus !== "Canceled" &&
          currentStatus !== "Completed" &&
          currentStatus !== "Active"
        ) {
          await change.after.ref.update({ status: "Active" });
        }
      }

      // 2. Update Workshop Global Availability
      const sessionsSnapshot = await db
        .collection("Sessions")
        .where("workshop_ref", "==", workshopRef)
        .where("start_time", ">", now)
        .get();

      let hasAvailable = false;

      if (!sessionsSnapshot.empty) {
        const workshopDoc = await workshopRef.get();
        const workshopCapacity = workshopDoc.exists
          ? workshopDoc.data().Capacity || 0
          : 0;

        sessionsSnapshot.forEach((doc) => {
          const data = doc.data();
          const attendees = data.attendees || [];
          const status = data.status || "Active";

          if (
            attendees.length < workshopCapacity &&
            status !== "Canceled" &&
            status !== "Completed"
          ) {
            hasAvailable = true;
          }
        });
      }

      return workshopRef.update({ has_available_sessions: hasAvailable });
    } catch (error) {
      console.error("Error in updateWorkshopAvailability:", error);
      return null;
    }
  });
