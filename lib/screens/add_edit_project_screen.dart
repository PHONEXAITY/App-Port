import 'package:flutter/material.dart';

class AddEditProjectScreen extends StatefulWidget {
  final bool isEdit;
  final String? projectId;

  const AddEditProjectScreen({
    Key? key,
    this.isEdit = false,
    this.projectId,
  }) : super(key: key);

  @override
  State<AddEditProjectScreen> createState() => _AddEditProjectScreenState();
}

class _AddEditProjectScreenState extends State<AddEditProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _longDescriptionController = TextEditingController();
  final _githubController = TextEditingController();
  final _liveUrlController = TextEditingController();

  String _selectedCategory = 'web';
  String _selectedStatus = 'in-progress';
  bool _isFeatured = false;
  List<String> _selectedTechnologies = [];
  
  final List<String> _categories = ['web', 'mobile', 'desktop', 'api', 'other'];
  final List<String> _statuses = ['completed', 'in-progress', 'archived'];
  final List<String> _availableTechnologies = [
    'React',
    'Node.js',
    'Flutter',
    'Firebase',
    'MongoDB',
    'PostgreSQL',
    'Vue.js',
    'Express',
    'Next.js',
    'TypeScript',
    'Python',
    'Django',
    'Docker',
    'AWS',
    'GraphQL',
    'Redis',
    'Tailwind CSS',
    'Material-UI',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _longDescriptionController.dispose();
    _githubController.dispose();
    _liveUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildImagePicker(),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _titleController,
                        label: 'Project Title',
                        hint: 'Enter project title',
                        icon: Icons.title,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter project title';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _descriptionController,
                        label: 'Short Description',
                        hint: 'Brief description of the project',
                        icon: Icons.description,
                        maxLines: 3,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter description';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _longDescriptionController,
                        label: 'Detailed Description',
                        hint: 'Detailed description of the project',
                        icon: Icons.article,
                        maxLines: 6,
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        label: 'Category',
                        value: _selectedCategory,
                        items: _categories,
                        icon: Icons.category,
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildDropdownField(
                        label: 'Status',
                        value: _selectedStatus,
                        items: _statuses,
                        icon: Icons.flag,
                        onChanged: (value) {
                          setState(() {
                            _selectedStatus = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildTechnologiesSelector(),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _githubController,
                        label: 'GitHub URL',
                        hint: 'https://github.com/username/repo',
                        icon: Icons.code,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _liveUrlController,
                        label: 'Live URL',
                        hint: 'https://example.com',
                        icon: Icons.link,
                      ),
                      const SizedBox(height: 20),
                      _buildFeaturedSwitch(),
                      const SizedBox(height: 30),
                      _buildActionButtons(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios),
            color: const Color(0xFF2C3E50),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              widget.isEdit ? 'Edit Project' : 'Add New Project',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePicker() {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E0E0), width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.image_outlined,
            size: 60,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 10),
          Text(
            'Tap to upload thumbnail',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {
              // Handle image picker
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5DBFBB),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            icon: const Icon(Icons.upload, color: Colors.white, size: 18),
            label: const Text(
              'Choose Image',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: TextFormField(
            controller: controller,
            maxLines: maxLines,
            validator: validator,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey[400]),
              prefixIcon: Icon(icon, color: const Color(0xFF5DBFBB)),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: const Color(0xFF5DBFBB)),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
            items: items.map((String item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  item.replaceAll('-', ' ').toUpperCase(),
                  style: const TextStyle(fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildTechnologiesSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Technologies',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_selectedTechnologies.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedTechnologies.map((tech) {
                    return Chip(
                      label: Text(tech),
                      deleteIcon: const Icon(Icons.close, size: 18),
                      onDeleted: () {
                        setState(() {
                          _selectedTechnologies.remove(tech);
                        });
                      },
                      backgroundColor: const Color(0xFF5DBFBB).withOpacity(0.1),
                      labelStyle: const TextStyle(
                        color: Color(0xFF5DBFBB),
                        fontWeight: FontWeight.w600,
                      ),
                    );
                  }).toList(),
                ),
              if (_selectedTechnologies.isNotEmpty) const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => _showTechnologiesDialog(),
                icon: const Icon(Icons.add, size: 20),
                label: const Text('Add Technology'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF5DBFBB),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showTechnologiesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Technologies'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _availableTechnologies.length,
            itemBuilder: (context, index) {
              final tech = _availableTechnologies[index];
              final isSelected = _selectedTechnologies.contains(tech);
              return CheckboxListTile(
                title: Text(tech),
                value: isSelected,
                activeColor: const Color(0xFF5DBFBB),
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _selectedTechnologies.add(tech);
                    } else {
                      _selectedTechnologies.remove(tech);
                    }
                  });
                  Navigator.pop(context);
                  _showTechnologiesDialog();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSwitch() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE74C3C).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.star,
              color: Color(0xFFE74C3C),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Featured Project',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Show this project on homepage',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _isFeatured,
            onChanged: (value) {
              setState(() {
                _isFeatured = value;
              });
            },
            activeColor: const Color(0xFF5DBFBB),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Color(0xFFE0E0E0)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF95A5A6),
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Handle save project
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Project saved successfully!'),
                    backgroundColor: Color(0xFF27AE60),
                  ),
                );
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5DBFBB),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              widget.isEdit ? 'Update' : 'Create',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}