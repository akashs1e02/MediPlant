import 'dart:async';
import '../data/mock/mock_plants_data.dart';
import '../data/mock/mock_sample_images.dart';
import '../data/models/plant_model.dart';
import '../data/models/recognition_result_model.dart';

/// Distinct visual stages of the multi-stage machine learning pipeline
enum PipelineStage {
  idle,

  /// Stage 1: Running Model 1 (Plant vs. Not-Plant Classifier)
  checkingPlantModel1,

  /// Stage 2: Running Model 2 (Internal Medicinal Plant Recognition Model)
  identifyingSpeciesModel2,

  /// Stage 3: Running External Verification / Backup Botanical API
  externalApiVerification,

  /// Pipeline finished
  completed,

  /// Error occurred
  failed,
}

/// Abstract contract for Medicinal Plant Recognition
abstract class RecognitionService {
  Future<RecognitionResult> recognizePlant({
    required String imageSource,
    RecognitionTestSample? simulationSample,
    void Function(PipelineStage stage)? onStageChanged,
  });
}

/// Mock Recognition Service with realistic ML pipeline simulation
///
/// NOTE FOR ML ENGINEERS & BACKEND DEVELOPERS:
/// This service is designed with clear architectural hooks where your trained
/// local models (TFLite / ONNX / PyTorch Mobile / CoreML) and external APIs will plug in.
class MockRecognitionService implements RecognitionService {
  @override
  Future<RecognitionResult> recognizePlant({
    required String imageSource,
    RecognitionTestSample? simulationSample,
    void Function(PipelineStage stage)? onStageChanged,
  }) async {
    // -------------------------------------------------------------------------
    // STAGE 1: Plant / Not-Plant Classifier (Model 1)
    // -------------------------------------------------------------------------
    onStageChanged?.call(PipelineStage.checkingPlantModel1);
    await Future.delayed(const Duration(milliseconds: 700));

    // =========================================================================
    // TODO: [ML_INTEGRATION - MODEL 1]
    // Connect your on-device binary classification model (e.g. plant_classifier.tflite)
    // Input: Preprocessed image tensor (e.g., 224x224x3 normalized Float32)
    // Output: Probability score (float: 0.0 - 1.0) indicating if image is a plant
    //
    // Example:
    // final isPlantTensor = await _tfliteModel1.run(preprocessedImage);
    // if (isPlantTensor.confidence < 0.50) {
    //   return RecognitionResult(
    //     status: RecognitionStatus.notAPlant,
    //     confidence: isPlantTensor.confidence,
    //     source: RecognitionSource.none,
    //     isModel1Passed: false,
    //     nonPlantReason: "No botanical structures detected. Please capture a clear leaf, flower, or plant stem.",
    //     timestamp: DateTime.now(),
    //     imagePath: imageSource,
    //   );
    // }
    // =========================================================================

    // Simulation check for non-plant sample
    if (simulationSample != null && !simulationSample.isPlant) {
      onStageChanged?.call(PipelineStage.completed);
      return RecognitionResult(
        status: RecognitionStatus.notAPlant,
        confidence: simulationSample.simulatedConfidence,
        source: RecognitionSource.none,
        isModel1Passed: false,
        nonPlantReason:
            'No botanical leaf, stem, or floral structures detected by Model 1. Please ensure the camera is focused directly on the medicinal plant.',
        timestamp: DateTime.now(),
        imagePath: imageSource,
      );
    }

    // -------------------------------------------------------------------------
    // STAGE 2: Medicinal Plant Identification Model (Model 2)
    // -------------------------------------------------------------------------
    onStageChanged?.call(PipelineStage.identifyingSpeciesModel2);
    await Future.delayed(const Duration(milliseconds: 900));

    // =========================================================================
    // TODO: [ML_INTEGRATION - MODEL 2]
    // Connect your trained multi-class medicinal plant model (e.g. medicinal_plant_mobilenet.tflite)
    // Input: Preprocessed image tensor (e.g., 299x299x3 normalized Float32)
    // Output: Softmax logits vector over supported medicinal classes
    //
    // Example:
    // final model2Output = await _tfliteModel2.run(preprocessedImage);
    // final topPrediction = model2Output.getTopPrediction();
    // if (topPrediction.confidence < 0.65) {
    //   // Trigger Stage 3: External Verification API
    // }
    // =========================================================================

    // Resolve simulated plant
    String targetPlantId = 'tulsi';
    RecognitionStatus targetStatus = RecognitionStatus.ownModelSuccess;
    double confidence = 0.968;
    RecognitionSource source = RecognitionSource.internalModel;
    String? verificationNote;

    if (simulationSample != null) {
      targetPlantId = simulationSample.expectedPlantId;
      targetStatus = simulationSample.expectedStatus;
      confidence = simulationSample.simulatedConfidence;
      source = simulationSample.expectedSource;
    } else {
      // Default heuristic based on image path or random selection
      targetPlantId = 'tulsi';
      targetStatus = RecognitionStatus.ownModelSuccess;
      confidence = 0.954;
      source = RecognitionSource.internalModel;
    }

    // -------------------------------------------------------------------------
    // STAGE 3: External Verification / Backup API
    // (Invoked when confidence is borderline or for out-of-catalog verification)
    // -------------------------------------------------------------------------
    if (targetStatus == RecognitionStatus.verificationSuccess ||
        targetStatus == RecognitionStatus.outsideSupportedClasses ||
        targetStatus == RecognitionStatus.lowConfidence) {
      onStageChanged?.call(PipelineStage.externalApiVerification);
      await Future.delayed(const Duration(milliseconds: 1100));

      // =======================================================================
      // TODO: [ML_INTEGRATION - VERIFICATION_API]
      // Send image multipart request to your external verification / backup REST API
      // (e.g., POST https://api.medicinalplant-verification.org/v1/identify)
      //
      // Header: Bearer <API_KEY>
      // Body: { image: base64, lat: optional, lon: optional }
      //
      // Example:
      // final response = await http.post(Uri.parse(verificationApiUrl), ...);
      // final verifiedResult = parseVerificationResponse(response.body);
      // =======================================================================

      if (targetStatus == RecognitionStatus.verificationSuccess) {
        verificationNote =
            'Model 2 yielded moderate initial confidence (61.2%). Cross-verified & confirmed via External Botanical Verification API.';
        confidence = 0.884;
      } else if (targetStatus == RecognitionStatus.outsideSupportedClasses) {
        verificationNote =
            'Identified by External Botanical Verification API (Plant species is outside local Model 2 dataset classes).';
      }
    }

    Plant? matchedPlant;
    try {
      matchedPlant = mockPlants.firstWhere((p) => p.id == targetPlantId);
    } catch (_) {
      matchedPlant = mockPlants.first;
    }

    // Build realistic alternatives
    const alternatives = [
      PlantAlternative(
        commonName: 'Indian Lilac (Neem)',
        scientificName: 'Azadirachta indica',
        confidence: 0.08,
        plantId: 'neem',
      ),
      PlantAlternative(
        commonName: 'Peppermint',
        scientificName: 'Mentha piperita',
        confidence: 0.03,
        plantId: 'peppermint',
      ),
    ];

    onStageChanged?.call(PipelineStage.completed);

    return RecognitionResult(
      status: targetStatus,
      plant: matchedPlant,
      confidence: confidence,
      source: source,
      verificationNote: verificationNote,
      alternatives: alternatives,
      timestamp: DateTime.now(),
      imagePath: imageSource,
      isModel1Passed: true,
    );
  }
}
