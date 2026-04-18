const admin = require("firebase-admin/app");
admin.initializeApp();

const reviewAvgCount = require("./review_avg_count.js");
exports.reviewAvgCount = reviewAvgCount.reviewAvgCount;
const updateWorkshopAvailability = require("./update_workshop_availability.js");
exports.updateWorkshopAvailability =
  updateWorkshopAvailability.updateWorkshopAvailability;
const autoCompleteAndDistributePoints = require("./auto_complete_and_distribute_points.js");
exports.autoCompleteAndDistributePoints =
  autoCompleteAndDistributePoints.autoCompleteAndDistributePoints;
const supportNotification = require("./support_notification.js");
exports.supportNotification = supportNotification.supportNotification;
const reminderNotification = require("./reminder_notification.js");
exports.reminderNotification = reminderNotification.reminderNotification;
const cancelNotification = require("./cancel_notification.js");
exports.cancelNotification = cancelNotification.cancelNotification;
const licenseExpiryReminder = require("./license_expiry_reminder.js");
exports.licenseExpiryReminder = licenseExpiryReminder.licenseExpiryReminder;
