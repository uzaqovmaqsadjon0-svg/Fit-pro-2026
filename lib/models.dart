class Exercise {
  String name;
  int sets;
  int reps;
  int duration;
  bool isCompleted;

  Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    this.duration = 0,
    this.isCompleted = false,
  });
}

class Workout {
  final String id;
  final String title;
  final String category;
  final int calories;
  final int duration;
  final List<Exercise> exercises;
  final String icon;

  Workout({
    required this.id,
    required this.title,
    required this.category,
    required this.calories,
    required this.duration,
    required this.exercises,
    required this.icon,
  });
}

List<Workout> getSampleWorkouts() {
  return [
    // ==================== CORE / QORIN ====================
    Workout(
      id: '1',
      title: 'Qorin mashqlari',
      category: 'Core',
      calories: 180,
      duration: 20,
      icon: '🔥',
      exercises: [
        Exercise(name: 'Crunches', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Leg raises', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Plank', sets: 3, reps: 0, duration: 60),
      ],
    ),
    Workout(
      id: '2',
      title: 'Pres chiqarish',
      category: 'Core',
      calories: 220,
      duration: 25,
      icon: '💪',
      exercises: [
        Exercise(name: 'Bicycle crunches', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Russian twist', sets: 3, reps: 30, duration: 0),
        Exercise(name: 'Mountain climbers', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Reverse crunches', sets: 3, reps: 15, duration: 0),
      ],
    ),
    Workout(
      id: '3',
      title: 'Kuchli pres',
      category: 'Core',
      calories: 250,
      duration: 30,
      icon: '🎯',
      exercises: [
        Exercise(name: 'V-ups', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Flutter kicks', sets: 3, reps: 30, duration: 0),
        Exercise(name: 'Side plank (chap)', sets: 3, reps: 0, duration: 45),
        Exercise(name: 'Side plank (o\'ng)', sets: 3, reps: 0, duration: 45),
        Exercise(name: 'Dead bug', sets: 3, reps: 12, duration: 0),
      ],
    ),
    Workout(
      id: '4',
      title: 'Qorin yog\'ini yoqotish',
      category: 'Core',
      calories: 300,
      duration: 35,
      icon: '⚡',
      exercises: [
        Exercise(name: 'Burpees', sets: 4, reps: 10, duration: 0),
        Exercise(name: 'High knees', sets: 4, reps: 30, duration: 0),
        Exercise(name: 'Heel touch', sets: 3, reps: 20, duration: 0),
        Exercise(name: 'Plank jack', sets: 3, reps: 20, duration: 0),
        Exercise(name: 'Bicycle crunches', sets: 4, reps: 25, duration: 0),
      ],
    ),
    Workout(
      id: '5',
      title: '6 pack abs',
      category: 'Core',
      calories: 280,
      duration: 28,
      icon: '🎁',
      exercises: [
        Exercise(name: 'Hanging leg raises', sets: 4, reps: 12, duration: 0),
        Exercise(name: 'Cable crunches', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Ab wheel rollout', sets: 3, reps: 10, duration: 0),
        Exercise(name: 'L-sit hold', sets: 3, reps: 0, duration: 30),
      ],
    ),

    // ==================== KARDIYO ====================
    Workout(
      id: '6',
      title: 'Tonggi zaryadka',
      category: 'Kardiyo',
      calories: 150,
      duration: 15,
      icon: '🏃',
      exercises: [
        Exercise(name: 'Yugurish joyida', sets: 3, reps: 0, duration: 60),
        Exercise(name: 'Sakrash', sets: 3, reps: 20, duration: 0),
        Exercise(name: 'Oyoq ko\'tarish', sets: 3, reps: 15, duration: 0),
      ],
    ),
    Workout(
      id: '7',
      title: 'HIIT kardiyo',
      category: 'Kardiyo',
      calories: 350,
      duration: 30,
      icon: '⚡',
      exercises: [
        Exercise(name: 'Burpees', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Jump squats', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Mountain climbers', sets: 4, reps: 30, duration: 0),
        Exercise(name: 'Jumping jacks', sets: 4, reps: 40, duration: 0),
      ],
    ),
    Workout(
      id: '8',
      title: 'Yugurish mashqlari',
      category: 'Kardiyo',
      calories: 280,
      duration: 35,
      icon: '👟',
      exercises: [
        Exercise(name: 'Yengil yugurish', sets: 1, reps: 0, duration: 300),
        Exercise(name: 'Sprint', sets: 5, reps: 0, duration: 30),
        Exercise(name: 'Yugurish (o\'rtacha)', sets: 1, reps: 0, duration: 600),
      ],
    ),
    Workout(
      id: '9',
      title: 'Raqs kardiyo',
      category: 'Kardiyo',
      calories: 320,
      duration: 40,
      icon: '💃',
      exercises: [
        Exercise(name: 'Isinish raqsi', sets: 1, reps: 0, duration: 180),
        Exercise(name: 'Asosiy harakatlar', sets: 4, reps: 0, duration: 300),
        Exercise(name: 'Sovutish', sets: 1, reps: 0, duration: 120),
      ],
    ),

    // ==================== KUCH / STRENGTH ====================
    Workout(
      id: '10',
      title: 'Kuch mashqlari',
      category: 'Kuch',
      calories: 250,
      duration: 30,
      icon: '💪',
      exercises: [
        Exercise(name: 'Push-up', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Squat', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Plank', sets: 3, reps: 0, duration: 45),
      ],
    ),
    Workout(
      id: '11',
      title: 'Yuqori tana',
      category: 'Kuch',
      calories: 280,
      duration: 35,
      icon: '🏋️',
      exercises: [
        Exercise(name: 'Push-up', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Triceps dips', sets: 3, reps: 12, duration: 0),
        Exercise(name: 'Pike push-up', sets: 3, reps: 10, duration: 0),
        Exercise(name: 'Superman', sets: 3, reps: 15, duration: 0),
      ],
    ),
    Workout(
      id: '12',
      title: 'Quyi tana',
      category: 'Kuch',
      calories: 320,
      duration: 40,
      icon: '🦵',
      exercises: [
        Exercise(name: 'Squat', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Lunges', sets: 3, reps: 12, duration: 0),
        Exercise(name: 'Glute bridge', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Calf raises', sets: 3, reps: 20, duration: 0),
      ],
    ),
    Workout(
      id: '13',
      title: 'To\'liq tana',
      category: 'Kuch',
      calories: 400,
      duration: 45,
      icon: '🔥',
      exercises: [
        Exercise(name: 'Burpees', sets: 4, reps: 10, duration: 0),
        Exercise(name: 'Push-up', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Squat', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Plank', sets: 3, reps: 0, duration: 60),
        Exercise(name: 'Mountain climbers', sets: 3, reps: 20, duration: 0),
      ],
    ),

    // ==================== YOGA / CHO\'ZILISH ====================
    Workout(
      id: '14',
      title: 'Cho\'zilish',
      category: 'Yoga',
      calories: 100,
      duration: 25,
      icon: '🧘',
      exercises: [
        Exercise(name: 'Cat-Cow', sets: 2, reps: 10, duration: 0),
        Exercise(name: 'Downward dog', sets: 3, reps: 0, duration: 30),
        Exercise(name: 'Child\'s pose', sets: 2, reps: 0, duration: 60),
      ],
    ),
    Workout(
      id: '15',
      title: 'Ertalabki yoga',
      category: 'Yoga',
      calories: 120,
      duration: 30,
      icon: '🌅',
      exercises: [
        Exercise(name: 'Sun salutation', sets: 5, reps: 1, duration: 0),
        Exercise(name: 'Warrior I', sets: 2, reps: 0, duration: 30),
        Exercise(name: 'Tree pose', sets: 2, reps: 0, duration: 30),
        Exercise(name: 'Seated forward fold', sets: 2, reps: 0, duration: 45),
      ],
    ),
    Workout(
      id: '16',
      title: 'Kechki relaksatsiya',
      category: 'Yoga',
      calories: 80,
      duration: 20,
      icon: '🌙',
      exercises: [
        Exercise(name: 'Legs up the wall', sets: 1, reps: 0, duration: 180),
        Exercise(name: 'Reclined butterfly', sets: 1, reps: 0, duration: 120),
        Exercise(name: 'Corpse pose', sets: 1, reps: 0, duration: 300),
      ],
    ),
    Workout(
      id: '17',
      title: 'Flexibility',
      category: 'Yoga',
      calories: 150,
      duration: 35,
      icon: '🤸',
      exercises: [
        Exercise(name: 'Pigeon pose', sets: 2, reps: 0, duration: 60),
        Exercise(name: 'Seated twist', sets: 2, reps: 0, duration: 45),
        Exercise(name: 'Bridge pose', sets: 3, reps: 0, duration: 30),
        Exercise(name: 'Happy baby', sets: 2, reps: 0, duration: 45),
      ],
    ),

    // ==================== MAXSUS ====================
    Workout(
      id: '18',
      title: 'Bo\'yin va yelka',
      category: 'Yoga',
      calories: 90,
      duration: 15,
      icon: '💆',
      exercises: [
        Exercise(name: 'Neck rolls', sets: 2, reps: 10, duration: 0),
        Exercise(name: 'Shoulder shrugs', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Arm circles', sets: 2, reps: 20, duration: 0),
        Exercise(name: 'Eagle arms', sets: 2, reps: 0, duration: 30),
      ],
    ),
    Workout(
      id: '19',
      title: 'Posture tuzatish',
      category: 'Kuch',
      calories: 180,
      duration: 25,
      icon: '📐',
      exercises: [
        Exercise(name: 'Wall angels', sets: 3, reps: 10, duration: 0),
        Exercise(name: 'Band pull-aparts', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Prone Y raises', sets: 3, reps: 12, duration: 0),
        Exercise(name: 'Chin tucks', sets: 3, reps: 10, duration: 0),
      ],
    ),
    Workout(
      id: '20',
      title: 'Beginner friendly',
      category: 'Kardiyo',
      calories: 120,
      duration: 20,
      icon: '🌟',
      exercises: [
        Exercise(name: 'March in place', sets: 3, reps: 0, duration: 60),
        Exercise(name: 'Arm circles', sets: 2, reps: 20, duration: 0),
        Exercise(name: 'Step jacks', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Wall push-ups', sets: 3, reps: 10, duration: 0),
      ],
    ),

    // ==================== YANGI QO'SHILGAN MASHQLAR ====================
    
    // CORE - Qo'shimcha
    Workout(
      id: '21',
      title: 'Tezkor pres',
      category: 'Core',
      calories: 200,
      duration: 15,
      icon: '⏱️',
      exercises: [
        Exercise(name: 'Speed crunches', sets: 4, reps: 25, duration: 0),
        Exercise(name: 'Quick feet', sets: 4, reps: 0, duration: 30),
        Exercise(name: 'Standing oblique crunch', sets: 3, reps: 20, duration: 0),
        Exercise(name: 'Plank up-down', sets: 3, reps: 15, duration: 0),
      ],
    ),
    
    Workout(
      id: '22',
      title: 'Yon qorin mashqlari',
      category: 'Core',
      calories: 190,
      duration: 22,
      icon: '🎯',
      exercises: [
        Exercise(name: 'Side crunches', sets: 3, reps: 20, duration: 0),
        Exercise(name: 'Russian twist', sets: 4, reps: 30, duration: 0),
        Exercise(name: 'Side leg raises', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Windshield wipers', sets: 3, reps: 12, duration: 0),
      ],
    ),

    // KARDIYO - Qo'shimcha
    Workout(
      id: '23',
      title: 'Kickboxing',
      category: 'Kardiyo',
      calories: 380,
      duration: 40,
      icon: '🥊',
      exercises: [
        Exercise(name: 'Jab cross combo', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Front kicks', sets: 3, reps: 15, duration: 0),
        Exercise(name: 'Knee strikes', sets: 4, reps: 20, duration: 0),
        Exercise(name: 'Shadow boxing', sets: 3, reps: 0, duration: 60),
      ],
    ),

    // KUCH - Qo'shimcha
    Workout(
      id: '24',
      title: 'Kuchli oyoqlar',
      category: 'Kuch',
      calories: 340,
      duration: 38,
      icon: '🦵',
      exercises: [
        Exercise(name: 'Bulgarian split squat', sets: 4, reps: 12, duration: 0),
        Exercise(name: 'Sumo squat', sets: 4, reps: 15, duration: 0),
        Exercise(name: 'Jump lunges', sets: 3, reps: 12, duration: 0),
        Exercise(name: 'Wall sit', sets: 3, reps: 0, duration: 45),
        Exercise(name: 'Single leg deadlift', sets: 3, reps: 10, duration: 0),
      ],
    ),

    // YOGA - Qo'shimcha
    Workout(
      id: '25',
      title: 'Kuchli orqa',
      category: 'Yoga',
      calories: 140,
      duration: 25,
      icon: '🧘',
      exercises: [
        Exercise(name: 'Cobra pose', sets: 3, reps: 0, duration: 30),
        Exercise(name: 'Locust pose', sets: 3, reps: 0, duration: 30),
        Exercise(name: 'Bow pose', sets: 2, reps: 0, duration: 30),
        Exercise(name: 'Sphinx pose', sets: 2, reps: 0, duration: 45),
      ],
    ),

    // MAXSUS - Qo'shimcha
    Workout(
      id: '26',
      title: 'Ofisda mashq',
      category: 'Yoga',
      calories: 70,
      duration: 12,
      icon: '💼',
      exercises: [
        Exercise(name: 'Seated twist', sets: 2, reps: 0, duration: 30),
        Exercise(name: 'Neck stretches', sets: 2, reps: 10, duration: 0),
        Exercise(name: 'Wrist circles', sets: 2, reps: 15, duration: 0),
        Exercise(name: 'Seated forward fold', sets: 2, reps: 0, duration: 30),
      ],
    ),
  ];
}
