//
//  CustomWorkoutStore.swift
//  MuscuApp
//
//  Created by Erwan Leger on 13/03/2026.
//

import Foundation
import Combine

enum TrainingDay: String, CaseIterable, Codable, Identifiable {
    case lundi = "Lundi"
    case mardi = "Mardi"
    case mercredi = "Mercredi"
    case jeudi = "Jeudi"
    case vendredi = "Vendredi"
    case samedi = "Samedi"
    case dimanche = "Dimanche"

    var id: String { rawValue }
}

struct CustomWorkoutExercise: Identifiable, Hashable, Codable {
    var id = UUID()
    var name: String
    var sets: String
    var reps: String
    var rest: String
}

struct CustomWorkout: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    var assignedDay: TrainingDay
    var exercises: [CustomWorkoutExercise]
    var notificationEnabled: Bool
    var notificationHour: Int?
    var notificationMinute: Int?

    init(
        id: UUID = UUID(),
        name: String,
        assignedDay: TrainingDay = .lundi,
        exercises: [CustomWorkoutExercise],
        notificationEnabled: Bool = false,
        notificationHour: Int? = nil,
        notificationMinute: Int? = nil
    ) {
        self.id = id
        self.name = name
        self.assignedDay = assignedDay
        self.exercises = exercises
        self.notificationEnabled = notificationEnabled
        self.notificationHour = notificationHour
        self.notificationMinute = notificationMinute
    }

    enum CodingKeys: String, CodingKey {
        case id, name, assignedDay, exercises, notificationEnabled, notificationHour, notificationMinute
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        id = try container.decodeIfPresent(UUID.self, forKey: .id) ?? UUID()
        name = try container.decode(String.self, forKey: .name)
        assignedDay = try container.decodeIfPresent(TrainingDay.self, forKey: .assignedDay) ?? .lundi
        exercises = try container.decode([CustomWorkoutExercise].self, forKey: .exercises)
        notificationEnabled = try container.decodeIfPresent(Bool.self, forKey: .notificationEnabled) ?? false
        notificationHour = try container.decodeIfPresent(Int.self, forKey: .notificationHour)
        notificationMinute = try container.decodeIfPresent(Int.self, forKey: .notificationMinute)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(id, forKey: .id)
        try container.encode(name, forKey: .name)
        try container.encode(assignedDay, forKey: .assignedDay)
        try container.encode(exercises, forKey: .exercises)
        try container.encode(notificationEnabled, forKey: .notificationEnabled)
        try container.encode(notificationHour, forKey: .notificationHour)
        try container.encode(notificationMinute, forKey: .notificationMinute)
    }

    var asWorkout: Workout {
        Workout(
            name: "\(assignedDay.rawValue) • \(name)",
            level: "Personnalisé",
            duration: estimatedDurationText,
            exercises: exercises.map {
                WorkoutExercise(name: $0.name, sets: Int($0.sets) ?? 0, reps: $0.reps)
            }
        )
    }

    private var estimatedDurationText: String {
        let count = exercises.count
        if count <= 4 { return "30 min" }
        if count <= 6 { return "45 min" }
        return "60+ min"
    }
}

final class CustomWorkoutStore: ObservableObject {
    @Published var savedWorkouts: [CustomWorkout] = []

    private let saveKey = "saved_custom_workouts"

    init() {
        load()
    }

    func load() {
        guard let data = UserDefaults.standard.data(forKey: saveKey),
              let decoded = try? JSONDecoder().decode([CustomWorkout].self, from: data) else {
            savedWorkouts = []
            return
        }
        savedWorkouts = decoded
    }

    func save() {
        if let data = try? JSONEncoder().encode(savedWorkouts) {
            UserDefaults.standard.set(data, forKey: saveKey)
        }
    }

    func nameAlreadyExists(_ name: String, excluding id: UUID? = nil) -> Bool {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        return savedWorkouts.contains { workout in
            if let id, workout.id == id {
                return false
            }
            return workout.name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == trimmed
        }
    }

    func addWorkout(_ workout: CustomWorkout) -> Bool {
        guard !nameAlreadyExists(workout.name) else { return false }

        savedWorkouts.append(workout)
        save()

        NotificationManager.scheduleCustomWorkoutNotification(for: workout)

        return true
    }

    func deleteWorkout(_ workout: CustomWorkout) {
        savedWorkouts.removeAll { $0.id == workout.id }
        save()

        NotificationManager.removeCustomWorkoutNotification(for: workout)
    }

    func workoutForToday() -> CustomWorkout? {
        let today = currentTrainingDay()
        return savedWorkouts.first { $0.assignedDay == today }
    }

    private func currentTrainingDay() -> TrainingDay {
        let weekday = Calendar.current.component(.weekday, from: Date())

        switch weekday {
        case 2: return .lundi
        case 3: return .mardi
        case 4: return .mercredi
        case 5: return .jeudi
        case 6: return .vendredi
        case 7: return .samedi
        default: return .dimanche
        }
    }
}
