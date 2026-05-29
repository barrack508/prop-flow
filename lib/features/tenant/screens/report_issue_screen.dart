import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:propflow_mobile/core/theme/app_theme.dart';
import 'package:propflow_mobile/core/widgets/animated_fade_in.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final _descriptionController = TextEditingController();
  String? _selectedCategory;

  final List<String> _categories = [
    'Plumbing',
    'Electrical',
    'Leaks',
    'Appliance',
    'Other'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: AppTheme.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Report Issue', 
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...[
              Text('What is wrong?', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text('Select a category and describe the problem', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 32),

              // Category Selection
              Text('Category', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                items: _categories.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                onChanged: (val) => setState(() => _selectedCategory = val),
                decoration: const InputDecoration(
                  hintText: 'Select category',
                  prefixIcon: Icon(LucideIcons.tag, color: AppTheme.primary, size: 20),
                ),
              ),
              const SizedBox(height: 28),

              // Description
              Text('Description', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Describe the issue in detail...',
                ),
              ),
              const SizedBox(height: 32),

              // Photo Upload Placeholder
              Text('Photos', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              _buildPhotoUpload(),
              const SizedBox(height: 48),

              // Submit Button
              ElevatedButton(
                onPressed: () {
                  // TODO: Submit to backend
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Issue reported successfully')),
                  );
                  Navigator.pop(context);
                },
                child: const Text('Submit Report'),
              ),
            ].animateStaggered(),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoUpload() {
    return Container(
      width: double.infinity,
      height: 140,
      decoration: BoxDecoration(
        color: AppTheme.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.12), width: 1.5, style: BorderStyle.solid),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.camera, color: AppTheme.primary.withValues(alpha: 0.6), size: 32),
          const SizedBox(height: 12),
          Text('Upload Photos', style: TextStyle(color: AppTheme.textSecondary, fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }
}
