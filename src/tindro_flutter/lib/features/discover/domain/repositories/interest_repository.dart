import '../entities/interest_entity.dart';

abstract class InterestRepository {
  Future<List<InterestEntity>> getMyInterests();
  Future<void> addInterest(String name, String category);
}
