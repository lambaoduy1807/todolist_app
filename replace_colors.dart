import 'dart:io';

void main() async {
  final dir = Directory('lib');
  final files = dir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart') && !f.path.endsWith('app_colors.dart')).toList();

  final Map<String, String> colorMap = {
    'Color(0xFF8B5CF6)': 'AppColors.primary',
    'Color(0xFF7C3AED)': 'AppColors.primaryDark',
    'Color(0xFFF3E8FF)': 'AppColors.primaryLight',
    'Color(0xFFF3EFFF)': 'AppColors.primaryLightSelected',
    'Color(0xFF10B981)': 'AppColors.success',
    'Color(0xFFA7F3D0)': 'AppColors.successLight',
    'Color(0xFFEF4444)': 'AppColors.error',
    'Color(0xFFFEE2E2)': 'AppColors.errorLight',
    'Color(0xFFF59E0B)': 'AppColors.warning',
    'Color(0xFF1E1E2D)': 'AppColors.textDark',
    'Color(0xFF1E293B)': 'AppColors.textPrimary',
    'Color(0xFF64748B)': 'AppColors.textSecondary',
    'Color(0xFF94A3B8)': 'AppColors.textTertiary',
    'Color(0xFF7B829A)': 'AppColors.textGray',
    'Color(0xFFF4F6F9)': 'AppColors.background',
    'Color(0xFFF1F5F9)': 'AppColors.surface',
    'Color(0xFFE2E8F0)': 'AppColors.border',
    'Colors.white': 'AppColors.white',
    'Colors.black': 'AppColors.black',
    'Colors.transparent': 'AppColors.transparent',
    'Colors.grey': 'AppColors.grey',
    'Colors.red': 'AppColors.red',
    'Colors.black12': 'AppColors.black12',
    'Colors.white24': 'AppColors.white24',
    'Colors.white70': 'AppColors.white70',
  };

  int replacedCount = 0;

  for (final file in files) {
    String content = await file.readAsString();
    bool changed = false;

    // Remove `const ` before color replacements to prevent errors like `const AppColors.primary`
    for (final entry in colorMap.entries) {
      final key = entry.key;
      final val = entry.value;

      // Replace with 'const ' prefix first
      if (content.contains('const $key')) {
        content = content.replaceAll('const $key', val);
        changed = true;
      }
      
      if (content.contains(key)) {
        content = content.replaceAll(key, val);
        changed = true;
      }
    }

    if (changed) {
      // Add import if not present
      if (!content.contains('package:todolist/theme/app_colors.dart')) {
        // Find the last import statement or beginning of file
        int insertIndex = 0;
        final lines = content.split('\n');
        for (int i = 0; i < lines.length; i++) {
          if (lines[i].startsWith('import ')) {
            insertIndex = i + 1;
          }
        }
        
        final importStatement = "import 'package:todolist/theme/app_colors.dart';";
        lines.insert(insertIndex, importStatement);
        content = lines.join('\n');
      }

      await file.writeAsString(content);
      print('Updated ${file.path}');
      replacedCount++;
    }
  }

  print('Done. Replaced in $replacedCount files.');
}
