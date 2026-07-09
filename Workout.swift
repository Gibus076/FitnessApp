//
//  Workout.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import Foundation

struct Workout: Identifiable {
    let id = UUID()
    let name: String
    let level: String
    let duration: String
    let exercises: [WorkoutExercise]
}

struct WorkoutExercise: Identifiable {
    let id = UUID()
    let name: String
    let sets: Int
    let reps: String
}
