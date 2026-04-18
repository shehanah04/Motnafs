const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

exports.supportNotification = functions.firestore
  .document("Request/{requestId}")
  .onUpdate(async (change, context) => {
    const newData = change.after.data();
    const oldData = change.before.data();
    const now = admin.firestore.Timestamp.now();

    // Get the Sender's UID directly from the Reference
    const senderRef = newData.Sender;
    if (!senderRef) return null;
    const userUID = senderRef.id;

    const statusChanged = oldData.Stauts !== newData.Stauts;
    const currentStatus = newData.Stauts;

    // 1. Logic for General Support (Hobbyist/Vendor)
    const validSupportTypes = ["HobbyistGeneral", "VendorGeneral"];
    if (validSupportTypes.includes(newData.RequestType)) {
      // Trigger only when status moves to 'Completed'
      if (statusChanged && currentStatus === "Completed") {
        return db.collection("Notifications").add({
          title: "تم الرد على استفسارك 💬",
          body: "قام فريق الدعم بالرد على طلبك، يمكنك استعراض التفاصيل الآن.",
          type: "support",
          is_read: false,
          recipient_ref: userUID,
          created_at: now,
        });
      }
    }

    // 2. Logic for Community Request (Approved/Rejected)
    if (newData.RequestType === "CommunityRequest") {
      const communityName = newData.CommunityName || "";

      if (statusChanged && currentStatus === "Approved") {
        return db.collection("Notifications").add({
          title: "مجتمعك الآن حيّ! 🎉",
          body: `مبروك! تمت الموافقة على إنشاء مجتمع ${communityName}.`,
          type: "communityApproved",
          is_read: false,
          recipient_ref: userUID,
          created_at: now,
        });
      }

      if (statusChanged && currentStatus === "Rejected") {
        return db.collection("Notifications").add({
          title: "تحديث بخصوص طلب إنشاء المجتمع ⚠️",
          body: `نعتذر منك، لم تتم الموافقة على إنشاء مجتمع : ${communityName}`,
          type: "communityRejected",
          is_read: false,
          recipient_ref: userUID,
          created_at: now,
        });
      }
    }

    return null;
  });
