const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.licenseExpiryReminder = functions.pubsub
  .schedule("every 24 hours") // Runs once a day
  .onRun(async (context) => {
    const now = new Date();
    const batch = db.batch();

    // Define your specific milestones
    const alertDays = [30, 20, 10, 5, 3, 2, 1];

    // 1. Get all active Vendors (Organizers)
    // Adjust the collection name if it's 'Vendors' or 'Organizers'
    const vendorsSnap = await db.collection("Vendors").get();

    for (const vendorDoc of vendorsSnap.docs) {
      const data = vendorDoc.data();
      const expiryDate = data.LicenseExpairyDate; // From your schema
      const userUID = data.UID;

      if (expiryDate && userUID) {
        const expiry = expiryDate.toDate();

        // Calculate difference in days
        const diffTime = expiry - now;
        const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));

        // 2. Check if today matches one of your milestones
        if (alertDays.includes(diffDays)) {
          const notificationRef = db.collection("Notifications").doc();

          batch.set(notificationRef, {
            title: "وثيقتك قاربت على الانتهاء 📄",
            body: `نود تذكيرك بأن وثيقة العمل الحر الخاصة بك ستنتهي خلال ${diffDays} أيام. يرجى تجديدها الآن.`,
            type: "license",
            is_read: false,
            recipient_ref: userUID,
            created_at: admin.firestore.Timestamp.now(),
          });
        }
      }
    }

    // 3. Execute all notifications
    return batch.commit();
  });
