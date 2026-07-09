//
//  SavedCustomWorkoutsView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 13/03/2026.
//

import SwiftUI

struct SavedCustomWorkoutsView: View {
    @ObservedObject var store: CustomWorkoutStore

    private var today: TrainingDay {
        currentTrainingDay()
    }

    private var todaysWorkouts: [CustomWorkout] {
        store.savedWorkouts.filter { $0.assignedDay == today }
    }

    private var otherWorkouts: [CustomWorkout] {
        store.savedWorkouts.filter { $0.assignedDay != today }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                VStack(alignment: .leading, spacing: 6) {
                    Text("Mes séances".localized)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Accède rapidement à tes entraînements".localized)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                if store.savedWorkouts.isEmpty {
                    emptyState
                } else {
                    if !todaysWorkouts.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Aujourd’hui".localized)
                                .font(.headline)
                                .foregroundColor(.orange)

                            ForEach(todaysWorkouts) { workout in
                                workoutCard(workout: workout, highlight: true)
                            }
                        }
                    }

                    if !otherWorkouts.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Autres jours".localized)
                                .font(.headline)
                                .foregroundColor(.gray)

                            ForEach(otherWorkouts) { workout in
                                workoutCard(workout: workout, highlight: false)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
    }

    private func workoutCard(workout: CustomWorkout, highlight: Bool) -> some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(workout.name)
                        .font(.headline)
                        .foregroundColor(.white)

                    Text("\(workout.exercises.count) \("exercices".localized) • \(workout.assignedDay.rawValue.localized)")
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    if workout.notificationEnabled,
                       let hour = workout.notificationHour,
                       let minute = workout.notificationMinute {
                        infoTag(text: String(format: "\("Rappel".localized) %02d:%02d", hour, minute))
                    }
                }

                Spacer()

                if highlight {
                    Text("AUJOURD’HUI".localized)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 5)
                        .background(Color.orange)
                        .clipShape(Capsule())
                }
            }

            HStack(spacing: 10) {
                NavigationLink {
                    CustomWorkoutSessionView(
                        workoutName: workout.name,
                        exercises: workout.exercises
                    )
                } label: {
                    Text("Lancer".localized)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Button {
                    store.deleteWorkout(workout)
                } label: {
                    Text("Supprimer".localized)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color.white.opacity(0.08))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(highlight ? Color.orange.opacity(0.12) : Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "folder.fill")
                .font(.system(size: 34))
                .foregroundColor(.orange)

            Text("Aucune séance".localized)
                .foregroundColor(.white)
                .font(.headline)

            Text("Crée ta première séance personnalisée".localized)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private func infoTag(text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundColor(.gray)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.08))
            .clipShape(Capsule())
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

#Preview {
    NavigationStack {
        SavedCustomWorkoutsView(store: CustomWorkoutStore())
            .preferredColorScheme(.dark)
    }
}
