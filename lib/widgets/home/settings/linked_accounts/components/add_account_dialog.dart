import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_event.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';

/// Dialog for adding a new linked account
class AddAccountDialog {
  static Future<void> show(BuildContext context) async {
    final businessNameController = TextEditingController();
    final emailController = TextEditingController();

    return showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            final theme = state.currentTheme;

            return AlertDialog(
              backgroundColor: theme.isDark ? theme.darkPurple : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                'Add Linked Account',
                style: TextStyle(
                  color: theme.isDark ? Colors.white : theme.primaryText,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: businessNameController,
                    style: TextStyle(
                      color: theme.isDark ? Colors.white : theme.primaryText,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Business Name',
                      labelStyle: TextStyle(
                        color: theme.isDark
                            ? Colors.white.withOpacity(0.7)
                            : theme.secondaryText,
                      ),
                      filled: true,
                      fillColor: theme.isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: TextStyle(
                      color: theme.isDark ? Colors.white : theme.primaryText,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(
                        color: theme.isDark
                            ? Colors.white.withOpacity(0.7)
                            : theme.secondaryText,
                      ),
                      filled: true,
                      fillColor: theme.isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: theme.isDark
                          ? Colors.white70
                          : Colors.grey.shade700,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    final businessName = businessNameController.text.trim();
                    final email = emailController.text.trim();

                    if (businessName.isNotEmpty && email.isNotEmpty) {
                      context.read<LinkedAccountsBloc>().add(
                            AddLinkedAccount(
                              businessName: businessName,
                              email: email,
                            ),
                          );
                      Navigator.pop(dialogContext);
                    }
                  },
                  child: Text(
                    'Add',
                    style: TextStyle(
                      color: theme.mediumPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}