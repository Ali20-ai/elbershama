import 'package:el_bershama/features/auth/cubit/home/home_cubit.dart';
import 'package:el_bershama/features/auth/login/login.dart';
import 'package:el_bershama/features/auth/signUp/sign_up.dart';
import 'package:el_bershama/features/home/home_screen.dart';
import 'package:el_bershama/features/newMdeicien/add_medic.dart';
import 'package:el_bershama/features/splash/splash.dart';
import 'package:el_bershama/features/Onboarding/Onboarding_Screen.dart';
import 'package:el_bershama/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      
      debugShowCheckedModeBanner: false,
      
      home: Splash(),
      routes: {
        'start' :(context)=>OnboardingScreen(),

        'login' :(context)=>BlocProvider(
          create: (context)=>HomeCubit(),
          child: Login(),),
        'singUp' :(context)=>BlocProvider(
          create: (context)=>HomeCubit(),
          child: SignUp(),),
          
        'Home' :(context)=>HomeScreen(),
        'addMedicine': (context) => const AddMedicineScreen(),
      },
    );
  }
}
