//
//  UserProfile.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import Foundation

enum UserLevel: String, CaseIterable, Codable {
    case beginner = "Débutant"
    case intermediate = "Intermédiaire"
    case expert = "Expert"
}

enum UserGoal: String, CaseIterable, Codable {
    case muscle = "Prendre du muscle"
    case fatLoss = "Perdre du gras"
    case form = "Se remettre en forme"
}

enum UserPriority: String, CaseIterable, Codable, Hashable {
    case fullBody = "Tout le corps"
    case chest = "Pectoraux"
    case back = "Dos"
    case shoulders = "Épaules"
    case arms = "Bras"
    case abs = "Abdos"
    case legs = "Jambes"
}

enum TrainingPlace: String, CaseIterable, Codable {
    case gym = "Salle"
    case home = "Maison"
}

struct UserProfile: Codable {
    var level: UserLevel
    var goal: UserGoal
    var sessionDuration: Int
    var priorities: [UserPriority]
    var trainingPlace: TrainingPlace
    var trainingDays: [String]
    var notificationHour: Int
    var notificationMinute: Int
}
