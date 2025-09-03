import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_nti1/core/utils/app_validator.dart';
import 'package:task_nti1/features/Auth/views/cubit/regestar_cubit/register_cubit.dart';
import 'package:task_nti1/features/Auth/views/cubit/regestar_cubit/register_state.dart';
import 'package:task_nti1/features/Auth/views/login.dart';

class Registar extends StatelessWidget {
  const Registar({super.key});
  

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Register Success ")),
            );
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Login()),
            );
          }
          if (state is RegisterError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          var cubit = RegisterCubit.get(context);
          return Scaffold(
            body: SingleChildScrollView(
              child: Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    Image.asset("assets/images/GettyImages-1315607788 2.png"),
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [ TextFormField(
                            controller: cubit.emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: "Email",
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SvgPicture.asset(
                                  "assets/icons/Profile - Iconly Pro.svg",
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return "Please enter your email";
                              }
                              if (!val.contains("@") || !val.contains(".")) {
                                return "Invalid email format";
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 20),

                          // 🟢 Password
                          TextFormField(
                            controller: cubit.passwordController,
                            obscureText: cubit.passwordSecure,
                            obscuringCharacter: '*',
                            decoration: InputDecoration(
                              hintText: "Password",
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SvgPicture.asset(
                                  "assets/icons/Password - Iconly Pro.svg",
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                              suffixIcon: IconButton(
                                icon: cubit.passwordSecure
                                    ? SvgPicture.asset(
                                        "assets/icons/Lock - Iconly Pro.svg",
                                        width: 24,
                                        height: 24,
                                      )
                                    : SvgPicture.asset(
                                        "assets/icons/Unlock - Iconly Pro.svg",
                                        width: 24,
                                        height: 24,
                                      ),
                                onPressed: () {
                                  cubit.changePasswordVisibility();
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: AppValidator.passwordValidator,
                          ),

                          const SizedBox(height: 20),

                          // 🟢 Confirm Password
                          TextFormField(
                            controller: cubit.confirmPasswordController,
                            obscureText: cubit.confirmPasswordSecure,
                            obscuringCharacter: '*',
                            decoration: InputDecoration(
                              hintText: "Confirm Password",
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SvgPicture.asset(
                                  "assets/icons/Password - Iconly Pro.svg",
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                              suffixIcon: IconButton(
                                icon: cubit.confirmPasswordSecure
                                    ? SvgPicture.asset(
                                        "assets/icons/Lock - Iconly Pro.svg",
                                        width: 24,
                                        height: 24,
                                      )
                                    : SvgPicture.asset(
                                        "assets/icons/Unlock - Iconly Pro.svg",
                                        width: 24,
                                        height: 24,
                                      ),
                                onPressed: () {
                                  cubit.changeConfirmPasswordVisibility();
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: (val) =>
                                AppValidator.confirmPasswordValidator(
                              val,
                              cubit.passwordController.text,
                            ),
                          ),

                          const SizedBox(height: 30),

                          // 🟢 Register button
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: state is RegisterLoading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF149954),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      cubit.registerUser(); // ✅ هنا التصليح
                                    },
                                    child: const Text(
                                      "Register",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                          ),

                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Already have an account? "),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Login(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
