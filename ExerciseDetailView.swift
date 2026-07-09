//
//  ExerciseDetailView.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import SwiftUI

struct ExerciseDetailView: View {

    let exercise: Exercise

    var body: some View {
        let tech = exercise.technique

        ScrollView {
            VStack(alignment: .leading, spacing: 14) {

                VStack(alignment: .leading, spacing: 8) {
                    Text(exercise.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Image(exercise.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .frame(height: 280)
                        .scaleEffect(1.18)
                        .clipped()
                        .padding(.top, 4)
                        .padding(.bottom, 8)

                    HStack(spacing: 10) {
                        detailTag(text: exercise.category, color: .orange)
                        detailTag(text: exercise.equipment, color: .gray)
                    }
                }

                detailCard(
                    title: "Muscles travaillés".localized,
                    icon: "figure.strengthtraining.traditional"
                ) {
                    Text(exercise.muscles)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }

                detailCard(
                    title: "Sécurité".localized,
                    icon: "shield.fill"
                ) {
                    Text(tech.safety)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }

                detailCard(
                    title: "Explication".localized,
                    icon: "text.alignleft"
                ) {
                    Text(tech.explanation)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }

                detailCard(
                    title: "Exécution".localized,
                    icon: "list.bullet"
                ) {
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(tech.execution, id: \.self) { step in
                            HStack(alignment: .top, spacing: 10) {
                                Circle()
                                    .fill(Color.orange)
                                    .frame(width: 7, height: 7)
                                    .padding(.top, 6)

                                Text(step)
                                    .foregroundColor(.white)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }

                detailCard(
                    title: "Erreurs à éviter".localized,
                    icon: "exclamationmark.triangle.fill"
                ) {
                    VStack(alignment: .leading, spacing: 10) {
                        ForEach(tech.mistakes, id: \.self) { mistake in
                            HStack(alignment: .top, spacing: 10) {
                                Circle()
                                    .fill(Color.orange)
                                    .frame(width: 7, height: 7)
                                    .padding(.top, 6)

                                Text(mistake)
                                    .foregroundColor(.white)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }

                detailCard(
                    title: "Astuce".localized,
                    icon: "lightbulb.fill"
                ) {
                    Text(tech.tip)
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }

                detailCard(
                    title: "Recommandation débutant".localized,
                    icon: "figure.walk"
                ) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\("Séries".localized) : \(tech.beginnerSets)")
                            .foregroundColor(.white)

                        Text("\("Répétitions".localized) : \(tech.beginnerReps)")
                            .foregroundColor(.white)

                        Text("\("Repos".localized) : \(tech.beginnerRest)")
                            .foregroundColor(.white)
                    }
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Exercice".localized)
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

    func detailCard<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(.orange)

                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
            }

            content()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

#Preview {
    NavigationStack {
        ExerciseDetailView(
            exercise: Exercise(
                name: "Incline barbell press",
                category: "Chest",
                muscles: "Upper chest, triceps, front delts",
                equipment: "Barbell, incline bench",
                explanation: "",
                mistakes: [],
                imageName: "incline_bench_press_barbell"
            )
        )
    }
}
