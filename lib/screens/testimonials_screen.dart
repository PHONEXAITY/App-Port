import 'package:flutter/material.dart';

class TestimonialsScreen extends StatefulWidget {
  const TestimonialsScreen({Key? key}) : super(key: key);

  @override
  State<TestimonialsScreen> createState() => _TestimonialsScreenState();
}

class _TestimonialsScreenState extends State<TestimonialsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Featured', 'Published', 'Draft'];

  final List<TestimonialItem> _testimonials = [
    TestimonialItem(
      name: 'John Smith',
      role: 'CEO',
      company: 'TechCorp Inc.',
      content:
          'Working with this developer has been an absolute pleasure. The quality of work exceeded our expectations and the project was delivered on time.',
      rating: 5,
      featured: true,
      published: true,
      logo: '',
      image: '',
    ),
    TestimonialItem(
      name: 'Sarah Johnson',
      role: 'Product Manager',
      company: 'StartupXYZ',
      content:
          'Exceptional skills in both frontend and backend development. Highly recommended for any web development project.',
      rating: 5,
      featured: true,
      published: true,
      logo: '',
      image: '',
    ),
    TestimonialItem(
      name: 'Michael Chen',
      role: 'CTO',
      company: 'Digital Solutions',
      content:
          'Professional, responsive, and delivers high-quality code. A true expert in mobile app development.',
      rating: 4,
      featured: false,
      published: true,
      logo: '',
      image: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilterTabs(),
            Expanded(
              child: _buildTestimonialsList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to add testimonial
        },
        backgroundColor: const Color(0xFF5DBFBB),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'New Testimonial',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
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
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios),
                color: const Color(0xFF2C3E50),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Testimonials',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search),
                color: const Color(0xFF5DBFBB),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildStatChip('Total', '15', const Color(0xFF5DBFBB)),
              const SizedBox(width: 10),
              _buildStatChip('Featured', '5', const Color(0xFFF39C12)),
              const SizedBox(width: 10),
              _buildStatChip('Published', '12', const Color(0xFF27AE60)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String label, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              count,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = _selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: FilterChip(
              label: Text(filter),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF5DBFBB),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF2C3E50),
                fontWeight: FontWeight.w600,
              ),
              side: BorderSide(
                color: isSelected
                    ? const Color(0xFF5DBFBB)
                    : const Color(0xFFE0E0E0),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTestimonialsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _testimonials.length,
      itemBuilder: (context, index) {
        final testimonial = _testimonials[index];
        return _buildTestimonialCard(testimonial);
      },
    );
  }

  Widget _buildTestimonialCard(TestimonialItem testimonial) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with badges
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (testimonial.featured)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF39C12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Colors.white, size: 12),
                              SizedBox(width: 4),
                              Text(
                                'Featured',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (testimonial.featured) const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: testimonial.published
                              ? const Color(0xFF27AE60)
                              : const Color(0xFF95A5A6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          testimonial.published ? 'Published' : 'Draft',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit_outlined, color: Color(0xFF5DBFBB)),
                          SizedBox(width: 12),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, color: Color(0xFFE74C3C)),
                          SizedBox(width: 12),
                          Text('Delete'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Quote icon and content
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.format_quote,
                  color: const Color(0xFF5DBFBB).withOpacity(0.3),
                  size: 32,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    testimonial.content,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey[800],
                      height: 1.5,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Rating
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < testimonial.rating
                      ? Icons.star
                      : Icons.star_border,
                  color: const Color(0xFFF39C12),
                  size: 20,
                );
              }),
            ),
            const SizedBox(height: 16),
            
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 12),
            
            // Author info
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: const Color(0xFF5DBFBB),
                  child: Text(
                    testimonial.name[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        testimonial.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2C3E50),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${testimonial.role} at ${testimonial.company}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TestimonialItem {
  final String name;
  final String role;
  final String company;
  final String content;
  final int rating;
  final bool featured;
  final bool published;
  final String logo;
  final String image;

  TestimonialItem({
    required this.name,
    required this.role,
    required this.company,
    required this.content,
    required this.rating,
    required this.featured,
    required this.published,
    required this.logo,
    required this.image,
  });
}