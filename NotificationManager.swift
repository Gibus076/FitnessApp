//
//  NotificationManager.swift
//  MuscuApp
//
//  Created by Erwan Leger on 01/04/2026.
//

import Foundation
import UserNotifications

enum NotificationManager {

    // MARK: - Profil auto (débutant / intermédiaire)

    static func requestAuthorizationAndSchedule(for profile: UserProfile) {
        let center = UNUserNotificationCenter.current()

        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error {
                print("Erreur autorisation notifications : \(error.localizedDescription)")
                return
            }

            guard granted else {
                print("Notifications refusées")
                return
            }

            scheduleWeeklyNotifications(for: profile)
        }
    }

    static func scheduleWeeklyNotifications(for profile: UserProfile) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: profileNotificationIDs())

        guard !profile.trainingDays.isEmpty else { return }

        for day in profile.trainingDays {
            guard let weekday = weekdayNumber(fromFrenchDay: day) else { continue }

            let content = UNMutableNotificationContent()
            content.title = notificationTitle(for: profile.level)
            content.body = notificationBody(for: day, level: profile.level)
            content.sound = .default

            var dateComponents = DateComponents()
            dateComponents.weekday = weekday
            dateComponents.hour = profile.notificationHour
            dateComponents.minute = profile.notificationMinute

            let trigger = UNCalendarNotificationTrigger(
                dateMatching: dateComponents,
                repeats: true
            )

            let identifier = "ryzon_profile_\(day.lowercased())"
            let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

            center.add(request) { error in
                if let error {
                    print("Erreur ajout notif profil \(day) : \(error.localizedDescription)")
                }
            }
        }
    }

    static func removeAllProfileNotifications() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: profileNotificationIDs())
    }

    // MARK: - Séances personnalisées

    static func scheduleCustomWorkoutNotification(for workout: CustomWorkout) {
        guard workout.notificationEnabled,
              let hour = workout.notificationHour,
              let minute = workout.notificationMinute,
              let weekday = weekdayNumber(fromFrenchDay: workout.assignedDay.rawValue) else {
            return
        }

        let center = UNUserNotificationCenter.current()

        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error {
                print("Erreur autorisation notifications custom : \(error.localizedDescription)")
                return
            }

            guard granted else {
                print("Notifications custom refusées")
                return
            }

            let content = UNMutableNotificationContent()
            content.title = "RYZON • Séance personnalisée"
            content.body = "\(workout.assignedDay.rawValue) • \(workout.name)"
            content.sound = .default

            var dateComponents = DateComponents()
            dateComponents.weekday = weekday
            dateComponents.hour = hour
            dateComponents.minute = minute

            let trigger = UNCalendarNotificationTrigger(
                dateMatching: dateComponents,
                repeats: true
            )

            let identifier = customNotificationID(for: workout)
            center.removePendingNotificationRequests(withIdentifiers: [identifier])

            let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)

            center.add(request) { error in
                if let error {
                    print("Erreur ajout notif custom \(workout.name) : \(error.localizedDescription)")
                }
            }
        }
    }

    static func removeCustomWorkoutNotification(for workout: CustomWorkout) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [customNotificationID(for: workout)]
        )
    }

    // MARK: - Helpers

    private static func customNotificationID(for workout: CustomWorkout) -> String {
        "ryzon_custom_\(workout.id.uuidString)"
    }

    private static func profileNotificationIDs() -> [String] {
        [
            "ryzon_profile_lundi",
            "ryzon_profile_mardi",
            "ryzon_profile_mercredi",
            "ryzon_profile_jeudi",
            "ryzon_profile_vendredi",
            "ryzon_profile_samedi",
            "ryzon_profile_dimanche"
        ]
    }

    private static func weekdayNumber(fromFrenchDay day: String) -> Int? {
        switch day.lowercased() {
        case "dimanche": return 1
        case "lundi": return 2
        case "mardi": return 3
        case "mercredi": return 4
        case "jeudi": return 5
        case "vendredi": return 6
        case "samedi": return 7
        default: return nil
        }
    }

    private static func notificationTitle(for level: UserLevel) -> String {
        switch level {
        case .beginner:
            return "RYZON • Ta séance du jour"
        case .intermediate:
            return "RYZON • Ton entraînement t’attend"
        case .expert:
            return "RYZON • C’est le moment"
        }
    }

    private static func notificationBody(for day: String, level: UserLevel) -> String {
        switch level {
        case .beginner:
            return "Aujourd’hui \(day), ta séance simple est prête."
        case .intermediate:
            return "Aujourd’hui \(day), ton entraînement du planning t’attend."
        case .expert:
            return "Aujourd’hui \(day), pense à lancer ta séance personnalisée."
        }
    }
}
