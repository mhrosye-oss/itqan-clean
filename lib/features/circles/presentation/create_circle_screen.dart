import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/colors.dart';
import '../domain/circles_providers.dart';

class CreateCircleScreen extends ConsumerStatefulWidget {
  const CreateCircleScreen({super.key});

  @override
  ConsumerState<CreateCircleScreen> createState() => _CreateCircleScreenState();
}

class _CreateCircleScreenState extends ConsumerState<CreateCircleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  CircleType? _selectedType;
  String _privacyMode = 'private'; // 'private' or 'public'
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedType == null) {
      setState(() => _errorMessage = 'يرجى اختيار نوع الدائرة');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final api = ref.read(circlesApiProvider);
      final newCircle = await api.createCircle(
        name: _nameController.text.trim(),
        type: _selectedType!,
        description: _descriptionController.text.trim().isNotEmpty
            ? _descriptionController.text.trim()
            : null,
        privacyMode: _privacyMode,
      );

      if (mounted) {
        ref.read(myCirclesProvider.notifier).addCircle(newCircle);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ تم إنشاء الدائرة بنجاح'),
            backgroundColor: ItqanColors.emerald,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context, true);
      }
    } on CirclesApiException catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.message;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message),
            backgroundColor: ItqanColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _errorMessage = 'حدث خطأ، حاول مرة أخرى';
        });
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final typesAsync = ref.watch(circleTypesProvider);

    return Scaffold(
      backgroundColor: ItqanColors.cream,
      appBar: AppBar(
        backgroundColor: ItqanColors.cream,
        elevation: 0,
        title: const Text(
          'إنشاء دائرة جديدة',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: ItqanColors.ink,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Intro card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ItqanColors.emerald.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: ItqanColors.emerald.withValues(alpha: 0.2),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.diversity_1_rounded,
                        color: ItqanColors.emerald, size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'أنشئ دائرة تجمعك بمن تحب في مساحة طاعة وتنافس حميد على فعل الخير.',
                        style: TextStyle(
                          fontSize: 13,
                          color: ItqanColors.emeraldDark,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              if (_errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ItqanColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ItqanColors.error),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          color: ItqanColors.error, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            color: ItqanColors.error,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // 1. Circle Name
              const Text(
                'اسم الدائرة *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: ItqanColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'مثال: عائلة الهدى، حلقة الفجر، أصدقاء القرآن',
                  filled: true,
                  fillColor: ItqanColors.surface,
                  prefixIcon: const Icon(Icons.title_rounded,
                      color: ItqanColors.emerald),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: ItqanColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: ItqanColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                        color: ItqanColors.emerald, width: 1.5),
                  ),
                ),
                validator: (val) {
                  final text = val?.trim() ?? '';
                  if (text.isEmpty) return 'اسم الدائرة مطلوب';
                  if (text.length < 3) return 'الاسم يجب أن يكون 3 أحرف على الأقل';
                  if (text.length > 100) return 'الاسم يجب ألا يتجاوز 100 حرف';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 2. Circle Type (Fetched from API)
              const Text(
                'نوع الدائرة *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: ItqanColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              typesAsync.when(
                loading: () => Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: ItqanColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ItqanColors.border),
                  ),
                  child: const Row(
                    children: [
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: ItqanColors.emerald,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'جاري جلب أنواع الدوائر المعتمدة...',
                        style: TextStyle(
                            fontSize: 13, color: ItqanColors.inkSoft),
                      ),
                    ],
                  ),
                ),
                error: (err, _) => Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'تعذر تحميل أنواع الدوائر',
                        style: TextStyle(color: ItqanColors.error),
                      ),
                    ),
                    TextButton(
                      onPressed: () => ref.invalidate(circleTypesProvider),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
                data: (types) {
                  return DropdownButtonFormField<CircleType>(
                    initialValue: _selectedType,
                    isExpanded: true,
                    decoration: InputDecoration(
                      hintText: 'اختر نوع الدائرة',
                      filled: true,
                      fillColor: ItqanColors.surface,
                      prefixIcon: const Icon(Icons.category_rounded,
                          color: ItqanColors.emerald),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: ItqanColors.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: ItqanColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                            color: ItqanColors.emerald, width: 1.5),
                      ),
                    ),
                    items: types.map((type) {
                      return DropdownMenuItem<CircleType>(
                        value: type,
                        child: Text(
                          type.name,
                          style: const TextStyle(
                            fontSize: 14,
                            color: ItqanColors.ink,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (selected) {
                      setState(() {
                        _selectedType = selected;
                      });
                    },
                    validator: (val) =>
                        val == null ? 'يرجى اختيار نوع الدائرة' : null,
                  );
                },
              ),
              const SizedBox(height: 20),

              // 3. Description (Optional)
              const Text(
                'الوصف (اختياري)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: ItqanColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'أضف وصفاً مختصراً لأهداف الدائرة وأنشطتها...',
                  filled: true,
                  fillColor: ItqanColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: ItqanColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: ItqanColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                        color: ItqanColors.emerald, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 4. Privacy Mode
              const Text(
                'الخصوصية *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: ItqanColors.ink,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _buildPrivacyOption(
                      title: 'خاصة',
                      subtitle: 'بالدعوة فقط',
                      icon: Icons.lock_outline_rounded,
                      value: 'private',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildPrivacyOption(
                      title: 'عامة',
                      subtitle: 'متاحة للجميع',
                      icon: Icons.public_rounded,
                      value: 'public',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ItqanColors.emerald,
                    foregroundColor: ItqanColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: ItqanColors.white,
                          ),
                        )
                      : const Text(
                          'إنشاء الدائرة',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrivacyOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
  }) {
    final isSelected = _privacyMode == value;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() => _privacyMode = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? ItqanColors.emerald.withValues(alpha: 0.1)
              : ItqanColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? ItqanColors.emerald : ItqanColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: isSelected ? ItqanColors.emerald : ItqanColors.inkSoft,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? ItqanColors.emerald : ItqanColors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      color: ItqanColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
