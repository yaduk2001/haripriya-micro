import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class CollegeFinderPage extends StatefulWidget {
  const CollegeFinderPage({super.key});

  @override
  State<CollegeFinderPage> createState() => _CollegeFinderPageState();
}

class _CollegeFinderPageState extends State<CollegeFinderPage> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final _formKey = GlobalKey<FormState>();
  String _selectedCourse = 'Computer Science';
  String _selectedLocation = 'Any';
  double _percentage = 75.0;
  List<String> _selectedInterests = [];
  bool _isLoading = false;

  // Updated college data with more comprehensive entries
  final List<Map<String, dynamic>> _collegeData = [
    // North India Colleges
    {
      'name': 'IIT Delhi',
      'location': 'North India',
      'course': 'Computer Science',
      'cutoff_percentage': 97.5,
      'fees': 200000,
      'interests_tags': 'programming,research,artificial intelligence',
      'ranking': 1,
    },
    {
      'name': 'BITS Pilani',
      'location': 'North India',
      'course': 'Computer Science',
      'cutoff_percentage': 95.0,
      'fees': 250000,
      'interests_tags': 'programming,entrepreneurship,innovation',
      'ranking': 2,
    },
    {
      'name': 'DTU Delhi',
      'location': 'North India',
      'course': 'Computer Science',
      'cutoff_percentage': 93.0,
      'fees': 150000,
      'interests_tags': 'programming,design,innovation',
      'ranking': 3,
    },
    {
      'name': 'IIT Roorkee',
      'location': 'North India',
      'course': 'Mechanical Engineering',
      'cutoff_percentage': 94.0,
      'fees': 200000,
      'interests_tags': 'design,manufacturing,research',
      'ranking': 1,
    },
    {
      'name': 'PEC Chandigarh',
      'location': 'North India',
      'course': 'Electrical Engineering',
      'cutoff_percentage': 91.0,
      'fees': 150000,
      'interests_tags': 'electronics,power systems,design',
      'ranking': 3,
    },

    // South India Colleges
    {
      'name': 'IIT Madras',
      'location': 'South India',
      'course': 'Computer Science',
      'cutoff_percentage': 97.0,
      'fees': 200000,
      'interests_tags': 'programming,research,artificial intelligence',
      'ranking': 1,
    },
    {
      'name': 'IIIT Hyderabad',
      'location': 'South India',
      'course': 'Information Technology',
      'cutoff_percentage': 95.0,
      'fees': 225000,
      'interests_tags': 'programming,artificial intelligence,research',
      'ranking': 2,
    },
    {
      'name': 'NIT Trichy',
      'location': 'South India',
      'course': 'Mechanical Engineering',
      'cutoff_percentage': 92.0,
      'fees': 150000,
      'interests_tags': 'design,manufacturing,robotics',
      'ranking': 3,
    },
    {
      'name': 'VIT Vellore',
      'location': 'South India',
      'course': 'Computer Science',
      'cutoff_percentage': 90.0,
      'fees': 180000,
      'interests_tags': 'programming,design,management',
      'ranking': 4,
    },
    {
      'name': 'Manipal Institute of Technology',
      'location': 'South India',
      'course': 'Civil Engineering',
      'cutoff_percentage': 89.0,
      'fees': 250000,
      'interests_tags': 'construction,design,management',
      'ranking': 5,
    },

    // East India Colleges
    {
      'name': 'IIT Kharagpur',
      'location': 'East India',
      'course': 'Computer Science',
      'cutoff_percentage': 96.5,
      'fees': 200000,
      'interests_tags': 'programming,research,artificial intelligence',
      'ranking': 1,
    },
    {
      'name': 'NIT Durgapur',
      'location': 'East India',
      'course': 'Electrical Engineering',
      'cutoff_percentage': 91.0,
      'fees': 150000,
      'interests_tags': 'electronics,power systems,design',
      'ranking': 2,
    },
    {
      'name': 'Jadavpur University',
      'location': 'East India',
      'course': 'Mechanical Engineering',
      'cutoff_percentage': 90.0,
      'fees': 120000,
      'interests_tags': 'design,manufacturing,research',
      'ranking': 3,
    },
    {
      'name': 'KIIT Bhubaneswar',
      'location': 'East India',
      'course': 'Information Technology',
      'cutoff_percentage': 88.0,
      'fees': 180000,
      'interests_tags': 'programming,management,innovation',
      'ranking': 4,
    },

    // West India Colleges
    {
      'name': 'IIT Bombay',
      'location': 'West India',
      'course': 'Computer Science',
      'cutoff_percentage': 98.0,
      'fees': 200000,
      'interests_tags': 'programming,research,innovation,artificial intelligence',
      'ranking': 1,
    },
    {
      'name': 'VJTI Mumbai',
      'location': 'West India',
      'course': 'Mechanical Engineering',
      'cutoff_percentage': 92.0,
      'fees': 150000,
      'interests_tags': 'design,manufacturing,robotics',
      'ranking': 2,
    },
    {
      'name': 'COEP Pune',
      'location': 'West India',
      'course': 'Information Technology',
      'cutoff_percentage': 91.0,
      'fees': 140000,
      'interests_tags': 'programming,design,innovation',
      'ranking': 3,
    },
    {
      'name': 'ICT Mumbai',
      'location': 'West India',
      'course': 'Chemical Engineering',
      'cutoff_percentage': 93.0,
      'fees': 160000,
      'interests_tags': 'research,innovation,design',
      'ranking': 4,
    },

    // Central India Colleges
    {
      'name': 'IIT Indore',
      'location': 'Central India',
      'course': 'Computer Science',
      'cutoff_percentage': 95.0,
      'fees': 200000,
      'interests_tags': 'programming,research,artificial intelligence',
      'ranking': 1,
    },
    {
      'name': 'NIT Bhopal',
      'location': 'Central India',
      'course': 'Mechanical Engineering',
      'cutoff_percentage': 90.0,
      'fees': 150000,
      'interests_tags': 'design,manufacturing,research',
      'ranking': 2,
    },
    {
      'name': 'IIITDM Jabalpur',
      'location': 'Central India',
      'course': 'Information Technology',
      'cutoff_percentage': 89.0,
      'fees': 160000,
      'interests_tags': 'programming,design,innovation',
      'ranking': 3,
    },
    {
      'name': 'MANIT Bhopal',
      'location': 'Central India',
      'course': 'Civil Engineering',
      'cutoff_percentage': 88.0,
      'fees': 140000,
      'interests_tags': 'construction,design,management',
      'ranking': 4,
    },
  ];

  // Rest of your existing lists
  final List<String> _courses = [
    'Computer Science',
    'Information Technology',
    'Mechanical Engineering',
    'Electrical Engineering',
    'Civil Engineering',
    'Chemical Engineering',
  ];

  final List<String> _locations = [
    'Any',
    'North India',
    'South India',
    'East India',
    'West India',
    'Central India',
  ];

  // Update the interests list to match college tags
  final List<String> _interests = [
    'Programming',
    'Research',
    'Design',
    'Innovation',
    'Artificial Intelligence',
    'Manufacturing',
    'Electronics',
    'Construction',
    'Management',
    'Entrepreneurship',
    'Robotics',
    'Power Systems',
  ];

  void _getCollegeRecommendations() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      try {
        // First try to find colleges matching all criteria
        var recommendations = _collegeData.where((college) {
          final matchesCourse = college['course'] == _selectedCourse;
          final matchesLocation = _selectedLocation == 'Any' || 
                                college['location'] == _selectedLocation;
          final percentageDifference = (college['cutoff_percentage'] as num) - _percentage;
          final meetsPercentage = percentageDifference <= 7; // More lenient percentage criteria
          
          return matchesCourse && matchesLocation && meetsPercentage;
        }).toList();

        // If no matches found and location is specific, try finding colleges with just course match
        if (recommendations.isEmpty && _selectedLocation != 'Any') {
          recommendations = _collegeData.where((college) => 
            college['course'] == _selectedCourse
          ).toList();
        }

        // Calculate match scores
        recommendations = recommendations.map((college) {
          double matchScore = 0.0;
          double locationScore = _selectedLocation == 'Any' || 
                               college['location'] == _selectedLocation ? 1.0 : 0.5;
          
          // Calculate interest match score
          double interestScore = 0.0;
          if (_selectedInterests.isNotEmpty) {
            final collegeInterests = (college['interests_tags'] as String).split(',');
            final commonInterests = _selectedInterests
                .where((interest) => collegeInterests.contains(interest.toLowerCase()))
                .length;
            interestScore = commonInterests / _selectedInterests.length;
          }

          // Calculate percentage match score
          double percentageScore = 1.0 - 
              (((college['cutoff_percentage'] as num) - _percentage).abs() / 100);
          
          // Weighted average of all scores
          matchScore = (locationScore * 0.4) + 
                      (interestScore * 0.3) + 
                      (percentageScore * 0.3);

          return {
            ...college,
            'match_score': matchScore,
          };
        }).toList();

        // Sort by match score
        recommendations.sort((a, b) => 
          (b['match_score'] as double).compareTo(a['match_score'] as double));

        // Take top 5 colleges
        final topRecommendations = recommendations.take(5).toList();

        _showRecommendationsDialog(topRecommendations);
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showRecommendationsDialog(List<Map<String, dynamic>> colleges) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.shade50,
                  Colors.white,
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '🎓 Top College Matches',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 24),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.6,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: colleges.map((college) => TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 500),
                        tween: Tween(begin: 0.0, end: 1.0),
                        builder: (context, value, child) {
                          return Transform.scale(
                            scale: value,
                            child: Opacity(
                              opacity: value,
                              child: Card(
                                margin: const EdgeInsets.only(bottom: 16),
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.white,
                                        Colors.blue.shade50,
                                      ],
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        college['name'],
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      _buildInfoRow(
                                        Icons.location_on,
                                        'Location',
                                        college['location'],
                                      ),
                                      _buildInfoRow(
                                        Icons.school,
                                        'Cutoff',
                                        '${college['cutoff_percentage']}%',
                                      ),
                                      _buildInfoRow(
                                        Icons.currency_rupee,
                                        'Annual Fees',
                                        '₹${college['fees']}',
                                      ),
                                      _buildInfoRow(
                                        Icons.star,
                                        'Match Score',
                                        '${((college['match_score'] as double) * 100).toStringAsFixed(1)}%',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      )).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: TextStyle(
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade50,
              Colors.white,
              Colors.blue.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with animation
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(-1, 0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _controller,
                      curve: Curves.easeOut,
                    )),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.1),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Find Your Perfect College',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Fill in your preferences to get personalized college recommendations',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Course Selection
                  FadeTransition(
                    opacity: _controller,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: DropdownButtonFormField<String>(
                        value: _selectedCourse,
                        decoration: InputDecoration(
                          labelText: 'Select Course',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        items: _courses.map((String course) {
                          return DropdownMenuItem(
                            value: course,
                            child: Text(course),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedCourse = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Location Selection with similar styling
                  FadeTransition(
                    opacity: _controller,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: DropdownButtonFormField<String>(
                        value: _selectedLocation,
                        decoration: InputDecoration(
                          labelText: 'Preferred Location',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        items: _locations.map((String location) {
                          return DropdownMenuItem(
                            value: location,
                            child: Text(location),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedLocation = newValue!;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Percentage Slider
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(1, 0),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _controller,
                      curve: Curves.easeOut,
                    )),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '12th Percentage: ${_percentage.toStringAsFixed(1)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: Colors.blue,
                              inactiveTrackColor: Colors.blue.withOpacity(0.2),
                              thumbColor: Colors.blue,
                              overlayColor: Colors.blue.withOpacity(0.1),
                            ),
                            child: Slider(
                              value: _percentage,
                              min: 35,
                              max: 100,
                              divisions: 65,
                              label: '${_percentage.toStringAsFixed(1)}%',
                              onChanged: (double value) {
                                setState(() {
                                  _percentage = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Interests Section
                  FadeTransition(
                    opacity: _controller,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 5,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Select Your Interests',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _interests.map((interest) {
                              return AnimatedScale(
                                duration: const Duration(milliseconds: 200),
                                scale: _selectedInterests.contains(interest) ? 1.05 : 1.0,
                                child: FilterChip(
                                  label: Text(interest),
                                  selected: _selectedInterests.contains(interest),
                                  selectedColor: Colors.blue.withOpacity(0.2),
                                  checkmarkColor: Colors.blue,
                                  onSelected: (bool selected) {
                                    setState(() {
                                      if (selected) {
                                        _selectedInterests.add(interest);
                                      } else {
                                        _selectedInterests.remove(interest);
                                      }
                                    });
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 1),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(
                      parent: _controller,
                      curve: Curves.easeOut,
                    )),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _getCollegeRecommendations,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                                'Get Recommendations',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
} 