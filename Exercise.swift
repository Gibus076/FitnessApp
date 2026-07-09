//
//  Exercise.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import Foundation

struct Exercise: Identifiable, Hashable, Codable {
    let id: UUID
    let name: String
    let category: String
    let muscles: String
    let equipment: String
    let explanation: String
    let mistakes: [String]
    let imageName: String

    init(
        id: UUID = UUID(),
        name: String,
        category: String,
        muscles: String,
        equipment: String,
        explanation: String,
        mistakes: [String],
        imageName: String
    ) {
        self.id = id
        self.name = name
        self.category = category
        self.muscles = muscles
        self.equipment = equipment
        self.explanation = explanation
        self.mistakes = mistakes
        self.imageName = imageName
    }
}
