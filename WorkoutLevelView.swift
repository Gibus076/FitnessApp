//
//  WorkoutLevelView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct WorkoutLevelView: View {
    let level: String
    @EnvironmentObject var sessionStore: AppSessionStore

    private var workouts: [Workout] {
        guard let profile = sessionStore.profile else { return [] }
        return WorkoutGenerator.workouts(for: profile)
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text(level)
                        .font(.system(size: 34, weight: .heavy))
                        .foregroundColor(.white)

                    Text("Ton programme de la semaine".localized)
                        .font(.title3)
                        .foregroundColor(.gray)

                    Text("Ton planning".localized)
                        .font(.title2.bold())
                        .foregroundColor(.white)

                    VStack(spacing: 16) {
                        ForEach(workouts) { workout in
                            NavigationLink {
                                WorkoutDetailView(workout: workout)
                            } label: {
                                HStack(spacing: 16) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 18)
                                            .fill(Color.orange.opacity(0.20))
                                            .frame(width: 86, height: 86)

                                        Image(systemName: "figure.strengthtraining.traditional")
                                            .font(.system(size: 28))
                                            .foregroundColor(.orange)
                                    }

                                    VStack(alignment: .leading, spacing: 10) {
                                        Text(workout.name)
                                            .font(.title3.weight(.bold))
                                            .foregroundColor(.white)
                                            .multilineTextAlignment(.leading)

                                        HStack(spacing: 10) {
                                            infoPill(workout.duration)
                                            infoPill("\(workout.exercises.count) \("exos".localized)")
                                        }
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .font(.title3)
                                        .foregroundColor(.gray)
                                }
                                .padding(20)
                                .background(Color.white.opacity(0.05))
                                .clipShape(RoundedRectangle(cornerRadius: 28))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    private func infoPill(_ text: String) -> some View {
        Text(text)
            .font(.subheadline.weight(.medium))
            .foregroundColor(.gray)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(Color.white.opacity(0.06))
            .clipShape(Capsule())
    }
}

#Preview {
    NavigationStack {
        WorkoutLevelView(level: "Intermediate")
            .environmentObject(AppSessionStore())
            .preferredColorScheme(.dark)
    }
}
