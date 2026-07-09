//
//  WorkoutDetailView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct WorkoutDetailView: View {
    let workout: Workout

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                VStack(alignment: .leading, spacing: 12) {
                    Text(workout.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    HStack(spacing: 10) {
                        detailTag(text: workout.level.localized, color: .orange)
                        detailTag(text: workout.duration, color: .gray)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                NavigationLink {
                    WorkoutSessionView(workout: workout)
                } label: {
                    HStack {
                        Spacer()
                        Label("Commencer la séance".localized, systemImage: "play.fill")
                            .font(.headline)
                            .foregroundColor(.black)
                        Spacer()
                    }
                    .padding()
                    .background(Color.orange)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .buttonStyle(.plain)

                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("Exercices".localized)
                            .font(.headline)
                            .foregroundColor(.white)

                        Spacer()

                        Text("\(workout.exercises.count)")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.08))
                            .clipShape(Capsule())
                    }

                    Text("Appuie sur un exercice pour voir les consignes.".localized)
                        .font(.footnote)
                        .foregroundColor(.gray.opacity(0.85))

                    ForEach(workout.exercises) { exercise in
                        if let linkedExercise = exercise.linkedExercise {
                            NavigationLink {
                                ExerciseDetailView(exercise: linkedExercise)
                            } label: {
                                workoutExerciseCard(
                                    exercise: exercise,
                                    isLinked: true
                                )
                            }
                            .buttonStyle(.plain)
                        } else {
                            NavigationLink {
                                ExerciseFromWorkoutDetailView(workoutExercise: exercise)
                            } label: {
                                workoutExerciseCard(
                                    exercise: exercise,
                                    isLinked: false
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }

    func detailTag(text: String, color: Color) -> some View {
        Text(text)
            .font(.caption)
            .foregroundColor(color == .orange ? .orange : .gray)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.06))
            .clipShape(Capsule())
    }

    func workoutExerciseCard(exercise: WorkoutExercise, isLinked: Bool) -> some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.orange.opacity(0.14))
                    .frame(width: 48, height: 48)

                Image(systemName: isLinked ? "figure.strengthtraining.traditional" : "list.bullet.rectangle")
                    .foregroundColor(.orange)
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(exercise.name)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.leading)

                Text("\(exercise.sets) \("séries".localized) • \(exercise.reps) \("reps".localized)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    NavigationStack {
        WorkoutDetailView(
            workout: Workout(
                name: "Monday • Full Body",
                level: "Débutant",
                duration: "45 min",
                exercises: [
                    WorkoutExercise(name: "Pompes", sets: 3, reps: "12"),
                    WorkoutExercise(name: "Crunch", sets: 3, reps: "15")
                ]
            )
        )
    }
}
