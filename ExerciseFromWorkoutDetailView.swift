//
//  ExerciseFromWorkoutDetailView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct ExerciseFromWorkoutDetailView: View {
    
    let workoutExercise: WorkoutExercise
    
    @State private var weight: String = ""
    @State private var notes: String = ""
    
    var weightKey: String {
        "weight_\(workoutExercise.name)"
    }
    
    var notesKey: String {
        "notes_\(workoutExercise.name)"
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(workoutExercise.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    HStack(spacing: 10) {
                        infoTag(text: "\(workoutExercise.sets) séries")
                        infoTag(text: "\(workoutExercise.reps) reps")
                    }
                }
                
                VStack(alignment: .leading, spacing: 14) {
                    Text("Suivi")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Poids")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
                        HStack(spacing: 12) {
                            Image(systemName: "scalemass.fill")
                                .foregroundColor(.orange)
                            
                            TextField("Ex : 60", text: $weight)
                                .keyboardType(.decimalPad)
                                .foregroundColor(.white)
                                .onChange(of: weight) {
                                    saveWeight()
                                }
                            
                            Text("kg")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding()
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                VStack(alignment: .leading, spacing: 14) {
                    Text("Notes")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    TextEditor(text: $notes)
                        .scrollContentBackground(.hidden)
                        .foregroundColor(.white)
                        .frame(minHeight: 180)
                        .padding(10)
                        .background(Color.white.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .onChange(of: notes) {
                            saveNotes()
                        }
                }
                .padding()
                .background(Color.white.opacity(0.06))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                
                Spacer(minLength: 20)
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            loadWeight()
            loadNotes()
        }
    }
    
    func infoTag(text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundColor(.orange)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.white.opacity(0.06))
            .clipShape(Capsule())
    }
    
    func saveWeight() {
        UserDefaults.standard.set(weight, forKey: weightKey)
    }
    
    func loadWeight() {
        if let saved = UserDefaults.standard.string(forKey: weightKey) {
            weight = saved
        } else {
            weight = ""
        }
    }
    
    func saveNotes() {
        UserDefaults.standard.set(notes, forKey: notesKey)
    }
    
    func loadNotes() {
        if let saved = UserDefaults.standard.string(forKey: notesKey) {
            notes = saved
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseFromWorkoutDetailView(
            workoutExercise: WorkoutExercise(
                name: "Squat",
                sets: 3,
                reps: "10"
            )
        )
    }
}
