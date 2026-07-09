//
//  WorkoutSessionView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI
import UIKit

struct WorkoutSessionView: View {
    let workout: Workout

    @Environment(\.dismiss) private var dismiss

    @State private var currentIndex = 0
    @State private var showExerciseSheet = false
    @State private var showFinishedScreen = false

    @State private var enteredWeight = ""
    @State private var enteredNote = ""

    @State private var restSecondsRemaining = 90
    @State private var isRestRunning = false
    @State private var restTimer: Timer?

    private var currentExercise: WorkoutExercise {
        workout.exercises[currentIndex]
    }

    private var linkedExercise: Exercise? {
        currentExercise.linkedExercise
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {

                    VStack(alignment: .leading, spacing: 8) {
                        Text(workout.name)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Exercice".localized + " \(currentIndex + 1) " + "sur".localized + " \(workout.exercises.count)")
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    ProgressView(
                        value: Double(currentIndex + 1),
                        total: Double(workout.exercises.count)
                    )
                    .tint(.orange)

                    VStack(spacing: 14) {
                        Text(currentExercise.name)
                            .font(.system(size: 34, weight: .heavy))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)

                        Text("\(currentExercise.sets) " + "séries".localized + " • \(currentExercise.reps) " + "reps".localized)
                            .font(.title3)
                            .foregroundColor(.gray)

                        if let linkedExercise {
                            if let image = UIImage(named: linkedExercise.imageName) {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 180)
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Description".localized)
                                    .font(.headline)
                                    .foregroundColor(.white)

                                Text(linkedExercise.explanation)
                                    .foregroundColor(.gray)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)

                            Button {
                                showExerciseSheet = true
                            } label: {
                                HStack(spacing: 8) {
                                    Image(systemName: "info.circle.fill")
                                    Text("Voir l’exercice".localized)
                                }
                                .fontWeight(.semibold)
                                .foregroundColor(.black)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(Color.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Suivi".localized)
                            .font(.headline)
                            .foregroundColor(.white)

                        sessionField(
                            title: "Poids utilisé".localized,
                            placeholder: "Ex : 20 kg".localized,
                            text: $enteredWeight
                        )

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Temps de repos".localized)
                                .font(.subheadline)
                                .foregroundColor(.gray)

                            VStack(spacing: 12) {
                                Text(formattedTime(restSecondsRemaining))
                                    .font(.system(size: 34, weight: .bold, design: .rounded))
                                    .foregroundColor(.white)

                                Button {
                                    if isRestRunning {
                                        pauseRestTimer()
                                    } else {
                                        startRestTimer()
                                    }
                                } label: {
                                    Text(isRestRunning ? "Pause".localized : "Lancer le chrono".localized)
                                        .fontWeight(.bold)
                                        .foregroundColor(.black)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.orange)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                }
                            }
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Note".localized)
                                .font(.subheadline)
                                .foregroundColor(.gray)

                            TextEditor(text: $enteredNote)
                                .scrollContentBackground(.hidden)
                                .frame(minHeight: 110)
                                .padding(10)
                                .background(Color.white.opacity(0.05))
                                .foregroundColor(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    HStack(spacing: 12) {
                        if currentIndex > 0 {
                            Button {
                                previousExercise()
                            } label: {
                                Text("Précédent".localized)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.white.opacity(0.08))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                        }

                        Button {
                            nextExercise()
                        } label: {
                            Text(currentIndex < workout.exercises.count - 1 ? "Exercice suivant".localized : "Terminer la séance".localized)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }
                }
                .padding()
            }

            if showFinishedScreen {
                Color.black.opacity(0.75)
                    .ignoresSafeArea()

                VStack(spacing: 18) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 62))
                        .foregroundColor(.orange)

                    Text("Séance terminée".localized)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("\(workout.exercises.count) " + "exercices terminés".localized)
                        .foregroundColor(.gray)

                    Button {
                        dismiss()
                    } label: {
                        Text("Retour".localized)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding(24)
                .frame(maxWidth: 320)
                .background(Color(red: 0.10, green: 0.10, blue: 0.10))
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .padding()
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showExerciseSheet) {
            if let linkedExercise {
                NavigationStack {
                    ExerciseDetailView(exercise: linkedExercise)
                }
            }
        }
        .onDisappear {
            stopRestTimer()
            saveCurrentExerciseData()
        }
        .onAppear {
            loadCurrentExerciseData()
            resetRestTimer()
        }
    }

    private func nextExercise() {
        saveCurrentExerciseData()

        if currentIndex < workout.exercises.count - 1 {
            currentIndex += 1
            loadCurrentExerciseData()
            resetRestTimer()
            startRestTimer()
        } else {
            stopRestTimer()
            showFinishedScreen = true
        }
    }

    private func previousExercise() {
        saveCurrentExerciseData()

        if currentIndex > 0 {
            currentIndex -= 1
            loadCurrentExerciseData()
            resetRestTimer()
        }
    }

    private func startRestTimer() {
        if restSecondsRemaining <= 0 {
            restSecondsRemaining = 90
        }

        stopRestTimer()
        isRestRunning = true

        restTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if restSecondsRemaining > 0 {
                restSecondsRemaining -= 1
            } else {
                stopRestTimer()
                triggerVibration()
            }
        }
    }

    private func pauseRestTimer() {
        stopRestTimer()
    }

    private func resetRestTimer() {
        stopRestTimer()
        restSecondsRemaining = 90
    }

    private func stopRestTimer() {
        restTimer?.invalidate()
        restTimer = nil
        isRestRunning = false
    }

    private func triggerVibration() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }

    private func formattedTime(_ totalSeconds: Int) -> String {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    private func sessionField(title: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.gray)

            TextField(placeholder, text: text)
                .padding()
                .background(Color.white.opacity(0.05))
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    private func weightStorageKey(for exerciseName: String) -> String {
        "last_weight_\(exerciseName)"
    }

    private func noteStorageKey(for exerciseName: String) -> String {
        "last_note_\(exerciseName)"
    }

    private func saveCurrentExerciseData() {
        let trimmedWeight = enteredWeight.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedNote = enteredNote.trimmingCharacters(in: .whitespacesAndNewlines)

        UserDefaults.standard.set(trimmedWeight, forKey: weightStorageKey(for: currentExercise.name))
        UserDefaults.standard.set(trimmedNote, forKey: noteStorageKey(for: currentExercise.name))
    }

    private func loadCurrentExerciseData() {
        enteredWeight = UserDefaults.standard.string(forKey: weightStorageKey(for: currentExercise.name)) ?? ""
        enteredNote = UserDefaults.standard.string(forKey: noteStorageKey(for: currentExercise.name)) ?? ""
    }
}

#Preview {
    NavigationStack {
        WorkoutSessionView(
            workout: Workout(
                name: "Friday • Strong legs",
                level: "Intermediate",
                duration: "45 min",
                exercises: [
                    WorkoutExercise(name: "Barbell squat", sets: 4, reps: "8"),
                    WorkoutExercise(name: "Leg press", sets: 4, reps: "10")
                ]
            )
        )
    }
}
