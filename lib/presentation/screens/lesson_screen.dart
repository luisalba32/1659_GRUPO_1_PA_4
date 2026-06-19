import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui';
import '../../presentation/providers/user_progress_notifier.dart';

class LessonScreen extends ConsumerStatefulWidget {
  final String lessonId;
  const LessonScreen({Key? key, required this.lessonId}) : super(key: key);

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  // Activity selections
  final Map<String, String?> _activitySelections = {};
  // Quiz answers (3 questions)
  final List<int?> _quizAnswers = List.filled(3, null);
  // Reflection controller
  final TextEditingController _reflectionCtrl = TextEditingController();
  // Stage of lesson flow
  int _stage = 0; // 0-steps,1-activity,2-quiz,3-reflection,4-feedback

  // Lesson content definitions
  final List<String> _steps = [
    'Historia: Bienvenido al mundo de la IA.',
    'Concepto: ¿Qué es la Inteligencia Artificial?',
    'Ejemplo práctico: Reconocimiento de imágenes simple.',
    'Actividad: Clasifica acciones según su naturaleza.',
    'Quiz rápido: Evalúa lo aprendido.',
    'Reflexión: Expresa lo que entendiste.',
    'Feedback de LAG: Comentario motivador.',
    'Recompensa: +50 XP',
  ];

  final List<String> _activityItems = [
    'Resolver un problema nuevo.',
    'Recordar una ruta conocida.',
    'Calcular una suma muy grande.',
    'Aprender de un error.',
    'Seguir una instrucción repetida.',
  ];

  final List<List<String>> _quizOptions = [
    ['Aprender', 'Memorizar', 'Repetir'],
    ['Adaptarse', 'Obedecer', 'Ignorar'],
    ['Crear', 'Resolver', 'Descansar'],
  ];

  final List<int> _quizCorrect = [0, 0, 1]; // índices of correct answers

  int get _quizScore => _quizAnswers.where((a) => a != null && a == _quizCorrect[_quizAnswers.indexOf(a)]).length;

  String get _lagFeedback {
    if (_quizScore == 3) {
      return "Buen comienzo. Ya entendiste que la inteligencia no es solo saber datos: también es aprender qué hacer con ellos.";
    }
    if (_quizScore == 2) {
      return "Vas bien. Entendiste parte del patrón. Ahora recuerda: inteligencia también significa adaptarse cuando las cosas cambian.";
    }
    return "No pasa nada. La primera misión no era demostrar que ya sabías. Era empezar a descubrir cómo pensar mejor. Probemos otra vez desde otro ángulo.";
  }

  void _nextStage() => setState(() => _stage++);

  @override
  void dispose() {
    _reflectionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lessonTitle = 'Lección ${widget.lessonId}: ¿Qué es inteligencia?';
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(lessonTitle, style: const TextStyle(fontFamily: 'Outfit')),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/world'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _buildStage(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStage(BuildContext context) {
    switch (_stage) {
      case 0:
        return _buildSteps();
      case 1:
        return _buildActivity();
      case 2:
        return _buildQuiz();
      case 3:
        return _buildReflection();
      case 4:
        return _buildFeedbackAndReward();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildSteps() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: _steps.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: Text(_steps[i], style: const TextStyle(color: Colors.white70, fontSize: 16)),
          ),
        ),
        ElevatedButton.icon(
          onPressed: _nextStage,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Comenzar actividad'),
          style: ElevatedButton.styleFrom(primary: const Color(0xFF0A6E6E)),
        ),
      ],
    );
  }

  Widget _buildActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Clasifica cada acción:', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: _activityItems.length,
            itemBuilder: (context, i) {
              final item = _activityItems[i];
              return Card(
                color: Colors.white.withOpacity(0.09),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item, style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 8),
                      RadioListTile<String>(
                        title: const Text('Acción humana inteligente'),
                        value: 'human',
                        groupValue: _activitySelections[item],
                        onChanged: (v) => setState(() => _activitySelections[item] = v),
                        activeColor: Colors.amber,
                        textColor: Colors.white70,
                      ),
                      RadioListTile<String>(
                        title: const Text('Acción automática de máquina'),
                        value: 'machine',
                        groupValue: _activitySelections[item],
                        onChanged: (v) => setState(() => _activitySelections[item] = v),
                        activeColor: Colors.amber,
                        textColor: Colors.white70,
                      ),
                      RadioListTile<String>(
                        title: const Text('Puede ser ambas'),
                        value: 'both',
                        groupValue: _activitySelections[item],
                        onChanged: (v) => setState(() => _activitySelections[item] = v),
                        activeColor: Colors.amber,
                        textColor: Colors.white70,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        ElevatedButton.icon(
          onPressed: _nextStage,
          icon: const Icon(Icons.quiz),
          label: const Text('Continuar al Quiz'),
          style: ElevatedButton.styleFrom(primary: const Color(0xFF0A6E6E)),
        ),
      ],
    );
  }

  Widget _buildQuiz() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quiz rápido', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: _quizOptions.length,
            itemBuilder: (context, q) {
              return Card(
                color: Colors.white.withOpacity(0.09),
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Pregunta ${q + 1}', style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 8),
                      ...List.generate(_quizOptions[q].length, (a) => RadioListTile<int>(
                        title: Text(_quizOptions[q][a], style: const TextStyle(color: Colors.white70)),
                        value: a,
                        groupValue: _quizAnswers[q],
                        onChanged: (v) => setState(() => _quizAnswers[q] = v),
                        activeColor: Colors.amber,
                      )),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        ElevatedButton.icon(
          onPressed: _nextStage,
          icon: const Icon(Icons.edit),
          label: const Text('Reflexionar'),
          style: ElevatedButton.styleFrom(primary: const Color(0xFF0A6E6E)),
        ),
      ],
    );
  }

  Widget _buildReflection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Reflexión', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Text('Con tus propias palabras, ¿qué crees que aprendiste?', style: TextStyle(color: Colors.white70)),
        const SizedBox(height: 8),
        TextField(
          controller: _reflectionCtrl,
          maxLines: 4,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.09),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        const Spacer(),
        ElevatedButton.icon(
          onPressed: _nextStage,
          icon: const Icon(Icons.feedback),
          label: const Text('Ver feedback de LAG'),
          style: ElevatedButton.styleFrom(primary: const Color(0xFF0A6E6E)),
        ),
      ],
    );
  }

  Widget _buildFeedbackAndReward() {
    // Guardar progreso y recompensar 50 XP
    ref.read(userProgressProvider.notifier)
      ..addXp(50)
      ..completeLesson(widget.lessonId);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.star, size: 64, color: Colors.amber),
        const SizedBox(height: 12),
        const Text('Feedback de LAG', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text(_lagFeedback, style: const TextStyle(color: Colors.white70, fontSize: 16), textAlign: TextAlign.center),
        const SizedBox(height: 24),
        const Text('¡Ganaste +50 XP!', style: TextStyle(color: Colors.amberAccent, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => context.go('/world'),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Volver al mapa'),
          style: ElevatedButton.styleFrom(primary: const Color(0xFF0A6E6E)),
        ),
      ],
    );
  }
}
