import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tindro/features/stories/data/repositories/story_repository_impl.dart';

import 'app.dart';
import 'features/boost/boost_provider.dart';
import 'core/network/api_client.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/send_otp_usecase.dart';
import 'features/auth/domain/usecases/verify_otp_usecase.dart';
import 'features/auth/provider/auth_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'features/chat/provider/chat_provider.dart';
import 'features/chat/domain/data/datasources/chat_remote_datasource.dart';
import 'features/chat/domain/data/repositories/chat_repository_impl.dart';
import 'core/storage/token_storage.dart';
import 'features/notifications/provider/notifications_provider.dart';
import 'features/notifications/data/datasources/notifications_remote_datasource.dart';
import 'features/notifications/data/repositories/notifications_repository_impl.dart';
import 'features/profile/provider/media_provider.dart';
import 'features/profile/data/datasources/media_remote_datasource.dart';
import 'features/profile/data/repositories/media_repository_impl.dart';
import 'features/feeds/provider/feed_provider.dart';
import 'features/feeds/data/datasources/feed_remote_datasource.dart';
import 'features/feeds/data/repositories/feed_repository_impl.dart';
import 'features/feeds/provider/story_provider.dart';
import 'features/feeds/data/datasources/story_remote_datasource.dart';
import 'features/feeds/data/repositories/story_repository_impl.dart';
import 'features/likes/provider/likes_provider.dart';
import 'features/likes/data/datasources/likes_remote_datasource.dart';
import 'features/likes/data/repositories/likes_repository_impl.dart';
import 'features/discover/provider/discover_provider.dart';
import 'features/discover/data/datasources/discover_remote_datasource.dart';
import 'features/discover/data/repositories/discover_repository_impl.dart';
import 'features/discover/provider/filter_provider.dart';
import 'features/discover/data/datasources/filter_remote_datasource.dart';
import 'features/discover/data/repositories/filter_repository_impl.dart';
import 'features/discover/provider/interest_provider.dart';
import 'features/discover/data/datasources/interest_remote_datasource.dart';
import 'features/discover/data/repositories/interest_repository_impl.dart';
import 'features/comments/data/datasources/comment_remote_datasource.dart';
import 'features/comments/data/repositories/comment_repository_impl.dart';
import 'features/comments/provider/comment_provider.dart';
import 'features/search/data/datasources/recommendation_remote_ds.dart';
import 'features/search/data/repositories/recommendation_repo_impl.dart';
import 'features/search/provider/search_provider.dart';
import 'features/stories/data/datasources/story_remote_datasource.dart';
import 'features/stories/provider/story_provider.dart';
import 'features/matches/data/datasources/matches_remote_ds.dart';
import 'features/matches/data/repositories/matches_repo_impl.dart';
import 'features/matches/provider/matches_provider.dart';
import 'features/profile/provider/profile_provider.dart';
import 'features/search_partner/provider/recommendation_provider.dart';
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/provider/privacy_provider.dart';
import 'features/profile/data/datasources/privacy_remote_datasource.dart';
import 'features/profile/data/datasources/notifications_settings_remote_datasource.dart';
import 'features/profile/provider/notifications_settings_provider.dart';




void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final apiClient = ApiClient();

 final savedAccessToken = await TokenStorage.readAccessToken();
if (savedAccessToken != null && savedAccessToken.isNotEmpty) {
  apiClient.setToken(savedAccessToken);
}

  final authRemote = AuthRemoteDataSource(apiClient);
  final authRepo = AuthRepositoryImpl(authRemote);
   final sendOtpUseCase = SendOtpUseCase();
   final verifyOtpUseCase =
      VerifyOtpUseCase(sendOtpUseCase, authRepo);

       // -------- CHAT --------
  final chatRemote = ChatRemoteDataSource(apiClient);
  final chatRepo = ChatRepositoryImpl(chatRemote);
  // ------------------------Notifications------------------------
  final notifRemote = NotificationsRemoteDataSource(apiClient);
final notifRepo = NotificationsRepositoryImpl(notifRemote);
// -------------------------------------------------------------
// -------- Profile Media --------
final mediaRemote = MediaRemoteDataSource(apiClient);
final mediaRepo = MediaRepositoryImpl(mediaRemote);
// -------------------------------feedpost-----------------------
final feedRemote = FeedRemoteDataSource(apiClient);
final feedRepo = FeedRepositoryImpl(feedRemote);
// -------------------------------feedStory-----------------------
final storyRemote = StoryRemoteDataSource(apiClient);
final storyRepo = StoryRepositoryImpl(storyRemote);
// -------------------------------Likes-----------------------
final likesRemote = LikesRemoteDataSource(apiClient);
final likesRepo = LikesRepositoryImpl(likesRemote);
// -------------------------------discovery-----------------------
final discoverRemote = DiscoverRemoteDataSource(apiClient);
final discoverRepo = DiscoverRepositoryImpl(discoverRemote);
// -------------------------------filter-----------------------
final filterRemote = FilterRemoteDataSource(apiClient);
final filterRepo = FilterRepositoryImpl(filterRemote);
// ---------------------------------interest chip----------------------------
final interestRemote = InterestRemoteDataSource(apiClient);
final interestRepo = InterestRepositoryImpl(interestRemote);
//--------------------------------comments-----------------------
final commentRemote = CommentRemoteDataSource(apiClient);
final commentRepo = CommentRepositoryImpl(commentRemote);
// ----------------------------stories------------------------------------
final storyRemoteDS = StoriesRemoteDataSource(apiClient);
final storiesRepo = StoriesRepositoryImpl(storyRemoteDS);
// -------------------------search---------------------------------------

final recommendationRemoteDS = RecommendationRemoteDS(apiClient);
final recommendationRepo = RecommendationRepoImpl(recommendationRemoteDS);
// -------------------------matches---------------------------------------
final matchesRemoteDS = MatchesRemoteDS(apiClient);
final matchesRepo = MatchesRepoImpl(matchesRemoteDS);
//--------------------------profile---------------------------------------
final profileRemoteDS = ProfileRemoteDataSource(apiClient);
final profileRepo = ProfileRepositoryImpl(profileRemoteDS);
//--------------------------privacy---------------------------------------
final privacyRemote = PrivacyRemoteDataSource(apiClient);

final notifSettingsRemote =
    NotificationsSettingsRemoteDataSource(apiClient);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BoostProvider(),
        ),
        ChangeNotifierProvider(
  create: (_) {
    final auth = AuthProvider(
      sendOtpUseCase,
      verifyOtpUseCase,
      apiClient,
    );
    auth.restoreSession(); // 👈 THIS IS THE KEY
    return auth;
  },
),

         ChangeNotifierProvider(
        create: (_) => ChatProvider(chatRepo),

      ),
      ChangeNotifierProvider(
  create: (_) => NotificationsProvider(notifRepo)..load(),
),
ChangeNotifierProvider(
  create: (_) => MediaProvider(mediaRepo)..load(),
),
ChangeNotifierProvider(
  create: (_) => StoryProvider(storyRepo),
),
ChangeNotifierProvider(
  create: (_) => FeedProvider(feedRepo),
),
ChangeNotifierProvider(
  create: (_) => LikesProvider(likesRepo),
),

ChangeNotifierProvider(
  create: (_) => DiscoverProvider(discoverRepo),
),
ChangeNotifierProvider(
  create: (_) => FilterProvider(filterRepo),
),
  ChangeNotifierProvider(
      create: (_) => InterestProvider(
       interestRepo
      )..load(),
    ),
    ChangeNotifierProvider(
  create: (_) => CommentProvider(commentRepo),
),
ChangeNotifierProvider(
  create: (_) => StoriesProvider(storiesRepo),
  
),
ChangeNotifierProvider(
  create: (_) => SearchProvider(recommendationRepo),
),
ChangeNotifierProvider(create:  (_) => MatchesProvider(matchesRepo),),
ChangeNotifierProvider(
  create: (_) => ProfileProvider(profileRepo),
),

ChangeNotifierProvider(
  create: (_) => RecommendationProvider(apiClient),
),
ChangeNotifierProvider(
  create: (_) => PrivacyProvider(privacyRemote)..load(),
),
ChangeNotifierProvider(
  create: (_) =>
      NotificationsSettingsProvider(notifSettingsRemote)..load(),
),
      ],

      child: const TindroApp(),
    ),
  );
}
