//
//  WorkoutExercise+Mapping.swift
//  MuscuApp
//
//  Created by Erwan Leger on 31/03/2026.
//

import Foundation

extension WorkoutExercise {
    var linkedExercise: Exercise? {
        ExerciseLibrary.all.first { $0.name == self.name }
    }
}
