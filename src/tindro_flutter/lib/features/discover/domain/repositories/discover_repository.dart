import '../entities/discover_user_entity.dart';

abstract class DiscoverRepository {
  Future<List<DiscoverUserEntity>> getDiscoverUsers();
}
