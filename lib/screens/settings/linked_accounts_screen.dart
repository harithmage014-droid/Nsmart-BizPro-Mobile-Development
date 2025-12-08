import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_bloc.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_event.dart';
import 'package:nsmart_dashboard/blocs/settings/linked_accounts/linked_accounts_state.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_bloc.dart';
import 'package:nsmart_dashboard/blocs/theme/theme_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/linked_accounts/components/linked_accounts_app_bar.dart';
import 'package:nsmart_dashboard/widgets/home/settings/linked_accounts/components/account_card.dart';
import 'package:nsmart_dashboard/widgets/home/settings/linked_accounts/components/add_account_dialog.dart';
import 'package:nsmart_dashboard/widgets/home/settings/linked_accounts/components/empty_accounts_state.dart';
import 'package:nsmart_dashboard/widgets/home/settings/app_appearance/components/message_helper.dart';
import '../../models/app_theme.dart';

class LinkedAccountsScreen extends StatefulWidget {
  const LinkedAccountsScreen({Key? key}) : super(key: key);

  @override
  State<LinkedAccountsScreen> createState() => _LinkedAccountsScreenState();
}

class _LinkedAccountsScreenState extends State<LinkedAccountsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LinkedAccountsBloc>().add(const LoadLinkedAccounts());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LinkedAccountsBloc, LinkedAccountsState>(
      listener: (context, state) {
        if (state is LinkedAccountAdded) {
          MessageHelper.showSuccess(context, 'Account added successfully!');
        } else if (state is LinkedAccountRemoved) {
          MessageHelper.showSuccess(context, 'Account removed successfully!');
        } else if (state is LinkedAccountsError) {
          MessageHelper.showError(context, state.message);
        }
      },
      builder: (context, accountsState) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            final theme = themeState.currentTheme;
            final accounts = accountsState.accounts;

            return Scaffold(
              body: Container(
                decoration: BoxDecoration(
                  gradient: _buildBackgroundGradient(theme),
                ),
                child: SafeArea(
                  child: Column(
                    children: [
                      LinkedAccountsAppBar(theme: theme),
                      Expanded(
                        child: accounts.isEmpty
                            ? EmptyAccountsState(theme: theme)
                            : ListView.builder(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                itemCount: accounts.length,
                                itemBuilder: (context, index) {
                                  final account = accounts[index];
                                  return AccountCard(
                                    account: account,
                                    theme: theme,
                                    onRemove: () =>
                                        _handleRemoveAccount(context, account),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () => AddAccountDialog.show(context),
                backgroundColor: theme.mediumPurple,
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            );
          },
        );
      },
    );
  }

  LinearGradient _buildBackgroundGradient(AppTheme theme) {
    return theme.isDark
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [theme.darkPurple, theme.deepPurple, Colors.black],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF5F7FA), Color(0xFFE8EEF5), Color(0xFFD6E4F0)],
          );
  }

  void _handleRemoveAccount(BuildContext context, LinkedAccount account) {
    showDialog(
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
                'Remove Account',
                style: TextStyle(
                  color: theme.isDark ? Colors.white : theme.primaryText,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Text(
                'Are you sure you want to remove ${account.businessName}?',
                style: TextStyle(
                  color: theme.isDark
                      ? Colors.white.withOpacity(0.8)
                      : theme.secondaryText,
                ),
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
                    context
                        .read<LinkedAccountsBloc>()
                        .add(RemoveLinkedAccount(account.id));
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Remove',
                    style: TextStyle(
                      color: Colors.red,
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