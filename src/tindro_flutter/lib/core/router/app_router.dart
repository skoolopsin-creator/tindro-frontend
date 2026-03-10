import 'package:provider/provider.dart';
import '../../features/auth/provider/auth_provider.dart';


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tindro/features/matches/matches_screen.dart';
import 'package:tindro/features/likes/premium/likes_premium_screen.dart';
import 'package:tindro/features/chat/messages_list_screen.dart';
import '../../features/auth/tindro_screen.dart';
import '../../features/auth/phone_login_screen.dart';
import '../../features/auth/signup_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/home/home_screen.dart';
import '../../core/layouts/app_shell.dart';
import '../../features/splash/splash_screen.dart';
import'../../features/discover/discover_screen.dart';
import'../../features/search_partner/search_partners_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/profile/settings/change_password_screen.dart';
import '../../features/profile/settings/notifications_screen.dart';
import '../../features/profile/settings/privacy_screen.dart';
import '../../features/profile/settings/terms_screen.dart';
import '../../features/profile/settings/settings_screen.dart';
import '../../features/profile/profile_settings_screen.dart';
import '../../features/profile/settings/edit_profile_screen.dart';
import '../../features/langauge/language_screen.dart';
import '../../features/likes/likes_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/chat/chat_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/pricing/pricing_screen.dart';
import '../../features/profile/media_picker_screen.dart';
import '../../features/matches/match_profile_screen.dart';
import 'router_notifier.dart';

final GoRouter appRouter = GoRouter(
refreshListenable: routerNotifier,


  initialLocation: "/splash",
redirect: (context, state) {
  final auth = context.read<AuthProvider>();

  final sessionChecked = auth.sessionChecked;
  final loggedIn = auth.token != null;
  final location = state.matchedLocation;

  print("🚦 ROUTER TOKEN => ${auth.token}");
  print("📍 LOCATION => $location");
  print("⏳ SESSION CHECKED => $sessionChecked");

  /// 1️⃣ App just opened → wait for restoreSession()
  if (!sessionChecked) {
    return location == "/splash" ? null : "/splash";
  }

  /// 2️⃣ Not logged in → allow only login screen
  if (!loggedIn) {
    return location == "/phone-login" ? null : "/phone-login";
  }

  /// 3️⃣ Logged in → prevent going back to auth/splash
  if (location == "/phone-login" ||
      location == "/signup" ||
      location == "/tindro" ||
      location == "/splash") {
    return "/home";
  }

  /// 4️⃣ Everything else allowed
  return null;
},



  routes: [


    /// Splash
    GoRoute(
      path: "/splash",
      builder: (context, state) => const SplashScreen(),
    ),

    /// Onboarding
    GoRoute(
      path: "/onboarding",
      builder: (context, state) => const OnboardingScreen(),
    ),

    /// Public auth routes
    GoRoute(
      path: "/tindro",
      builder: (context, state) => const TindroScreen(),
    ),
    GoRoute(
      path: "/phone-login",
      builder: (context, state) => const PhoneLoginScreen(),
    ),
    GoRoute(
      path: "/signup",
      builder: (context, state) => const SignupScreen(),
    ),

    /// App Shell (with bottom navigation)
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },
      routes: [
        GoRoute(
          path: "/home",
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: "/discover",
          builder: (context, state) => const DiscoverScreen(),
        ),
         GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsScreens(),
        ),
        GoRoute(
          path: "/search",
          builder: (context, state) => const SearchScreen(),
        ),
        
        GoRoute(
        path: "/pricing",
        builder: (context, state) => const PricingScreen(),
        ),
    GoRoute(
      path: "/SearchPartner",
      builder: (context, state) => const SearchPartnersScreen(),
    ),
        GoRoute(
          path: "/matches",
         builder: (context, state) => const MatchesScreen(),

        ),
        
        GoRoute(
          path: '/likes',
          builder: (context, state) => const LikesScreen(),
        ),
        GoRoute(
          path: '/likes/premium',
          builder: (context, state) => const LikesPremiumScreen(),
        ),
GoRoute(
  path: "/profile/:id",
  builder: (context, state) {
    final id = state.pathParameters['id']!;
    return MatchProfileScreen(userId: id);
  },
),

        GoRoute(
          path: "/chat",
          builder: (context, state) => const MessagesListScreen(),
        ),
       GoRoute(
  path: '/messages/:chatId',
  builder: (context, state) {
    final chatId = state.pathParameters['chatId']!;
    return ChatScreen(chatId: chatId);
  },
),

        
        GoRoute(
          path: '/language',
          builder: (context, state) => const LanguageScreen(),
        ),

        GoRoute(
          path: "/profile",
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: "/media-picker",
          builder: (context, state) => const MediaPickerScreen(),
        ),
       GoRoute(
        path: "/profile-settings",
        builder: (context, state) => const ProfileSettingsScreen(),
        routes: [
        GoRoute(
              path: 'edit-profile',
              name: 'edit-profile',
              builder: (context, state) => const EditProfileScreen(),
            ),
        /// SETTINGS HUB
        GoRoute(
          path: "settings",
          builder: (context, state) => const SettingsScreen(),
          routes: [

            GoRoute(
              path: "change-password",
              builder: (context, state) => const ChangePasswordScreen(),
            ),

            GoRoute(
              path: "notificationsettings",
              builder: (context, state) => const NotificationsScreen(),
            ),

            GoRoute(
              path: "privacy",
              builder: (context, state) => const PrivacyScreen(),
            ),

            GoRoute(
              path: "terms",
              builder: (context, state) => const TermsScreen(),
            ),
              ],
            ),
          ],
        ),
      ],
    ), // ✅ ShellRoute properly closed
  ],
);



