//
//  CreateCustomWorkoutView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 13/03/2026.
//

import SwiftUI

struct CreateCustomWorkoutView: View {
    @ObservedObject var store: CustomWorkoutStore

    @State private var workoutName = ""
    @State private var selectedDay: TrainingDay = .lundi
    @State private var exercises: [CustomWorkoutExercise] = []

    @State private var notificationEnabled = false
    @State private var notificationTime = defaultNotificationDate()

    @State private var showAddExercise = false
    @State private var showDuplicateNameAlert = false
    @State private var showSavedAlert = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                VStack(alignment: .leading, spacing: 6) {
                    Text("Créer une séance".localized)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Compose ta séance et assigne-la à un jour précis.".localized)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Nom de la séance".localized)
                        .font(.headline)
                        .foregroundColor(.white)

                    TextField("Ex : Push perso".localized, text: $workoutName)
                        .padding()
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .foregroundColor(.white)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Jour de la séance".localized)
                        .font(.headline)
                        .foregroundColor(.white)

                    Menu {
                        ForEach(TrainingDay.allCases) { day in
                            Button(day.rawValue.localized) {
                                selectedDay = day
                            }
                        }
                    } label: {
                        HStack {
                            Text(selectedDay.rawValue.localized)
                                .foregroundColor(.white)

                            Spacer()

                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Toggle(isOn: $notificationEnabled) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Activer un rappel".localized)
                                .foregroundColor(.white)
                                .font(.headline)

                            Text("Optionnel pour cette séance".localized)
                                .foregroundColor(.gray)
                                .font(.subheadline)
                        }
                    }
                    .tint(.orange)

                    if notificationEnabled {
                        DatePicker(
                            "Heure du rappel".localized,
                            selection: $notificationTime,
                            displayedComponents: .hourAndMinute
                        )
                        .colorScheme(.dark)
                        .foregroundColor(.white)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 18))

                Button {
                    showAddExercise = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Ajouter un exercice".localized)
                    }
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }

                if exercises.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "dumbbell.fill")
                            .font(.system(size: 34))
                            .foregroundColor(.orange)

                        Text("Aucun exercice".localized)
                            .foregroundColor(.white)
                            .font(.headline)

                        Text("Ajoute tes exercices pour créer ta séance.".localized)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Exercices de la séance".localized)
                            .font(.headline)
                            .foregroundColor(.white)

                        ForEach($exercises) { $exercise in
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    Text(exercise.name)
                                        .font(.headline)
                                        .foregroundColor(.white)

                                    Spacer()

                                    Button(role: .destructive) {
                                        removeExercise(exercise.id)
                                    } label: {
                                        Image(systemName: "trash")
                                            .foregroundColor(.red)
                                    }
                                }

                                HStack(spacing: 10) {
                                    customField(title: "Séries".localized, text: $exercise.sets)
                                    customField(title: "Reps".localized, text: $exercise.reps)
                                    customField(title: "Repos".localized, text: $exercise.rest)
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        }
                    }
                }

                if !exercises.isEmpty {
                    Button {
                        saveWorkout()
                    } label: {
                        HStack {
                            Spacer()
                            Text("Sauvegarder la séance".localized)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                            Spacer()
                        }
                        .padding()
                        .background(Color.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .sheet(isPresented: $showAddExercise) {
            AddCustomExerciseView { newExercise in
                exercises.append(newExercise)
            }
        }
        .alert("Nom déjà utilisé".localized, isPresented: $showDuplicateNameAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Choisis un autre nom pour ta séance.".localized)
        }
        .alert("Séance sauvegardée".localized, isPresented: $showSavedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Ta séance personnalisée a bien été enregistrée.".localized)
        }
    }

    func customField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            TextField("", text: text)
                .padding(10)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .foregroundColor(.white)
        }
    }

    func removeExercise(_ id: UUID) {
        exercises.removeAll { $0.id == id }
    }

    func saveWorkout() {
        let trimmedName = workoutName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty, !exercises.isEmpty else { return }

        let components = Calendar.current.dateComponents([.hour, .minute], from: notificationTime)

        let workout = CustomWorkout(
            name: trimmedName,
            assignedDay: selectedDay,
            exercises: exercises,
            notificationEnabled: notificationEnabled,
            notificationHour: notificationEnabled ? components.hour : nil,
            notificationMinute: notificationEnabled ? components.minute : nil
        )

        let didSave = store.addWorkout(workout)

        if didSave {
            showSavedAlert = true
            workoutName = ""
            selectedDay = .lundi
            exercises = []
            notificationEnabled = false
            notificationTime = Self.defaultNotificationDate()
        } else {
            showDuplicateNameAlert = true
        }
    }

    private static func defaultNotificationDate() -> Date {
        var components = DateComponents()
        components.hour = 18
        components.minute = 0
        return Calendar.current.date(from: components) ?? Date()
    }
}

#Preview {
    NavigationStack {
        CreateCustomWorkoutView(store: CustomWorkoutStore())
            .preferredColorScheme(.dark)
    }
}
