import '../models/recognition_result_model.dart';

/// Test sample definition for UI testing & ML pipeline validation
class RecognitionTestSample {
  final String id;
  final String label;
  final String subtitle;
  final String imageUrl;
  final String expectedPlantId;
  final RecognitionStatus expectedStatus;
  final double simulatedConfidence;
  final RecognitionSource expectedSource;
  final String testDescription;
  final bool isPlant;

  const RecognitionTestSample({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.imageUrl,
    required this.expectedPlantId,
    required this.expectedStatus,
    required this.simulatedConfidence,
    required this.expectedSource,
    required this.testDescription,
    this.isPlant = true,
  });
}

/// Pre-configured test sample catalogue for instant UI demonstration
final List<RecognitionTestSample> mockTestSamples = [
  const RecognitionTestSample(
    id: 'sample_tulsi',
    label: 'Tulsi Leaf Sample',
    subtitle: 'Holy Basil (Supported Class)',
    imageUrl:
        'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: 'tulsi',
    expectedStatus: RecognitionStatus.ownModelSuccess,
    simulatedConfidence: 0.968,
    expectedSource: RecognitionSource.internalModel,
    testDescription:
        'Tests standard internal Model 2 classification for a primary supported medicinal class with high confidence.',
    isPlant: true,
  ),
  const RecognitionTestSample(
    id: 'sample_neem',
    label: 'Neem Leaf Branch',
    subtitle: 'Azadirachta indica (Supported)',
    imageUrl:
        'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: 'neem',
    expectedStatus: RecognitionStatus.ownModelSuccess,
    simulatedConfidence: 0.942,
    expectedSource: RecognitionSource.internalModel,
    testDescription:
        'Tests internal Model 2 recognition on complex compound pinnate leaf patterns.',
    isPlant: true,
  ),
  const RecognitionTestSample(
    id: 'sample_aloe',
    label: 'Aloe Vera Succulent',
    subtitle: 'Aloe barbadensis (Supported)',
    imageUrl:
        'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: 'aloe_vera',
    expectedStatus: RecognitionStatus.ownModelSuccess,
    simulatedConfidence: 0.985,
    expectedSource: RecognitionSource.internalModel,
    testDescription:
        'Tests high confidence detection of distinctive succulent fleshy leaves.',
    isPlant: true,
  ),
  const RecognitionTestSample(
    id: 'sample_ambiguous',
    label: 'Blurry / Ambiguous Leaf',
    subtitle: 'Low Confidence (Triggers Verification)',
    imageUrl:
        'https://images.unsplash.com/photo-1518531933037-91b2f5f229cc?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: 'peppermint',
    expectedStatus: RecognitionStatus.verificationSuccess,
    simulatedConfidence: 0.612,
    expectedSource: RecognitionSource.externalVerificationApi,
    testDescription:
        'Tests pipeline escalation: Model 2 returns low confidence (<65%), so the system consults the External Verification API to confirm identification.',
    isPlant: true,
  ),
  const RecognitionTestSample(
    id: 'sample_not_plant',
    label: 'Non-Plant Object (Chair/Mug)',
    subtitle: 'Model 1 Rejection Test',
    imageUrl:
        'https://images.unsplash.com/photo-1580481077197-22f3b9264c92?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: '',
    expectedStatus: RecognitionStatus.notAPlant,
    simulatedConfidence: 0.04,
    expectedSource: RecognitionSource.none,
    testDescription:
        'Tests Model 1 (Plant/Not-Plant Classifier): Image contains a non-botanical object and is rejected before reaching Model 2.',
    isPlant: false,
  ),
  const RecognitionTestSample(
    id: 'sample_rare_herb',
    label: 'Chamomile Blossom',
    subtitle: 'Outside Model 2 Classes',
    imageUrl:
        'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    expectedPlantId: 'chamomile',
    expectedStatus: RecognitionStatus.outsideSupportedClasses,
    simulatedConfidence: 0.895,
    expectedSource: RecognitionSource.externalVerificationApi,
    testDescription:
        'Tests External Verification fallback when a recognized plant exists outside the initial Model 2 dataset classes.',
    isPlant: true,
  ),
];
