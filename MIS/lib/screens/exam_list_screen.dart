import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatefulWidget {
  const ExamListScreen({super.key});

  @override
  State<ExamListScreen> createState() => _ExamListScreenState();
}

class _ExamListScreenState extends State<ExamListScreen> {
  final List<Exam> _exams = [];

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() {
    _exams.addAll([
      Exam(
        id: '1',
        courseName: 'Mobile Information Systems',
        dateTime: DateTime.now().add(const Duration(days: 3)),
        location: 'Room 2',
        notes: 'Bring student ID',
      ),
      Exam(
        id: '2',
        courseName: 'Software Engineering',
        dateTime: DateTime.now().add(const Duration(days: 7)),
        location: 'Amphitheater A',
        notes: 'Final exam',
      ),
    ]);
  }

  void _addExam(Exam exam) {
    setState(() {
      _exams.add(exam);
      _exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    });
  }

  void _deleteExam(String id) {
    setState(() {
      _exams.removeWhere((exam) => exam.id == id);
    });
  }

  void _editExam(Exam updatedExam) {
    setState(() {
      final index = _exams.indexWhere((exam) => exam.id == updatedExam.id);
      if (index != -1) {
        _exams[index] = updatedExam;
        _exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      }
    });
  }

  List<Exam> get _upcomingExams =>
      _exams.where((exam) => exam.isUpcoming).toList();

  List<Exam> get _pastExams =>
      _exams.where((exam) => !exam.isUpcoming).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Schedule - 221086'),
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('About'),
                  content: const Text('Exam Schedule App - 221086'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _exams.isEmpty
          ? _buildEmptyState()
          : ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (_upcomingExams.isNotEmpty) ...[
            _buildSectionHeader('Upcoming Exams', _upcomingExams.length),
            ..._upcomingExams.map((exam) => ExamCard(
              exam: exam,
              onDelete: () => _deleteExam(exam.id),
            )),
            const SizedBox(height: 24),
          ],
          if (_pastExams.isNotEmpty) ...[
            _buildSectionHeader('Past Exams', _pastExams.length),
            ..._pastExams.map((exam) => ExamCard(
              exam: exam,
              onDelete: () => _deleteExam(exam.id),
            )),
          ],
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => (),
        icon: const Icon(Icons.add),
        label: const Text("Total exams: 5"),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No exams scheduled',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the button below to add your first exam',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, int count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}