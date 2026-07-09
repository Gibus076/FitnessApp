//
//  AddCustomExerciseView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct AddCustomExerciseView: View {
    @Environment(\.dismiss) private var dismiss

    let onAdd: (CustomWorkoutExercise) -> Void

    @State private var selectedExercise: Exercise? = nil
    @State private var sets: String = "3"
    @State private var reps: String = "10"
    @State private var rest: String = "120"

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 22) {
                    Text("Ajouter".localized)
                        .font(.system(size: 34, weight: .heavy))
                        .foregroundColor(.white)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Exercice".localized)
                            .font(.headline)
                            .foregroundColor(.white)

                        Menu {
                            ForEach(ExerciseLibrary.all) { exercise in
                                Button(exercise.name) {
                                    selectedExercise = exercise
                                }
                            }
                        } label: {
                            HStack {
                                Text(selectedExercise?.name ?? "Choisir un exercice".localized)
                                    .foregroundColor(selectedExercise == nil ? .gray : .white)

                                Spacer()

                                Image(systemName: "chevron.down")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }

                    VStack(alignment: .leading, spacing: 16) {
                        Text("Paramètres".localized)
                            .font(.headline)
                            .foregroundColor(.white)

                        customField(title: "Séries".localized, text: $sets)
                        customField(title: "Reps".localized, text: $reps)
                        customField(title: "Repos (sec)".localized, text: $rest)
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    Spacer()

                    HStack(spacing: 12) {
                        Button {
                            dismiss()
                        } label: {
                            Text("Annuler".localized)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.08))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }

                        Button {
                            guard let selectedExercise else { return }

                            let newExercise = CustomWorkoutExercise(
                                name: selectedExercise.name,
                                sets: sets,
                                reps: reps,
                                rest: rest
                            )

                            onAdd(newExercise)
                            dismiss()
                        } label: {
                            Text("Ajouter".localized)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(selectedExercise == nil ? Color.orange.opacity(0.35) : Color.orange)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                        .disabled(selectedExercise == nil)
                    }
                }
                .padding()
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }

    private func customField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)
                .font(.subheadline)

            TextField("", text: text)
                .keyboardType(.numberPad)
                .padding()
                .background(Color.white.opacity(0.05))
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

#Preview {
    AddCustomExerciseView { _ in }
        .preferredColorScheme(.dark)
}
