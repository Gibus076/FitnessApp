//
//  WorkoutSessionEntryView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import SwiftUI

struct WorkoutSessionEntryView: View {
    @EnvironmentObject var sessionStore: AppSessionStore

    var body: some View {
        Group {
            if let profile = sessionStore.profile {
                if profile.level == .beginner {
                    WorkoutLevelView(level: "Débutant")
                } else if profile.level == .intermediate {
                    WorkoutLevelView(level: "Intermédiaire")
                } else {
                    CustomWorkoutsView()
                }
            } else {
                WorkoutsView()
            }
        }
        .navigationTitle("Commencer")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.black.ignoresSafeArea())
    }
}

#Preview {
    WorkoutSessionEntryView()
        .environmentObject(AppSessionStore())
}
