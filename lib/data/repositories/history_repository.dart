import '../models/history_item_model.dart';
import '../models/recognition_result_model.dart';

/// Repository interface and in-memory mock implementation for Scan History
abstract class HistoryRepository {
  Future<List<HistoryItem>> getHistory();
  Future<void> addHistoryItem(HistoryItem item);
  Future<void> deleteHistoryItem(String id);
  Future<void> clearHistory();
}

class MockHistoryRepository implements HistoryRepository {
  final List<HistoryItem> _history = [
    HistoryItem(
      id: 'hist_1',
      timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      plantName: 'Holy Basil (Tulsi)',
      scientificName: 'Ocimum tenuiflorum',
      plantId: 'tulsi',
      confidence: 0.968,
      status: RecognitionStatus.ownModelSuccess,
      source: RecognitionSource.internalModel,
      imagePath: 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80',
    ),
    HistoryItem(
      id: 'hist_2',
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
      plantName: 'Neem (Indian Lilac)',
      scientificName: 'Azadirachta indica',
      plantId: 'neem',
      confidence: 0.942,
      status: RecognitionStatus.ownModelSuccess,
      source: RecognitionSource.internalModel,
      imagePath: 'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=800&q=80',
    ),
    HistoryItem(
      id: 'hist_3',
      timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 7)),
      plantName: 'Aloe Vera',
      scientificName: 'Aloe barbadensis miller',
      plantId: 'aloe_vera',
      confidence: 0.985,
      status: RecognitionStatus.ownModelSuccess,
      source: RecognitionSource.internalModel,
      imagePath: 'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    ),
    HistoryItem(
      id: 'hist_4',
      timestamp: DateTime.now().subtract(const Duration(days: 3, hours: 2)),
      plantName: 'Peppermint',
      scientificName: 'Mentha piperita',
      plantId: 'peppermint',
      confidence: 0.612,
      status: RecognitionStatus.verificationSuccess,
      source: RecognitionSource.externalVerificationApi,
      imagePath: 'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  @override
  Future<List<HistoryItem>> getHistory() async {
    await Future.delayed(const Duration(milliseconds: 20));
    return List<HistoryItem>.from(_history);
  }

  @override
  Future<void> addHistoryItem(HistoryItem item) async {
    await Future.delayed(const Duration(milliseconds: 10));
    _history.insert(0, item);
  }

  @override
  Future<void> deleteHistoryItem(String id) async {
    await Future.delayed(const Duration(milliseconds: 10));
    _history.removeWhere((item) => item.id == id);
  }

  @override
  Future<void> clearHistory() async {
    await Future.delayed(const Duration(milliseconds: 10));
    _history.clear();
  }
}
