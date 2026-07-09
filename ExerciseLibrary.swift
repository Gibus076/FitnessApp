//
//  ExerciseLibrary.swift
//  MuscuApp
//
//  Created by Erwan Leger on 12/03/2026.
//

import Foundation

struct ExerciseLibrary {
    
    private static func ex(
        _ name: String,
        _ category: String,
        _ muscles: String,
        _ equipment: String,
        _ imageName: String
    ) -> Exercise {
        Exercise(
            name: name,
            category: category,
            muscles: muscles,
            equipment: equipment,
            explanation: "Illustration et consignes détaillées à afficher dans la fiche de l’exercice.",
            mistakes: [
                "Amplitude incomplète",
                "Charge trop lourde",
                "Mouvement réalisé avec trop d’élan"
            ],
            imageName: imageName
        )
    }
    
    static let all: [Exercise] = [
        
        // MARK: - Pectoraux
        ex("Développé couché à la barre", "Pectoraux", "Pectoraux, triceps, deltoïdes antérieurs", "Barre, banc", "bench_press_barbell"),
        ex("Développé couché avec haltères", "Pectoraux", "Pectoraux, triceps, deltoïdes antérieurs", "Haltères, banc", "bench_press_dumbbell"),
        ex("Développé incliné à la barre", "Pectoraux", "Haut des pectoraux, triceps, deltoïdes antérieurs", "Barre, banc incliné", "incline_bench_press_barbell"),
        ex("Développé incliné avec haltères", "Pectoraux", "Haut des pectoraux, triceps, deltoïdes antérieurs", "Haltères, banc incliné", "incline_bench_press_dumbbell"),
        ex("Développé décliné à la barre", "Pectoraux", "Bas des pectoraux, triceps", "Barre, banc décliné", "decline_bench_press_barbell"),
        ex("Développé décliné avec haltères", "Pectoraux", "Bas des pectoraux, triceps", "Haltères, banc décliné", "decline_bench_press_dumbbell"),
        ex("Développé assis à la machine convergente", "Pectoraux", "Pectoraux, triceps", "Machine convergente", "chest_press_converging_machine"),
        ex("Développé couché à la machine convergente", "Pectoraux", "Pectoraux, triceps", "Machine convergente", "bench_press_machine"),
        ex("Développé incliné à la machine convergente", "Pectoraux", "Haut des pectoraux, triceps", "Machine convergente", "incline_chest_press_machine"),
        ex("Écarté couché avec haltères", "Pectoraux", "Pectoraux", "Haltères, banc", "dumbbell_fly_flat"),
        ex("Écarté incliné avec haltères", "Pectoraux", "Haut des pectoraux", "Haltères, banc incliné", "dumbbell_fly_incline"),
        ex("Écarté à la poulie vis-à-vis", "Pectoraux", "Pectoraux", "Poulies", "cable_fly"),
        ex("Écarté à la poulie basse", "Pectoraux", "Haut des pectoraux", "Poulies", "low_cable_fly"),
        ex("Pec deck", "Pectoraux", "Pectoraux", "Machine", "pec_deck"),
        ex("Dips prise large buste penché", "Pectoraux", "Pectoraux, triceps", "Barres parallèles", "dips_chest"),
        ex("Pull over avec barre ou haltère", "Pectoraux", "Pectoraux, dorsaux", "Barre ou haltère, banc", "pullover"),
        ex("Pompes", "Pectoraux", "Pectoraux, triceps, gainage", "Poids du corps", "push_up"),
        ex("Pompes pieds surélevés", "Pectoraux", "Haut des pectoraux, triceps", "Poids du corps", "decline_push_up"),
        ex("Pompes serrées", "Pectoraux", "Pectoraux, triceps", "Poids du corps", "close_push_up"),
        
        // MARK: - Deltoïdes
        ex("Développé militaire à la barre", "Deltoïdes", "Deltoïdes, triceps", "Barre", "overhead_press_barbell"),
        ex("Développé militaire avec haltères", "Deltoïdes", "Deltoïdes, triceps", "Haltères", "overhead_press_dumbbell"),
        ex("Développé Arnold", "Deltoïdes", "Deltoïdes, triceps", "Haltères", "arnold_press"),
        ex("Développé assis à la machine", "Deltoïdes", "Deltoïdes, triceps", "Machine", "shoulder_press_machine"),
        ex("Élévations latérales avec haltères", "Deltoïdes", "Deltoïde moyen", "Haltères", "lateral_raise_dumbbell"),
        ex("Élévations latérales à la poulie", "Deltoïdes", "Deltoïde moyen", "Poulie", "lateral_raise_cable"),
        ex("Élévations frontales avec haltères", "Deltoïdes", "Deltoïde antérieur", "Haltères", "front_raise_dumbbell"),
        ex("Élévations frontales à la barre", "Deltoïdes", "Deltoïde antérieur", "Barre", "front_raise_barbell"),
        ex("Élévations frontales à la poulie", "Deltoïdes", "Deltoïde antérieur", "Poulie", "front_raise_cable"),
        ex("Oiseau avec haltères", "Deltoïdes", "Deltoïde postérieur", "Haltères", "rear_delt_fly_dumbbell"),
        ex("Oiseau à la poulie", "Deltoïdes", "Deltoïde postérieur", "Poulie", "rear_delt_fly_cable"),
        ex("Reverse pec deck", "Deltoïdes", "Deltoïde postérieur", "Machine", "reverse_pec_deck"),
        ex("Face pull", "Deltoïdes", "Deltoïde postérieur, trapèzes", "Poulie, corde", "face_pull"),
        ex("Tirage menton à la barre", "Deltoïdes", "Deltoïdes, trapèzes", "Barre", "upright_row"),
        
        // MARK: - Trapèzes
        ex("Shrugs avec haltères", "Trapèzes", "Trapèzes", "Haltères", "shrug_dumbbell"),
        ex("Shrugs à la barre", "Trapèzes", "Trapèzes", "Barre", "shrug_barbell"),
        ex("Shrugs à la poulie", "Trapèzes", "Trapèzes", "Poulie", "shrug_cable"),
        ex("Farmer walk", "Trapèzes", "Trapèzes, prise, gainage", "Haltères ou trap bar", "farmer_walk"),
        ex("Rowing menton", "Trapèzes", "Trapèzes, deltoïdes", "Barre ou haltères", "upright_row_wide"),
        
        // MARK: - Dorsaux
        ex("Tractions en pronation", "Dorsaux", "Dorsaux, biceps", "Barre de traction", "pull_up_pronated"),
        ex("Tractions en supination", "Dorsaux", "Dorsaux, biceps", "Barre de traction", "chin_up"),
        ex("Tractions prise neutre", "Dorsaux", "Dorsaux, biceps", "Barre prise neutre", "neutral_pull_up"),
        ex("Tractions lestées", "Dorsaux", "Dorsaux, biceps", "Barre de traction, lest", "weighted_pull_up"),
        ex("Tirage vertical à la poulie", "Dorsaux", "Dorsaux, biceps", "Poulie haute", "lat_pulldown"),
        ex("Tirage poitrine prise large", "Dorsaux", "Dorsaux, biceps", "Poulie haute", "lat_pulldown_wide"),
        ex("Tirage poitrine prise serrée", "Dorsaux", "Dorsaux, biceps", "Poulie haute", "lat_pulldown_close"),
        ex("Rowing à la barre", "Dorsaux", "Dorsaux, lombaires, biceps", "Barre", "barbell_row"),
        ex("Rowing barre en pronation", "Dorsaux", "Dorsaux, trapèzes, biceps", "Barre", "barbell_row_pronated"),
        ex("Rowing barre en supination", "Dorsaux", "Dorsaux, biceps", "Barre", "barbell_row_supinated"),
        ex("Rowing haltère à un bras", "Dorsaux", "Dorsaux, biceps", "Haltère, banc", "one_arm_dumbbell_row"),
        ex("Rowing poulie basse", "Dorsaux", "Dorsaux, biceps", "Poulie basse", "seated_cable_row"),
        ex("Rowing T-bar", "Dorsaux", "Dorsaux, trapèzes, biceps", "T-bar", "tbar_row"),
        ex("Pull over à la poulie haute", "Dorsaux", "Dorsaux", "Poulie haute", "straight_arm_pulldown"),
        ex("Soulevé de terre", "Dorsaux", "Chaîne postérieure complète", "Barre", "deadlift"),
        ex("Soulevé de terre sumo", "Dorsaux", "Chaîne postérieure complète", "Barre", "sumo_deadlift"),
        ex("Rack pull", "Dorsaux", "Dorsaux, lombaires, trapèzes", "Barre, rack", "rack_pull"),
        
        // MARK: - Triceps
        ex("Barre au front", "Triceps", "Triceps", "Barre EZ, banc", "skullcrusher"),
        ex("Extension triceps à la poulie", "Triceps", "Triceps", "Poulie haute", "triceps_pushdown_bar"),
        ex("Extension triceps corde", "Triceps", "Triceps", "Poulie haute, corde", "triceps_pushdown_rope"),
        ex("Extension haltère au-dessus de la tête", "Triceps", "Triceps", "Haltère", "overhead_triceps_extension"),
        ex("Kickback haltère", "Triceps", "Triceps", "Haltère", "triceps_kickback"),
        ex("Dips triceps", "Triceps", "Triceps", "Barres parallèles", "dips_triceps"),
        ex("Pompes serrées", "Triceps", "Triceps, pectoraux", "Poids du corps", "close_push_up"),
        ex("Développé couché prise serrée", "Triceps", "Triceps, pectoraux", "Barre, banc", "close_grip_bench_press"),
        ex("Extension triceps barre EZ", "Triceps", "Triceps", "Barre EZ", "ez_bar_triceps_extension"),
        ex("Extension poulie un bras", "Triceps", "Triceps", "Poulie", "single_arm_triceps_pushdown"),
        
        // MARK: - Biceps
        ex("Curl à la barre", "Biceps", "Biceps", "Barre", "barbell_curl"),
        ex("Curl à la barre EZ", "Biceps", "Biceps", "Barre EZ", "ez_bar_curl"),
        ex("Curl avec haltères", "Biceps", "Biceps", "Haltères", "dumbbell_curl"),
        ex("Curl alterné", "Biceps", "Biceps", "Haltères", "alternating_dumbbell_curl"),
        ex("Curl incliné", "Biceps", "Biceps", "Haltères, banc incliné", "incline_dumbbell_curl"),
        ex("Curl marteau", "Biceps", "Biceps, brachial, avant-bras", "Haltères", "hammer_curl"),
        ex("Curl pupitre", "Biceps", "Biceps", "Barre EZ ou haltère, pupitre", "preacher_curl"),
        ex("Curl spider", "Biceps", "Biceps", "Barre ou haltères, banc", "spider_curl"),
        ex("Curl concentration", "Biceps", "Biceps", "Haltère", "concentration_curl"),
        ex("Curl à la poulie basse", "Biceps", "Biceps", "Poulie basse", "cable_curl"),
        ex("Curl corde à la poulie", "Biceps", "Biceps, avant-bras", "Poulie basse, corde", "rope_curl"),
        
        // MARK: - Avants-bras
        ex("Curl inversé à la barre", "Avants-bras", "Avant-bras, brachial", "Barre", "reverse_curl_barbell"),
        ex("Curl inversé avec haltères", "Avants-bras", "Avant-bras, brachial", "Haltères", "reverse_curl_dumbbell"),
        ex("Curl poignet à la barre", "Avants-bras", "Fléchisseurs de l’avant-bras", "Barre", "wrist_curl_barbell"),
        ex("Curl poignet avec haltères", "Avants-bras", "Fléchisseurs de l’avant-bras", "Haltères", "wrist_curl_dumbbell"),
        ex("Extension poignets à la barre", "Avants-bras", "Extenseurs de l’avant-bras", "Barre", "reverse_wrist_curl"),
        ex("Extension poignets avec haltères", "Avants-bras", "Extenseurs de l’avant-bras", "Haltères", "reverse_wrist_curl_dumbbell"),
        ex("Farmer walk prise", "Avants-bras", "Prise, avant-bras", "Haltères", "farmer_walk_grip"),
        
        // MARK: - Abdominaux
        ex("Crunch", "Abdominaux", "Abdominaux", "Poids du corps", "crunch"),
        ex("Crunch machine", "Abdominaux", "Abdominaux", "Machine", "machine_crunch"),
        ex("Crunch à la poulie haute", "Abdominaux", "Abdominaux", "Poulie haute", "cable_crunch"),
        ex("Relevés de jambes", "Abdominaux", "Abdominaux", "Poids du corps", "lying_leg_raise"),
        ex("Relevés de jambes suspendu", "Abdominaux", "Abdominaux, fléchisseurs de hanche", "Barre de traction", "hanging_leg_raise"),
        ex("Relevés de bassin", "Abdominaux", "Bas des abdominaux", "Poids du corps", "reverse_crunch"),
        ex("Gainage", "Abdominaux", "Sangle abdominale", "Poids du corps", "plank"),
        ex("Gainage latéral", "Abdominaux", "Obliques, gainage", "Poids du corps", "side_plank"),
        ex("Russian twist", "Abdominaux", "Obliques, abdominaux", "Poids du corps ou disque", "russian_twist"),
        ex("Ab wheel", "Abdominaux", "Abdominaux, gainage", "Roue abdominale", "ab_wheel"),
        ex("Mountain climber", "Abdominaux", "Abdominaux, gainage", "Poids du corps", "mountain_climber"),
        
        // MARK: - Lombaires
        ex("Extension lombaire au banc", "Lombaires", "Lombaires, fessiers", "Banc à lombaires", "hyperextension_bench"),
        ex("Extension lombaire à la machine", "Lombaires", "Lombaires", "Machine", "back_extension_machine"),
        ex("Good morning", "Lombaires", "Lombaires, ischio-jambiers, fessiers", "Barre", "good_morning"),
        ex("Superman", "Lombaires", "Lombaires", "Poids du corps", "superman"),
        ex("Bird dog", "Lombaires", "Lombaires, gainage", "Poids du corps", "bird_dog"),
        
        // MARK: - Fessiers
        ex("Hip thrust", "Fessiers", "Fessiers, ischio-jambiers", "Barre, banc", "hip_thrust"),
        ex("Glute bridge", "Fessiers", "Fessiers", "Barre ou poids du corps", "glute_bridge"),
        ex("Kickback à la poulie", "Fessiers", "Fessiers", "Poulie", "cable_kickback"),
        ex("Kickback machine", "Fessiers", "Fessiers", "Machine", "machine_kickback"),
        ex("Fentes", "Fessiers", "Fessiers, quadriceps", "Barre ou haltères", "lunges"),
        ex("Fentes bulgares", "Fessiers", "Fessiers, quadriceps", "Haltères", "bulgarian_split_squat"),
        ex("Abduction machine", "Fessiers", "Moyen fessier", "Machine", "hip_abduction_machine"),
        ex("Abduction à la poulie", "Fessiers", "Moyen fessier", "Poulie", "hip_abduction_cable"),
        ex("Step up", "Fessiers", "Fessiers, quadriceps", "Haltères, box", "step_up"),
        
        // MARK: - Quadriceps
        ex("Squat à la barre", "Quadriceps", "Quadriceps, fessiers", "Barre", "back_squat"),
        ex("Squat avec haltères", "Quadriceps", "Quadriceps, fessiers", "Haltères", "dumbbell_squat"),
        ex("Front squat", "Quadriceps", "Quadriceps, gainage", "Barre", "front_squat"),
        ex("Hack squat", "Quadriceps", "Quadriceps, fessiers", "Machine", "hack_squat"),
        ex("Presse à cuisses", "Quadriceps", "Quadriceps, fessiers", "Machine", "leg_press"),
        ex("Fentes marchées", "Quadriceps", "Quadriceps, fessiers", "Haltères", "walking_lunge"),
        ex("Fentes bulgares", "Quadriceps", "Quadriceps, fessiers", "Haltères", "bulgarian_split_squat_quads"),
        ex("Leg extension", "Quadriceps", "Quadriceps", "Machine", "leg_extension"),
        ex("Squat sumo", "Quadriceps", "Quadriceps, adducteurs, fessiers", "Barre ou haltère", "sumo_squat"),
        ex("Goblet squat", "Quadriceps", "Quadriceps, gainage", "Haltère", "goblet_squat"),
        
        // MARK: - Ischio-jambiers
        ex("Soulevé de terre roumain", "Ischio-jambiers", "Ischio-jambiers, fessiers", "Barre", "romanian_deadlift"),
        ex("Soulevé de terre jambes tendues", "Ischio-jambiers", "Ischio-jambiers, lombaires", "Barre", "stiff_leg_deadlift"),
        ex("Leg curl allongé", "Ischio-jambiers", "Ischio-jambiers", "Machine", "lying_leg_curl"),
        ex("Leg curl assis", "Ischio-jambiers", "Ischio-jambiers", "Machine", "seated_leg_curl"),
        ex("Leg curl debout", "Ischio-jambiers", "Ischio-jambiers", "Machine", "standing_leg_curl"),
        ex("Good morning", "Ischio-jambiers", "Ischio-jambiers, lombaires", "Barre", "good_morning_hamstrings"),
        ex("Hip hinge", "Ischio-jambiers", "Ischio-jambiers, fessiers", "Poids du corps ou barre", "hip_hinge"),
        
        // MARK: - Mollets
        ex("Mollets debout", "Mollets", "Mollets", "Machine ou step", "standing_calf_raise"),
        ex("Mollets assis", "Mollets", "Mollets", "Machine", "seated_calf_raise"),
        ex("Mollets à la presse", "Mollets", "Mollets", "Presse à cuisses", "calf_raise_leg_press"),
        ex("Mollets unilatéral", "Mollets", "Mollets", "Step ou machine", "single_leg_calf_raise"),
        ex("Donkey calf raise", "Mollets", "Mollets", "Machine ou poids du corps", "donkey_calf_raise")
    ]
    
    static let categories: [String] = [
        "Pectoraux",
        "Deltoïdes",
        "Trapèzes",
        "Dorsaux",
        "Triceps",
        "Biceps",
        "Avants-bras",
        "Abdominaux",
        "Lombaires",
        "Fessiers",
        "Quadriceps",
        "Ischio-jambiers",
        "Mollets"
    ]
}
