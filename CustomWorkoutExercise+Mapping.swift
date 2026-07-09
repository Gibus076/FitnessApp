//
//  CustomWorkoutExercise+Mapping.swift
//  MuscuApp
//
//  Created by Erwan Leger on 02/04/2026.
//

import Foundation

extension CustomWorkoutExercise {
    var linkedExercise: Exercise? {
        ExerciseLibrary.all.first { $0.name == self.name }
    }
}
