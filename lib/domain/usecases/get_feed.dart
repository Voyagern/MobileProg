import '../repositories/feed_repository.dart';

class GetFeed {
  final FeedRepository repository;
  GetFeed(this.repository);

  Future<Map<String, dynamic>> execute() {
    return repository.getFeedRaw();
  }
}
