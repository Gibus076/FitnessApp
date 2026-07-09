//
//  WorkoutGenerator.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import Foundation

enum WorkoutGenerator {

    static func workouts(for profile: UserProfile) -> [Workout] {
        switch profile.level {
        case .beginner:
            return beginnerWeeklyPlan(from: profile)
        case .intermediate:
            return intermediateWeeklyPlan(from: profile)
        case .expert:
            return []
        }
    }

    private static func beginnerWeeklyPlan(from profile: UserProfile) -> [Workout] {
        let days = profile.trainingDays
        let duration = durationText(profile.sessionDuration)
        let maxExercises = beginnerExerciseCount(from: profile.sessionDuration)
        let rotation = weekRotationOffset(modulo: 4)

        let templates: [(String, [WorkoutExercise])] = {
            switch profile.trainingPlace {
            case .gym:
                return beginnerGymTemplates(priorities: profile.priorities)
            case .home:
                return beginnerHomeTemplates(priorities: profile.priorities)
            }
        }()

        return days.enumerated().map { index, day in
            let template = templates[(index + rotation) % templates.count]
            return Workout(
                name: "\(localizedDay(day)) • \(template.0.localized)",
                level: "Débutant".localized,
                duration: duration,
                exercises: Array(template.1.prefix(maxExercises))
            )
        }
    }

    private static func intermediateWeeklyPlan(from profile: UserProfile) -> [Workout] {
        let days = profile.trainingDays
        let duration = durationText(profile.sessionDuration)
        let maxExercises = intermediateExerciseCount(from: profile.sessionDuration)
        let rotation = weekRotationOffset(modulo: 5)

        let templates: [(String, [WorkoutExercise])] = {
            switch profile.trainingPlace {
            case .gym:
                return intermediateGymTemplates(priorities: profile.priorities)
            case .home:
                return intermediateHomeTemplates(priorities: profile.priorities)
            }
        }()

        return days.enumerated().map { index, day in
            let template = templates[(index + rotation) % templates.count]
            return Workout(
                name: "\(localizedDay(day)) • \(template.0.localized)",
                level: "Intermédiaire".localized,
                duration: duration,
                exercises: Array(template.1.prefix(maxExercises))
            )
        }
    }

    // MARK: - Débutant salle

    private static func beginnerGymTemplates(priorities: [UserPriority]) -> [(String, [WorkoutExercise])] {
        if priorities.isEmpty || priorities.contains(.fullBody) {
            return [
                (
                    "Mise en route",
                    [
                        ex("Presse à cuisses", 3, "10"),
                        ex("Développé couché avec haltères", 3, "10"),
                        ex("Tirage vertical à la poulie", 3, "10"),
                        ex("Gainage", 3, "30 sec")
                    ]
                ),
                (
                    "Séance complète",
                    [
                        ex("Squat avec haltères", 3, "10"),
                        ex("Développé assis à la machine convergente", 3, "10"),
                        ex("Rowing poulie basse", 3, "10"),
                        ex("Crunch", 3, "15")
                    ]
                ),
                (
                    "Relance du corps",
                    [
                        ex("Presse à cuisses", 3, "10"),
                        ex("Développé militaire avec haltères", 3, "10"),
                        ex("Tirage horizontal poulie", 3, "10"),
                        ex("Gainage latéral", 3, "30 sec")
                    ]
                ),
                (
                    "Progression simple",
                    [
                        ex("Fentes", 3, "10"),
                        ex("Développé incliné avec haltères", 3, "10"),
                        ex("Tirage vertical à la poulie", 3, "10"),
                        ex("Crunch", 3, "15")
                    ]
                )
            ]
        }

        var templates: [(String, [WorkoutExercise])] = []

        if priorities.contains(.chest) || priorities.contains(.arms) || priorities.contains(.shoulders) {
            templates.append((
                "Haut du corps 1",
                unique([
                    ex("Développé couché avec haltères", 3, "10"),
                    ex("Développé incliné avec haltères", 3, "10"),
                    ex("Élévations latérales avec haltères", 3, "12"),
                    ex("Extension triceps corde", 3, "12")
                ])
            ))

            templates.append((
                "Haut du corps 2",
                unique([
                    ex("Développé assis à la machine convergente", 3, "10"),
                    ex("Développé militaire avec haltères", 3, "10"),
                    ex("Pompes", 3, "max"),
                    ex("Curl avec haltères", 3, "12")
                ])
            ))
        }

        if priorities.contains(.back) {
            templates.append((
                "Dos & posture",
                unique([
                    ex("Tirage vertical à la poulie", 3, "10"),
                    ex("Rowing poulie basse", 3, "10"),
                    ex("Tirage horizontal poulie", 3, "10"),
                    ex("Face pull", 3, "15")
                ])
            ))
        }

        if priorities.contains(.legs) || priorities.contains(.abs) {
            templates.append((
                "Jambes & centre",
                unique([
                    ex("Presse à cuisses", 3, "10"),
                    ex("Leg curl assis", 3, "12"),
                    ex("Crunch", 3, "15"),
                    ex("Gainage", 3, "30 sec")
                ])
            ))

            templates.append((
                "Bas du corps 2",
                unique([
                    ex("Squat avec haltères", 3, "10"),
                    ex("Fentes", 3, "10"),
                    ex("Gainage latéral", 3, "30 sec"),
                    ex("Crunch", 3, "15")
                ])
            ))
        }

        return templates.isEmpty ? beginnerGymTemplates(priorities: [.fullBody]) : templates
    }

    // MARK: - Débutant maison

    private static func beginnerHomeTemplates(priorities: [UserPriority]) -> [(String, [WorkoutExercise])] {
        if priorities.isEmpty || priorities.contains(.fullBody) {
            return [
                (
                    "Corps complet 1",
                    [
                        ex("Pompes", 3, "max"),
                        ex("Fentes", 3, "10"),
                        ex("Crunch", 3, "15"),
                        ex("Gainage", 3, "30 sec")
                    ]
                ),
                (
                    "Corps complet 2",
                    [
                        ex("Pompes serrées", 3, "max"),
                        ex("Fentes bulgares", 3, "10"),
                        ex("Relevés de jambes", 3, "12"),
                        ex("Gainage latéral", 3, "30 sec")
                    ]
                ),
                (
                    "Remise en forme",
                    [
                        ex("Pompes inclinées", 3, "max"),
                        ex("Glute bridge", 3, "12"),
                        ex("Mountain climber", 3, "20"),
                        ex("Crunch", 3, "15")
                    ]
                ),
                (
                    "Activation maison",
                    [
                        ex("Pompes", 3, "max"),
                        ex("Hip thrust", 3, "12"),
                        ex("Russian twist", 3, "20"),
                        ex("Bird dog", 3, "12")
                    ]
                )
            ]
        }

        var templates: [(String, [WorkoutExercise])] = []

        if priorities.contains(.chest) || priorities.contains(.arms) || priorities.contains(.shoulders) {
            templates.append((
                "Haut du corps maison",
                unique([
                    ex("Pompes", 3, "max"),
                    ex("Pompes serrées", 3, "max"),
                    ex("Pompes pieds surélevés", 3, "max"),
                    ex("Gainage", 3, "30 sec")
                ])
            ))

            templates.append((
                "Push maison",
                unique([
                    ex("Pompes", 3, "max"),
                    ex("Pompes serrées", 3, "max"),
                    ex("Mountain climber", 3, "20"),
                    ex("Gainage latéral", 3, "30 sec")
                ])
            ))
        }

        if priorities.contains(.back) {
            templates.append((
                "Dos maison",
                unique([
                    ex("Superman", 3, "15"),
                    ex("Bird dog", 3, "12"),
                    ex("Gainage", 3, "30 sec"),
                    ex("Gainage latéral", 3, "30 sec")
                ])
            ))
        }

        if priorities.contains(.legs) || priorities.contains(.abs) {
            templates.append((
                "Jambes & abdos",
                unique([
                    ex("Fentes", 3, "10"),
                    ex("Fentes bulgares", 3, "10"),
                    ex("Crunch", 3, "15"),
                    ex("Gainage", 3, "30 sec")
                ])
            ))

            templates.append((
                "Bas du corps maison",
                unique([
                    ex("Glute bridge", 3, "12"),
                    ex("Hip thrust", 3, "12"),
                    ex("Relevés de jambes", 3, "12"),
                    ex("Gainage latéral", 3, "30 sec")
                ])
            ))
        }

        return templates.isEmpty ? beginnerHomeTemplates(priorities: [.fullBody]) : templates
    }

    // MARK: - Intermédiaire salle

    private static func intermediateGymTemplates(priorities: [UserPriority]) -> [(String, [WorkoutExercise])] {
        [
            (
                "Puissance haut du corps",
                applyIntermediatePriorities([
                    ex("Développé couché à la barre", 4, "8"),
                    ex("Développé incliné avec haltères", 4, "10"),
                    ex("Développé militaire avec haltères", 4, "10"),
                    ex("Élévations latérales avec haltères", 4, "12"),
                    ex("Extension triceps corde", 4, "12"),
                    ex("Barre au front", 3, "10")
                ], priorities: priorities)
            ),

            (
                "Dos & tirage",
                applyIntermediatePriorities([
                    ex("Tractions en pronation", 4, "max"),
                    ex("Rowing à la barre", 4, "10"),
                    ex("Tirage vertical à la poulie", 4, "10"),
                    ex("Rowing poulie basse", 3, "12"),
                    ex("Curl à la barre", 4, "12"),
                    ex("Face pull", 3, "15")
                ], priorities: priorities)
            ),

            (
                "Jambes solides",
                applyIntermediatePriorities([
                    ex("Squat à la barre", 4, "8"),
                    ex("Presse à cuisses", 4, "10"),
                    ex("Soulevé de terre roumain", 3, "10"),
                    ex("Fentes marchées", 4, "10"),
                    ex("Mollets debout", 4, "15"),
                    ex("Gainage", 3, "45 sec")
                ], priorities: priorities)
            ),

            (
                "Haut du corps progression",
                applyIntermediatePriorities([
                    ex("Développé incliné avec haltères", 4, "10"),
                    ex("Tirage vertical à la poulie", 4, "10"),
                    ex("Élévations latérales avec haltères", 4, "12"),
                    ex("Pompes", 3, "max"),
                    ex("Barre au front", 3, "10"),
                    ex("Curl marteau", 3, "12")
                ], priorities: priorities)
            ),

            (
                "Bas du corps progression",
                applyIntermediatePriorities([
                    ex("Fentes marchées", 4, "10"),
                    ex("Leg extension", 4, "12"),
                    ex("Leg curl assis", 4, "12"),
                    ex("Mollets assis", 4, "15"),
                    ex("Russian twist", 3, "20"),
                    ex("Gainage latéral", 3, "30 sec")
                ], priorities: priorities)
            )
        ]
    }

    // MARK: - Intermédiaire maison

    private static func intermediateHomeTemplates(priorities: [UserPriority]) -> [(String, [WorkoutExercise])] {
        [
            (
                "Push maison",
                applyIntermediateHomePriorities([
                    ex("Pompes", 4, "max"),
                    ex("Pompes pieds surélevés", 4, "max"),
                    ex("Pompes serrées", 4, "max"),
                    ex("Mountain climber", 3, "20"),
                    ex("Gainage", 3, "45 sec")
                ], priorities: priorities)
            ),

            (
                "Pull & posture",
                applyIntermediateHomePriorities([
                    ex("Superman", 4, "15"),
                    ex("Bird dog", 4, "12"),
                    ex("Gainage", 4, "45 sec"),
                    ex("Gainage latéral", 3, "30 sec"),
                    ex("Crunch", 3, "20")
                ], priorities: priorities)
            ),

            (
                "Jambes maison",
                applyIntermediateHomePriorities([
                    ex("Fentes", 4, "12"),
                    ex("Fentes bulgares", 4, "10"),
                    ex("Hip thrust", 4, "12"),
                    ex("Glute bridge", 4, "15"),
                    ex("Gainage", 3, "45 sec")
                ], priorities: priorities)
            ),

            (
                "Full body intensif",
                applyIntermediateHomePriorities([
                    ex("Pompes", 4, "max"),
                    ex("Fentes", 4, "12"),
                    ex("Mountain climber", 4, "20"),
                    ex("Crunch", 3, "20"),
                    ex("Gainage", 3, "45 sec")
                ], priorities: priorities)
            ),

            (
                "Core & cardio",
                applyIntermediateHomePriorities([
                    ex("Mountain climber", 4, "20"),
                    ex("Russian twist", 4, "20"),
                    ex("Relevés de jambes", 3, "12"),
                    ex("Gainage", 3, "45 sec"),
                    ex("Gainage latéral", 3, "30 sec")
                ], priorities: priorities)
            )
        ]
    }

    // MARK: - Priorités

    private static func applyIntermediatePriorities(_ base: [WorkoutExercise], priorities: [UserPriority]) -> [WorkoutExercise] {
        if priorities.isEmpty || priorities.contains(.fullBody) {
            return unique(base)
        }

        var result = base

        if priorities.contains(.chest) {
            result.insert(ex("Développé incliné avec haltères", 3, "10"), at: 0)
        }
        if priorities.contains(.back) {
            result.insert(ex("Rowing poulie basse", 3, "12"), at: 0)
        }
        if priorities.contains(.shoulders) {
            result.append(ex("Élévations latérales avec haltères", 3, "12"))
        }
        if priorities.contains(.arms) {
            result.append(ex("Curl avec haltères", 3, "12"))
            result.append(ex("Extension haltère au-dessus de la tête", 3, "12"))
        }
        if priorities.contains(.abs) {
            result.append(ex("Crunch", 3, "20"))
            result.append(ex("Gainage", 3, "45 sec"))
        }
        if priorities.contains(.legs) {
            result.insert(ex("Presse à cuisses", 4, "10"), at: 0)
        }

        return unique(result)
    }

    private static func applyIntermediateHomePriorities(_ base: [WorkoutExercise], priorities: [UserPriority]) -> [WorkoutExercise] {
        if priorities.isEmpty || priorities.contains(.fullBody) {
            return unique(base)
        }

        var result = base

        if priorities.contains(.chest) {
            result.insert(ex("Pompes", 4, "max"), at: 0)
            result.insert(ex("Pompes pieds surélevés", 4, "max"), at: 0)
        }
        if priorities.contains(.back) {
            result.append(ex("Superman", 3, "15"))
            result.append(ex("Bird dog", 3, "12"))
        }
        if priorities.contains(.shoulders) {
            result.append(ex("Pompes serrées", 3, "max"))
        }
        if priorities.contains(.arms) {
            result.append(ex("Pompes serrées", 3, "max"))
        }
        if priorities.contains(.abs) {
            result.append(ex("Crunch", 3, "20"))
            result.append(ex("Gainage", 3, "45 sec"))
            result.append(ex("Russian twist", 3, "20"))
        }
        if priorities.contains(.legs) {
            result.insert(ex("Fentes", 4, "12"), at: 0)
            result.append(ex("Fentes bulgares", 4, "10"))
            result.append(ex("Glute bridge", 4, "15"))
        }

        return unique(result)
    }

    private static func ex(_ name: String, _ sets: Int, _ reps: String) -> WorkoutExercise {
        WorkoutExercise(name: name.localized, sets: sets, reps: reps)
    }

    private static func unique(_ exercises: [WorkoutExercise]) -> [WorkoutExercise] {
        var seen: Set<String> = []
        return exercises.filter { exercise in
            if seen.contains(exercise.name) { return false }
            seen.insert(exercise.name)
            return true
        }
    }

    private static func beginnerExerciseCount(from duration: Int) -> Int {
        switch duration {
        case 30: return 3
        case 45: return 4
        default: return 4
        }
    }

    private static func intermediateExerciseCount(from duration: Int) -> Int {
        switch duration {
        case 30: return 4
        case 45: return 5
        default: return 6
        }
    }

    private static func durationText(_ duration: Int) -> String {
        duration == 60 ? "60+ min" : "\(duration) min"
    }

    private static func weekRotationOffset(modulo: Int) -> Int {
        let week = Calendar.current.component(.weekOfYear, from: Date())
        return week % modulo
    }

    private static func localizedDay(_ day: String) -> String {
        day.localized
    }
}
