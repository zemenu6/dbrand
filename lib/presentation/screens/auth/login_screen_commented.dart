/**
 * LOGIN SCREEN - Mobile App Authentication Entry Point
 * 
 * Purpose: Provides secure user authentication interface for the Dbrand Shoes app
 * 
 * Key Features:
 * - Form validation with email and password requirements
 * - Password visibility toggle for better UX
 * - BLoC pattern for state management
 * - Automatic navigation on successful authentication
 * - Error handling with user-friendly messages
 * 
 * Integration Points:
 * - Connects to AuthBloc for authentication logic
 * - Routes to home screen on success
 * - Links to signup screen for new users
 * 
 * Advantages:
 * - Clean separation of UI and business logic
 * - Reactive state management with BLoC
 * - Comprehensive form validation
 * - Responsive design with Material 3
 */

import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../../core/constants/app_constants.dart';

/**
 * LoginScreen - Stateful widget for user authentication
 * 
 * Advantages:
 * - Maintains password visibility state
 * - Handles form validation state
 * - Provides smooth user experience
 */
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  /// Form key for validation and data extraction
  /// Advantage: Centralized form state management
  final _formKey = GlobalKey<FormBuilderState>();
  
  /// Password visibility toggle state
  /// Advantage: Enhanced security with user control
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// App bar with branding
      /// Advantage: Consistent brand identity
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: const Color.fromARGB(255, 4, 237, 12),
        centerTitle: true,
      ),
      
      /// BlocListener for authentication state changes
      /// Advantage: Reactive UI updates based on authentication status
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          /// Navigate to home on successful authentication
          if (state is AuthAuthenticated) {
            context.go('/home');
          } 
          /// Show error messages to user
          else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          
          /// FormBuilder for structured form handling
          /// Advantage: Built-in validation and data management
          child: FormBuilder(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                /// App branding display
                /// Advantage: Reinforces brand identity
                Text(
                  AppConstants.appName,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                
                /// Email input field with validation
                /// Advantage: Ensures valid email format
                FormBuilderTextField(
                  name: 'email',
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(),
                    FormBuilderValidators.email(),
                  ]),
                ),
                const SizedBox(height: 16),
                
                /// Password input field with visibility toggle
                /// Advantage: Security with usability
                FormBuilderTextField(
                  name: 'password',
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock),
                    /// Password visibility toggle button
                    /// Advantage: User can verify password input
                    suffixIcon: IconButton(
                      icon: Icon(_isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    border: const OutlineInputBorder(),
                  ),
                  obscureText: !_isPasswordVisible,
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(),
                    FormBuilderValidators.minLength(6),
                  ]),
                ),
                const SizedBox(height: 24),
                
                /// Login button with loading state
                /// Advantage: Provides visual feedback during authentication
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    /// Show loading indicator during authentication
                    if (state is AuthLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    /// Login button with form validation
                    /// Advantage: Prevents invalid submissions
                    return ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState?.saveAndValidate() ?? false) {
                          /// Trigger authentication with form data
                          context.read<AuthBloc>().add(LoginRequested(
                                email: _formKey.currentState!.value['email'],
                                password:
                                    _formKey.currentState!.value['password'],
                              ));
                        }
                      },
                      child: const Text('Login'),
                    );
                  },
                ),
                const SizedBox(height: 16),
                
                /// Navigation to signup screen
                /// Advantage: Seamless user onboarding flow
                TextButton(
                  onPressed: () {
                    context.go('/signup');
                  },
                  child: const Text('Don\'t have an account? Sign up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}