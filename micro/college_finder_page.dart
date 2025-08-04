import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class CollegeFinderPage extends StatefulWidget {
  @override
  _CollegeFinderPageState createState() => _CollegeFinderPageState();
}

class College {
  final String name;
  final String location;
  final String course;
  final double cutoff;
  final int fees;
  final List<String> tags;
  final double placementRate;
  final double researchScore;

  College({
    required this.name,
    required this.location,
    required this.course,
    required this.cutoff,
    required this.fees,
    required this.tags,
    required this.placementRate,
    required this.researchScore,
  });
}

class CollegePredictor {
  static double predictMatch(College college, {
    required String selectedCourse,
    required String selectedLocation,
    required double percentage,
    required List<String> selectedInterests,
  }) {
    double score = 0.0;
    
    // Course match (40%)
    if (college.course == selectedCourse) {
      score += 40.0;
    }
    
    // Location match (20%)
    if (selectedLocation == 'Any' || college.location == selectedLocation) {
      score += 20.0;
    }
    
    // Academic match (20%)
    if (percentage >= college.cutoff) {
      score += 20.0;
    } else if (percentage >= college.cutoff - 5) {
      score += 10.0; // Partial match if within 5%
    }
    
    // Interests match (20%)
    int matchingInterests = selectedInterests
        .where((interest) => college.tags.contains(interest))
        .length;
    double interestScore = (matchingInterests / selectedInterests.length) * 20.0;
    score += selectedInterests.isEmpty ? 20.0 : interestScore;
    
    // Bonus points
    if (college.placementRate > 90) score += 5.0;
    if (college.researchScore > 90) score += 5.0;
    
    return score.clamp(0.0, 100.0);
  }
}

class _CollegeFinderPageState extends State<CollegeFinderPage> {
  final _formKey = GlobalKey<FormState>();
  String _selectedCourse = '';
  String _selectedLocation = '';
  double _percentage = 0.0;
  List<String> _selectedInterests = [];
  List<Map<String, dynamic>> _recommendedColleges = [];
  bool _isLoading = false;
  late List<String> _featureNames;
  late List<Map<String, dynamic>> _collegeData;
  late Map<String, dynamic> _modelParams;

  // College database
  final List<College> _collegeDatabase = [
    College(
      name: 'IIT Delhi',
      location: 'North India',
      course: 'Computer Science',
      cutoff: 95.0,
      fees: 200000,
      tags: ['Programming', 'Research', 'Innovation', 'Artificial Intelligence'],
      placementRate: 98.0,
      researchScore: 95.0,
    ),
    College(
      name: 'IIT Bombay',
      location: 'West India',
      course: 'Computer Science',
      cutoff: 96.0,
      fees: 210000,
      tags: ['Programming', 'Research', 'Innovation', 'Analytics'],
      placementRate: 97.0,
      researchScore: 96.0,
    ),
    College(
      name: 'IIT Madras',
      location: 'South India',
      course: 'Computer Science',
      cutoff: 94.5,
      fees: 190000,
      tags: ['Programming', 'Research', 'Artificial Intelligence', 'Robotics'],
      placementRate: 96.0,
      researchScore: 97.0,
    ),
    // Add more colleges as needed...
  ];

  @override
  void initState() {
    super.initState();
    _loadModelData();
  }

  Future<void> _loadModelData() async {
    try {
      // Load feature names
      final featuresString = await rootBundle.loadString('assets/feature_names.txt');
      _featureNames = featuresString.split('\n');

      // Load college metadata
      final collegeString = await rootBundle.loadString('assets/college_metadata.json');
      _collegeData = List<Map<String, dynamic>>.from(json.decode(collegeString));

      // Load model parameters (you might need to convert joblib files to a Flutter-friendly format)
      final modelString = await rootBundle.loadString('assets/college_predictor_model.joblib');
      _modelParams = json.decode(modelString);
    } catch (e) {
      print('Error loading model data: $e');
    }
  }

  Future<void> _getCollegeRecommendations() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        final String jsonString = await rootBundle.loadString('assets/college_data.json');
        final data = json.decode(jsonString);
        final List<Map<String, dynamic>> allColleges = List<Map<String, dynamic>>.from(data['colleges']);
        
        // Filter and score colleges based on criteria
        List<Map<String, dynamic>> scoredColleges = allColleges.map((college) {
          double score = 0.0;
          
          // Course match (highest priority)
          if (college['course'] == _selectedCourse) {
            score += 40.0;
          }
          
          // Location match
          if (_selectedLocation == 'Any' || college['location'] == _selectedLocation) {
            score += 20.0;
          }
          
          // Percentage match (within 5% range)
          double collegeCutoff = college['cutoff'].toDouble();
          if (_percentage >= collegeCutoff) {
            score += 25.0;
          } else if (_percentage >= collegeCutoff - 5) {
            score += 15.0;
          }
          
          // Interests match
          List<String> collegeInterests = (college['interests_tags'] as String)
              .toLowerCase()
              .split(',');
          for (String interest in _selectedInterests) {
            if (collegeInterests.contains(interest.toLowerCase())) {
              score += 5.0;
            }
          }
          
          return {
            ...college,
            'score': score,
          };
        }).toList();
        
        // Sort by score and filter out low-scoring colleges
        scoredColleges.sort((a, b) => b['score'].compareTo(a['score']));
        final recommendedColleges = scoredColleges
            .where((college) => college['score'] > 40.0) // Minimum score threshold
            .take(5) // Top 5 recommendations
            .toList();
        
        setState(() {
          _recommendedColleges = recommendedColleges;
        });
        
        if (_recommendedColleges.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No colleges match your criteria. Try adjusting your preferences.')),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading recommendations: ${e.toString()}')),
        );
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('College Finder'),
      ),
      body: _isLoading
          ? CircularProgressIndicator()
          : _recommendedColleges.isEmpty
              ? Text('No recommendations yet.')
              : ListView.builder(
                  itemCount: _recommendedColleges.length,
                  itemBuilder: (context, index) {
                    final college = _recommendedColleges[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: Text(college['name'])),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${(college['score'] as double).toStringAsFixed(1)}% match',
                                style: TextStyle(
                                  color: Colors.blue[700],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text('Location: ${college['location']}, Course: ${college['course']}, Cutoff: ${college['cutoff']}, Fees: ${college['fees']}'),
                      ),
                    );
                  },
                ),
    );
  }
} 