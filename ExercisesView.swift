//
//  ExercisesView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct ExercisesView: View {
    @Environment(\.dismiss) private var dismiss

    private let groups: [(title: String, categories: [String])] = [
        ("Pectoraux", ["Pectoraux"]),
        ("Dos", ["Dorsaux", "Trapèzes", "Lombaires"]),
        ("Épaules", ["Deltoïdes"]),
        ("Bras", ["Biceps", "Triceps", "Avants-bras"]),
        ("Abdominaux", ["Abdominaux"]),
        ("Jambes", ["Quadriceps", "Ischio-jambiers", "Fessiers", "Mollets"])
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    Text("Exercises".localized)
                        .font(.system(size: 34, weight: .heavy))
                        .foregroundColor(.white)

                    ForEach(groups, id: \.title) { group in
                        let exercises = ExerciseLibrary.all.filter { exercise in
                            group.categories.contains(exercise.category)
                        }

                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Text(group.title.localized)
                                    .font(.title2.bold())
                                    .foregroundColor(.white)

                                Spacer()

                                Text("\(exercises.count)")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundColor(.gray)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 7)
                                    .background(Color.white.opacity(0.06))
                                    .clipShape(Capsule())
                            }

                            if exercises.isEmpty {
                                Text("No exercise".localized)
                                    .foregroundColor(.gray)
                            } else {
                                VStack(spacing: 14) {
                                    ForEach(exercises) { exercise in
                                        NavigationLink {
                                            ExerciseDetailView(exercise: exercise)
                                        } label: {
                                            HStack(spacing: 16) {
                                                Image(exercise.imageName)
                                                    .resizable()
                                                    .scaledToFit()
                                                    .frame(width: 52, height: 52)

                                                VStack(alignment: .leading, spacing: 6) {
                                                    Text(exercise.name.localized)
                                                        .font(.headline)
                                                        .foregroundColor(.white)
                                                        .multilineTextAlignment(.leading)

                                                    Text("\(exercise.category.localized) • \(exercise.equipment.localized)")
                                                        .font(.subheadline)
                                                        .foregroundColor(.gray)
                                                        .multilineTextAlignment(.leading)
                                                }

                                                Spacer()

                                                Image(systemName: "chevron.right")
                                                    .foregroundColor(.gray)
                                            }
                                            .padding(18)
                                            .background(Color.white.opacity(0.05))
                                            .clipShape(RoundedRectangle(cornerRadius: 22))
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(20)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.08))
                            .frame(width: 40, height: 40)

                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                            .font(.headline)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        ExercisesView()
            .preferredColorScheme(.dark)
    }
}
