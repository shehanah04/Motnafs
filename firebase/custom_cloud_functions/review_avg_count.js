const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (admin.apps.length === 0) {
  admin.initializeApp();
}

exports.reviewAvgCount = functions.firestore
  .document("Review/{reviewId}") // Capital 'R' to match your DB
  .onWrite(async (change, context) => {
    // 1. Get the data (handle create/update/delete)
    const reviewData = change.after.exists
      ? change.after.data()
      : change.before.data();

    if (!reviewData) return null;

    const workshopRef = reviewData.workshop_ref;
    if (!workshopRef) {
      console.log("No workshop_ref found.");
      return null;
    }

    try {
      // 2. Query ALL reviews for this workshop
      const reviewsSnapshot = await admin
        .firestore()
        .collection("Review") // Capital 'R'
        .where("workshop_ref", "==", workshopRef)
        .get();

      // 3. Calculate new average
      let totalRating = 0;
      let count = 0;

      reviewsSnapshot.forEach((doc) => {
        const data = doc.data();
        // Convert to number to be safe
        const ratingVal = Number(data.rating);
        if (!isNaN(ratingVal) && ratingVal > 0) {
          totalRating += ratingVal;
          count++;
        }
      });

      // Calculate and format to 2 decimal places
      const rawAverage = count > 0 ? totalRating / count : 0;
      const averageRating = Number(rawAverage.toFixed(2));

      // 4. Update the workshop document
      return workshopRef.update({
        average_rating: averageRating,
        review_count: count,
      });
    } catch (error) {
      console.error("Error updating rating:", error);
      return null;
    }
  });
