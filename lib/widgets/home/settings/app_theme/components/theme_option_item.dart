import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_event.dart';
import 'package:nsmart_dashboard/models/app_theme.dart';

//Theme option item widget
class ThemeOptionItem extends StatelessWidget {
  const ThemeOptionItem({
    Key? key,
    required this.theme,
    required this.isSelected,
  }) : super(key: key);

  final AppTheme theme;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _handleThemeSelection(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Colors.grey[200]!,
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              _buildThemePreview(),
              const SizedBox(width: 16),
              _buildThemeInfo(),
              _buildSelectionIcon(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemePreview() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        gradient: theme.primaryGradient,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? theme.mediumPurple : Colors.grey[300]!,
          width: isSelected ? 3 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.mediumPurple.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeInfo() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            theme.name,
            style: TextStyle(
              fontSize: 17,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isSelected ? 'Currently active' : 'Tap to apply',
            style: TextStyle(
              fontSize: 13,
              color: isSelected ? theme.mediumPurple : Colors.grey[600],
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionIcon() {
    if (isSelected) {
      return Icon(
        Icons.check_circle,
        color: theme.mediumPurple,
        size: 28,
      );
    } else {
      return Icon(
        Icons.circle_outlined,
        color: Colors.grey[400],
        size: 28,
      );
    }
  }

  void _handleThemeSelection(BuildContext context) {
//Dispatch ChangeTheme event to BLoC
    context.read<ThemeBloc>().add(ChangeTheme(theme));

//Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${theme.name} theme applied!'),
        backgroundColor: theme.mediumPurple,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}