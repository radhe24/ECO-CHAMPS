import 'package:flutter/material.dart';

class CarbonFootprintQuestionnaireScreen extends StatefulWidget {
  const CarbonFootprintQuestionnaireScreen({super.key});

  @override
  State<CarbonFootprintQuestionnaireScreen> createState() => _CarbonFootprintQuestionnaireScreenState();
}

class QuestionnaireQuestion {
  final String id;
  final String text;
  final List<String> options;
  String? selectedOption;

  QuestionnaireQuestion({
    required this.id,
    required this.text,
    required this.options,
    this.selectedOption,
  });
}

class _CarbonFootprintQuestionnaireScreenState extends State<CarbonFootprintQuestionnaireScreen> {
  int _currentQuestionIndex = 0;
  final List<QuestionnaireQuestion> _questions = [
    QuestionnaireQuestion(
      id: 'q1',
      text: 'How often do you eat meat per week?',
      options: ['Never', 'Rarely (1-2 times)', 'Occasionally (3-4 times)', 'Often (5+ times)'],
    ),
    QuestionnaireQuestion(
      id: 'q2',
      text: 'What is your primary mode of transportation for commuting?',
      options: ['Walk/Cycle', 'Public Transport', 'Electric Vehicle', 'Gasoline Car (Solo)', 'Gasoline Car (Carpool)'],
    ),
    QuestionnaireQuestion(
      id: 'q3',
      text: 'How would you describe your average electricity usage at home?',
      options: ['Very Low', 'Low', 'Average', 'High', 'Very High'],
    ),
    QuestionnaireQuestion(
      id: 'q4',
      text: 'How frequently do you recycle paper, plastic, and glass?',
      options: ['Always', 'Often', 'Sometimes', 'Rarely', 'Never'],
    ),
  ];

  void _nextQuestion() {
    if (_questions[_currentQuestionIndex].selectedOption == null && _questions[_currentQuestionIndex].options.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an option before proceeding.')),
      );
      return;
    }
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      _showResults();
    }
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  void _showResults() {
    int dummyScore = 0;
    for (var q in _questions) {
      if (q.selectedOption != null) {
        dummyScore += q.options.indexOf(q.selectedOption!) + 1;
      }
    }

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) { // Changed context name to avoid conflict
        return AlertDialog(
          title: const Text('Footprint Calculation (Placeholder)'),
          content: Text('Based on your answers, your estimated carbon footprint score is: $dummyScore (lower is better).\n\nThis is a simplified score. More detailed calculation will be implemented.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close dialog using dialogContext
                Navigator.of(context).pop(dummyScore); // Go back from questionnaire screen with the score
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Carbon Footprint Quiz (${_currentQuestionIndex + 1}/${_questions.length})'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: LinearProgressIndicator(
                value: (_currentQuestionIndex + 1) / _questions.length,
                minHeight: 6,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                     Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Text(
                          currentQuestion.text,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...currentQuestion.options.map((option) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4.0),
                          child: RadioListTile<String>(
                            title: Text(option, style: Theme.of(context).textTheme.titleMedium),
                            value: option,
                            groupValue: currentQuestion.selectedOption,
                            onChanged: (String? value) {
                              setState(() {
                                currentQuestion.selectedOption = value;
                              });
                            },
                            activeColor: Theme.of(context).primaryColor,
                          ),
                        );
                      }).toList(),
                  ],
                ),
              )
            ),
            const SizedBox(height: 20), // Spacing before buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                if (_currentQuestionIndex > 0)
                  OutlinedButton.icon(
                    icon: const Icon(Icons.arrow_back_ios_new),
                    label: const Text('Previous'),
                    onPressed: _previousQuestion,
                    style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                  )
                else
                  const SizedBox(width: 48), // Keep space for alignment if first question
                ElevatedButton.icon(
                  icon: Icon(_currentQuestionIndex < _questions.length - 1 ? Icons.arrow_forward_ios_rounded : Icons.check_circle_outline_rounded),
                  label: Text(_currentQuestionIndex < _questions.length - 1 ? 'Next' : 'Finish & See Score'),
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                ),
              ],
            ),
            const SizedBox(height: 20), // Bottom padding
          ],
        ),
      ),
    );
  }
}
