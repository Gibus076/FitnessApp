//
//  ExerciseTechniqueProvider.swift
//  MuscuApp
//
//  Created by Erwan Leger on 29/03/2026.
//

import Foundation

struct ExerciseTechnique {
    let safety: String
    let explanation: String
    let execution: [String]
    let mistakes: [String]
    let tip: String
    let beginnerSets: String
    let beginnerReps: String
    let beginnerRest: String
}

extension Exercise {
    var technique: ExerciseTechnique {
        ExerciseTechniqueProvider.technique(for: self)
    }
}

enum ExerciseTechniqueProvider {
    
    static func technique(for exercise: Exercise) -> ExerciseTechnique {
        let key = exercise.imageName.lowercased()
        
        // Pectoraux
        if key.contains("bench_press_barbell") {
            return benchPressBarbell()
        }
        
        if key.contains("bench_press_dumbbell") {
            return benchPressDumbbell()
        }
        
        if key.contains("incline_bench_press") {
            return inclineBenchPress()
        }
        
        if key.contains("decline_bench_press") {
            return declineBenchPress()
        }
        
        if key.contains("pec_deck") {
            return pecDeck()
        }
        
        if key.contains("fly") {
            return chestFly()
        }
        
        if key.contains("push_up") {
            return pushUp()
        }
        
        // Dos
        if key.contains("pull_up") || key.contains("chin_up") {
            return pullUp()
        }
        
        if key.contains("lat_pulldown") {
            return latPulldown()
        }
        
        if key.contains("barbell_row") {
            return barbellRow()
        }
        
        if key.contains("seated_cable_row") || key.contains("tbar_row") || key.contains("one_arm_dumbbell_row") {
            return seatedRow()
        }
        
        // Épaules
        if key.contains("overhead_press") || key.contains("arnold_press") || key.contains("shoulder_press_machine") {
            return overheadPress()
        }
        
        if key.contains("lateral_raise") {
            return lateralRaise()
        }
        
        if key.contains("front_raise") {
            return frontRaise()
        }
        
        if key.contains("rear_delt") || key.contains("reverse_pec_deck") || key.contains("face_pull") {
            return rearDeltExercise()
        }
        
        // Bras
        if key.contains("hammer_curl") {
            return hammerCurl()
        }
        
        if key.contains("curl") {
            return bicepsCurl()
        }
        
        if key.contains("triceps_pushdown") {
            return tricepsPushdown()
        }
        
        if key.contains("triceps_extension") || key.contains("skullcrusher") || key.contains("dips_triceps") || key.contains("close_grip_bench_press") {
            return tricepsExtension()
        }
        
        // Jambes
        if key.contains("squat") {
            return squat()
        }
        
        if key.contains("leg_press") {
            return legPress()
        }
        
        if key.contains("deadlift") || key.contains("rack_pull") {
            return deadlift()
        }
        
        if key.contains("lunge") || key.contains("step_up") || key.contains("bulgarian_split_squat") {
            return lunges()
        }
        
        if key.contains("leg_extension") {
            return legExtension()
        }
        
        if key.contains("leg_curl") {
            return legCurl()
        }
        
        if key.contains("calf_raise") {
            return calfRaise()
        }
        
        if key.contains("hip_thrust") || key.contains("glute_bridge") || key.contains("kickback") || key.contains("abduction") {
            return glutes()
        }
        
        // Core
        if key.contains("plank") {
            return plank()
        }
        
        if key.contains("crunch") || key.contains("leg_raise") || key.contains("ab_wheel") || key.contains("mountain_climber") {
            return crunch()
        }
        
        if key.contains("russian_twist") {
            return russianTwist()
        }
        
        // Lombaires
        if key.contains("hyperextension") || key.contains("back_extension") || key.contains("good_morning") || key.contains("superman") || key.contains("bird_dog") {
            return lowerBack()
        }
        
        return fallback()
    }
    
    private static func localizedTechnique(
        safety: String,
        explanation: String,
        execution: [String],
        mistakes: [String],
        tip: String,
        beginnerSets: String,
        beginnerReps: String,
        beginnerRest: String
    ) -> ExerciseTechnique {
        ExerciseTechnique(
            safety: safety.localized,
            explanation: explanation.localized,
            execution: execution.map { $0.localized },
            mistakes: mistakes.map { $0.localized },
            tip: tip.localized,
            beginnerSets: beginnerSets.localized,
            beginnerReps: beginnerReps.localized,
            beginnerRest: beginnerRest.localized
        )
    }
    
    // MARK: - Pectoraux
    
    private static func benchPressBarbell() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Commence léger et garde toujours le contrôle du mouvement. Si possible, fais-toi sécuriser.",
            explanation: "Exercice de base pour les pectoraux avec une forte aide des triceps et des épaules.",
            execution: [
                "Allonge-toi sur le banc avec les pieds bien à plat au sol.",
                "Saisis la barre un peu plus large que les épaules.",
                "Descends la barre lentement vers le bas des pectoraux.",
                "Pousse vers le haut sans rebondir ni claquer les coudes."
            ],
            mistakes: [
                "Rebondir la barre sur la poitrine",
                "Décoller les fesses du banc",
                "Prendre trop lourd",
                "Descendre trop vite"
            ],
            tip: "Garde les épaules serrées vers l’arrière pour mieux stabiliser le mouvement.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func benchPressDumbbell() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Commence avec des haltères légers pour bien contrôler la trajectoire.",
            explanation: "Variante du développé couché qui demande plus de stabilité et d’équilibre entre les deux bras.",
            execution: [
                "Allonge-toi sur le banc avec un haltère dans chaque main.",
                "Descends les haltères de chaque côté de la poitrine.",
                "Pousse vers le haut jusqu’à tendre les bras sans cogner les haltères.",
                "Redescends lentement en gardant le contrôle."
            ],
            mistakes: [
                "Prendre trop lourd",
                "Cogner les haltères en haut",
                "Descendre trop vite",
                "Perdre la stabilité des épaules"
            ],
            tip: "Cherche une amplitude propre avant de chercher lourd.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func inclineBenchPress() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne charge pas trop au début pour protéger les épaules.",
            explanation: "Variante inclinée qui met davantage l’accent sur le haut des pectoraux.",
            execution: [
                "Installe-toi sur un banc incliné.",
                "Descends la charge vers le haut de la poitrine.",
                "Garde les poignets dans l’axe et les épaules stables.",
                "Pousse vers le haut en contrôlant."
            ],
            mistakes: [
                "Prendre trop lourd",
                "Incliner le banc trop fortement",
                "Descendre trop vite",
                "Laisser les épaules partir vers l’avant"
            ],
            tip: "Une inclinaison modérée est souvent plus confortable et efficace.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func declineBenchPress() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Assure-toi d’être bien installé avant de commencer le mouvement.",
            explanation: "Variante déclinée qui met davantage l’accent sur le bas des pectoraux.",
            execution: [
                "Installe-toi solidement sur le banc décliné.",
                "Descends la charge de façon contrôlée.",
                "Garde les épaules stables et les poignets alignés.",
                "Pousse vers le haut sans perdre la trajectoire."
            ],
            mistakes: [
                "Perdre la stabilité sur le banc",
                "Prendre trop lourd",
                "Descendre trop vite",
                "Ouvrir excessivement les coudes"
            ],
            tip: "La stabilité de départ est essentielle sur cette variante.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func pecDeck() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne force pas l’amplitude si tu sens l’avant de l’épaule.",
            explanation: "Exercice d’isolation des pectoraux, simple à comprendre pour un débutant.",
            execution: [
                "Assieds-toi correctement sur la machine.",
                "Place les bras ou les mains sur les supports.",
                "Ramène les bras vers le centre en contractant les pectoraux.",
                "Reviens lentement."
            ],
            mistakes: [
                "Prendre trop lourd",
                "Revenir trop vite",
                "Hausser les épaules",
                "Forcer l’amplitude"
            ],
            tip: "Concentre-toi sur la contraction des pectoraux, pas sur la vitesse.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func chestFly() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde toujours une légère flexion des coudes et ne descends pas trop bas.",
            explanation: "Exercice d’isolation pour étirer et contracter les pectoraux.",
            execution: [
                "Place-toi sur le banc ou à la poulie selon la variante.",
                "Ouvre les bras avec contrôle.",
                "Descends jusqu’à sentir un étirement confortable.",
                "Referme les bras lentement."
            ],
            mistakes: [
                "Bras trop tendus",
                "Prendre trop lourd",
                "Transformer le mouvement en développé",
                "Aller trop vite"
            ],
            tip: "Cherche une grande qualité de sensation plutôt qu’une grosse charge.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func pushUp() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le corps gainé et aligné pendant tout le mouvement.",
            explanation: "Exercice au poids du corps pour les pectoraux, triceps et gainage.",
            execution: [
                "Place les mains au sol à une largeur adaptée.",
                "Descends la poitrine vers le sol en contrôlant.",
                "Garde le corps bien droit.",
                "Pousse pour revenir en haut."
            ],
            mistakes: [
                "Creuser le bas du dos",
                "Faire des demi-répétitions",
                "Aller trop vite",
                "Sortir excessivement les coudes"
            ],
            tip: "Mieux vaut moins de répétitions propres que beaucoup de répétitions sales.",
            beginnerSets: "3 séries",
            beginnerReps: "6 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    // MARK: - Dos
    
    private static func pullUp() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Évite de te balancer et garde les épaules sous contrôle.",
            explanation: "Exercice complet du dos avec participation des biceps.",
            execution: [
                "Attrape la barre avec la prise prévue par la variante.",
                "Tire ton corps vers le haut.",
                "Monte en gardant la poitrine ouverte.",
                "Redescends lentement sans te laisser tomber."
            ],
            mistakes: [
                "Se balancer",
                "Monter avec élan",
                "Amplitude trop courte",
                "Descente trop rapide"
            ],
            tip: "Pense à tirer avec les coudes vers le bas.",
            beginnerSets: "3 séries",
            beginnerReps: "4 à 10 répétitions",
            beginnerRest: "2 min"
        )
    }
    
    private static func latPulldown() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne tire jamais derrière la nuque.",
            explanation: "Exercice de tirage vertical à la poulie, très utile pour apprendre à travailler le dos.",
            execution: [
                "Assieds-toi et bloque bien les genoux.",
                "Attrape la barre.",
                "Tire vers le haut de la poitrine.",
                "Remonte lentement sans perdre la posture."
            ],
            mistakes: [
                "Tirer derrière la nuque",
                "Balancer le buste",
                "Prendre trop lourd",
                "Arrondir le dos"
            ],
            tip: "Garde la poitrine sortie pendant tout le tirage.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func barbellRow() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Le dos doit rester droit pendant tout l’exercice.",
            explanation: "Exercice de tirage horizontal pour le dos.",
            execution: [
                "Penche le buste en gardant le dos neutre.",
                "Tire la barre vers toi.",
                "Serre légèrement les omoplates.",
                "Redescends la barre sous contrôle."
            ],
            mistakes: [
                "Arrondir le dos",
                "Utiliser l’élan",
                "Prendre trop lourd",
                "Tirer seulement avec les bras"
            ],
            tip: "Pense à mener le mouvement avec les coudes.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func seatedRow() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le dos droit et ne te jette pas en arrière.",
            explanation: "Variante de rowing assis à la poulie ou sur machine.",
            execution: [
                "Assieds-toi correctement.",
                "Attrape la poignée ou le support.",
                "Tire vers ton ventre ou ton buste selon la machine.",
                "Reviens lentement."
            ],
            mistakes: [
                "Arrondir le dos",
                "Donner de l’élan",
                "Prendre trop lourd",
                "Remonter trop vite"
            ],
            tip: "Cherche un mouvement fluide et contrôlé du début à la fin.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    // MARK: - Épaules
    
    private static func overheadPress() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne cambre pas le bas du dos pour aider la charge.",
            explanation: "Exercice de poussée verticale pour les épaules et les triceps.",
            execution: [
                "Place la charge au niveau des épaules.",
                "Gaine les abdos et les fessiers.",
                "Pousse au-dessus de la tête.",
                "Redescends lentement."
            ],
            mistakes: [
                "Cambrer le dos",
                "Utiliser l’élan",
                "Prendre trop lourd",
                "Descendre trop vite"
            ],
            tip: "Serre fort les abdos pendant toute la série.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func lateralRaise() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Utilise une charge légère et garde le mouvement propre.",
            explanation: "Exercice d’isolation pour le deltoïde moyen.",
            execution: [
                "Tiens les charges le long du corps.",
                "Monte les bras sur les côtés.",
                "Arrête-toi vers la hauteur des épaules.",
                "Redescends lentement."
            ],
            mistakes: [
                "Monter avec élan",
                "Prendre trop lourd",
                "Hausser les épaules",
                "Monter trop haut"
            ],
            tip: "Pense à éloigner les mains du corps, pas à jeter la charge.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "12 à 20 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func frontRaise() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne cambre pas le bas du dos pour monter la charge.",
            explanation: "Exercice d’isolation pour l’avant de l’épaule.",
            execution: [
                "Tiens la charge devant toi.",
                "Monte jusqu’à hauteur d’épaule environ.",
                "Garde le tronc stable.",
                "Redescends lentement."
            ],
            mistakes: [
                "Monter trop haut",
                "Prendre trop lourd",
                "Utiliser l’élan",
                "Cambrer le dos"
            ],
            tip: "Une charge modérée et un mouvement propre donnent un meilleur résultat.",
            beginnerSets: "2 à 3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func rearDeltExercise() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Reste léger et vise le contrôle plutôt que la charge.",
            explanation: "Exercice pour l’arrière de l’épaule et la stabilité du haut du dos.",
            execution: [
                "Place-toi selon la variante choisie.",
                "Ouvre ou tire en gardant les épaules basses.",
                "Contrôle la contraction en fin de mouvement.",
                "Reviens lentement."
            ],
            mistakes: [
                "Hausser les épaules",
                "Utiliser trop lourd",
                "Donner de l’élan",
                "Perdre le contrôle"
            ],
            tip: "L’arrière d’épaule répond mieux à la qualité qu’à la charge.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "12 à 20 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    // MARK: - Bras
    
    private static func bicepsCurl() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne balance pas le buste pour aider la charge.",
            explanation: "Exercice de base pour les biceps.",
            execution: [
                "Tiens la charge devant toi.",
                "Monte en fléchissant les coudes.",
                "Garde les coudes proches du corps.",
                "Redescends lentement."
            ],
            mistakes: [
                "Utiliser l’élan",
                "Prendre trop lourd",
                "Descendre trop vite",
                "Bouger les épaules"
            ],
            tip: "La qualité de la contraction compte plus que la charge.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "8 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func hammerCurl() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde les poignets neutres pendant tout le mouvement.",
            explanation: "Variante de curl en prise marteau pour biceps et avant-bras.",
            execution: [
                "Tiens les haltères paumes face à face.",
                "Monte les charges en gardant la prise neutre.",
                "Garde les coudes près du corps.",
                "Redescends lentement."
            ],
            mistakes: [
                "Balancer le dos",
                "Prendre trop lourd",
                "Tourner les poignets",
                "Descendre trop vite"
            ],
            tip: "Très bon exercice pour épaissir le bras.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "8 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func tricepsPushdown() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde les coudes fixes et les épaules basses.",
            explanation: "Exercice simple et efficace pour les triceps à la poulie.",
            execution: [
                "Place-toi face à la poulie haute.",
                "Garde les coudes collés au corps.",
                "Pousse vers le bas jusqu’à tendre les bras.",
                "Remonte lentement."
            ],
            mistakes: [
                "Bouger les coudes",
                "Balancer le buste",
                "Prendre trop lourd",
                "Revenir trop vite"
            ],
            tip: "Le haut du bras doit presque rester immobile.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func tricepsExtension() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Commence léger pour protéger les coudes.",
            explanation: "Exercice d’isolation des triceps sous différentes variantes.",
            execution: [
                "Place-toi correctement selon la variante.",
                "Garde les coudes stables.",
                "Tends les bras sous contrôle.",
                "Reviens lentement."
            ],
            mistakes: [
                "Ouvrir les coudes",
                "Prendre trop lourd",
                "Utiliser l’élan",
                "Descendre trop vite"
            ],
            tip: "Sur les triceps, la propreté du mouvement est essentielle.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "8 à 15 répétitions",
            beginnerRest: "1 min 15"
        )
    }
    
    // MARK: - Jambes
    
    private static func squat() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le dos droit et les genoux dans l’axe.",
            explanation: "Exercice fondamental pour les jambes et le gainage.",
            execution: [
                "Place-toi les pieds bien ancrés au sol.",
                "Descends en contrôlant.",
                "Garde les genoux alignés avec les pieds.",
                "Pousse dans le sol pour remonter."
            ],
            mistakes: [
                "Genoux qui rentrent",
                "Dos rond",
                "Talons qui se décollent",
                "Prendre trop lourd"
            ],
            tip: "La qualité de la descente détermine souvent la qualité du squat.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func legPress() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne décolle pas le bassin du siège en bas du mouvement.",
            explanation: "Exercice sur machine pour les quadriceps et les fessiers.",
            execution: [
                "Place les pieds sur la plateforme.",
                "Descends sous contrôle.",
                "Garde le bassin collé au siège.",
                "Pousse pour remonter sans verrouiller violemment."
            ],
            mistakes: [
                "Descendre trop bas",
                "Genoux qui rentrent",
                "Prendre trop lourd",
                "Verrouiller brutalement"
            ],
            tip: "Contrôle toute l’amplitude, surtout en bas.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func deadlift() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Le dos neutre est obligatoire du début à la fin.",
            explanation: "Exercice complet pour la chaîne postérieure.",
            execution: [
                "Place la charge au bon endroit avant de démarrer.",
                "Pousse les hanches vers l’arrière et garde le dos droit.",
                "Remonte la charge près du corps.",
                "Redescends sous contrôle."
            ],
            mistakes: [
                "Arrondir le dos",
                "Prendre trop lourd",
                "Tirer uniquement avec le dos",
                "Perdre le gainage"
            ],
            tip: "Gaine fort avant de décoller la charge.",
            beginnerSets: "3 séries",
            beginnerReps: "5 à 8 répétitions",
            beginnerRest: "2 min"
        )
    }
    
    private static func lunges() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le genou aligné avec le pied pendant toute la répétition.",
            explanation: "Exercice unilatéral pour les jambes et les fessiers.",
            execution: [
                "Fais un pas ou place-toi selon la variante.",
                "Descends sous contrôle.",
                "Garde le buste stable.",
                "Pousse pour revenir."
            ],
            mistakes: [
                "Perdre l’équilibre",
                "Genou qui rentre",
                "Aller trop vite",
                "Pas mal ajusté"
            ],
            tip: "Prends ton temps pour bien contrôler la descente.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions par jambe",
            beginnerRest: "1 min 30"
        )
    }
    
    private static func legExtension() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne verrouille pas brutalement le genou en haut du mouvement.",
            explanation: "Exercice d’isolation des quadriceps sur machine.",
            execution: [
                "Installe-toi correctement sur la machine.",
                "Tends les jambes sous contrôle.",
                "Marque une courte pause en haut.",
                "Redescends lentement."
            ],
            mistakes: [
                "Prendre trop lourd",
                "Aller trop vite",
                "Verrouiller violemment",
                "Mauvais réglage"
            ],
            tip: "Une montée contrôlée et une descente lente rendent l’exercice plus efficace.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func legCurl() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Contrôle toujours la descente de la charge.",
            explanation: "Exercice d’isolation des ischio-jambiers.",
            execution: [
                "Installe-toi correctement sur la machine.",
                "Fléchis les jambes sous contrôle.",
                "Contracte en fin de mouvement.",
                "Redescends lentement."
            ],
            mistakes: [
                "Utiliser l’élan",
                "Prendre trop lourd",
                "Amplitude trop courte",
                "Retour trop rapide"
            ],
            tip: "Les ischios répondent bien à une exécution lente et propre.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func calfRaise() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne rebondis pas en bas du mouvement.",
            explanation: "Exercice pour les mollets.",
            execution: [
                "Monte sur les pointes.",
                "Marque une courte pause en haut.",
                "Descends lentement.",
                "Garde l’amplitude propre."
            ],
            mistakes: [
                "Rebondir",
                "Amplitude trop courte",
                "Aller trop vite",
                "Prendre trop lourd"
            ],
            tip: "La pause en haut change beaucoup la qualité du travail.",
            beginnerSets: "3 séries",
            beginnerReps: "12 à 20 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func glutes() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Le mouvement doit venir des hanches, pas du bas du dos.",
            explanation: "Exercice pour les fessiers sous différentes variantes.",
            execution: [
                "Place-toi correctement selon la variante.",
                "Lance le mouvement avec les hanches ou la jambe.",
                "Garde le bassin stable.",
                "Contrôle le retour."
            ],
            mistakes: [
                "Cambrer le dos",
                "Perdre la stabilité",
                "Utiliser trop lourd",
                "Aller trop vite"
            ],
            tip: "Cherche la contraction du fessier avant tout.",
            beginnerSets: "3 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min à 1 min 30"
        )
    }
    
    // MARK: - Core
    
    private static func plank() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le corps aligné et arrête dès que le bas du dos se creuse.",
            explanation: "Exercice de gainage pour la sangle abdominale.",
            execution: [
                "Place-toi en position de planche.",
                "Garde le corps droit.",
                "Contracte les abdos et les fessiers.",
                "Respire en maintenant la position."
            ],
            mistakes: [
                "Creuser le dos",
                "Monter trop les fesses",
                "Relâcher le gainage",
                "Bloquer la respiration"
            ],
            tip: "Contracte les abdos comme si tu allais prendre un coup.",
            beginnerSets: "3 séries",
            beginnerReps: "20 à 60 secondes",
            beginnerRest: "1 min"
        )
    }
    
    private static func crunch() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne tire pas sur la nuque avec les mains.",
            explanation: "Exercice de base pour les abdominaux.",
            execution: [
                "Allonge-toi au sol ou place-toi selon la variante.",
                "Enroule légèrement le buste.",
                "Contracte les abdos.",
                "Redescends lentement."
            ],
            mistakes: [
                "Tirer sur la tête",
                "Utiliser l’élan",
                "Monter trop haut sans contrôle",
                "Aller trop vite"
            ],
            tip: "Un petit mouvement propre est plus efficace qu’un grand mouvement sale.",
            beginnerSets: "3 séries",
            beginnerReps: "12 à 20 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func russianTwist() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Garde le dos droit et tourne avec contrôle.",
            explanation: "Exercice pour les obliques et le gainage rotatif.",
            execution: [
                "Assieds-toi légèrement en arrière.",
                "Tourne le buste d’un côté puis de l’autre.",
                "Garde les abdos engagés.",
                "Contrôle le rythme."
            ],
            mistakes: [
                "Arrondir le dos",
                "Aller trop vite",
                "Bouger seulement les bras",
                "Perdre le gainage"
            ],
            tip: "La qualité de rotation passe avant la vitesse.",
            beginnerSets: "3 séries",
            beginnerReps: "20 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func lowerBack() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Ne cherche pas une hyperextension forcée du bas du dos.",
            explanation: "Exercice pour renforcer la zone lombaire et la stabilité du tronc.",
            execution: [
                "Place-toi correctement selon la variante.",
                "Lance le mouvement avec contrôle.",
                "Reste dans une amplitude propre.",
                "Reviens lentement."
            ],
            mistakes: [
                "Monter trop haut",
                "Aller trop vite",
                "Prendre trop lourd",
                "Perdre le contrôle du tronc"
            ],
            tip: "Sur les lombaires, le contrôle est toujours prioritaire.",
            beginnerSets: "2 à 4 séries",
            beginnerReps: "10 à 15 répétitions",
            beginnerRest: "1 min"
        )
    }
    
    private static func fallback() -> ExerciseTechnique {
        localizedTechnique(
            safety: "Commence léger et garde le contrôle du mouvement.",
            explanation: "Exercice de musculation à réaliser avec une posture propre.",
            execution: [
                "Place-toi correctement avant de commencer.",
                "Exécute le mouvement lentement.",
                "Contrôle toute la trajectoire.",
                "Respire régulièrement."
            ],
            mistakes: [
                "Prendre trop lourd",
                "Aller trop vite",
                "Négliger la posture",
                "Couper l’amplitude"
            ],
            tip: "La qualité du mouvement est toujours prioritaire.",
            beginnerSets: "3 séries",
            beginnerReps: "8 à 12 répétitions",
            beginnerRest: "1 min"
        )
    }
}
