import '../models/disease_model.dart';

/// Mock dataset for common illnesses and health conditions
final List<Disease> mockDiseases = [
  const Disease(
    id: 'cough',
    name: 'Cough & Chest Congestion',
    category: 'Respiratory',
    description:
        'A reflex response to clear the respiratory tract of irritants, mucus, and infectious microbes. Herbal expectorants and demulcents help soothe irritated throat tissue and facilitate phlegm expulsion.',
    symptoms: [
      'Dry or productive cough',
      'Chest tightness or heaviness',
      'Throat tickle and irritation',
      'Post-nasal drip',
    ],
    iconName: 'air',
    relatedPlantIds: ['tulsi', 'ginger', 'turmeric', 'eucalyptus', 'peppermint'],
    homeRemedyIds: ['remedy_tulsi_ginger_tea', 'remedy_turmeric_golden_milk', 'remedy_ginger_honey_syrup'],
  ),
  const Disease(
    id: 'cold',
    name: 'Common Cold & Flu',
    category: 'Respiratory',
    description:
        'A viral infection of the upper respiratory tract causing nasal blockage, sneezing, malaise, and mild fever. Supportive natural herbs stimulate immunity and clear nasal congestion.',
    symptoms: [
      'Runny or stuffy nose',
      'Sneezing and sinus pressure',
      'Mild feverish feeling and chills',
      'Body fatigue',
    ],
    iconName: 'ac_unit',
    relatedPlantIds: ['tulsi', 'giloy', 'ginger', 'amla', 'eucalyptus'],
    homeRemedyIds: ['remedy_kadha_decoction', 'remedy_eucalyptus_steam', 'remedy_amla_immune_shot'],
  ),
  const Disease(
    id: 'sore_throat',
    name: 'Sore Throat & Pharyngitis',
    category: 'Respiratory',
    description:
        'Painful inflammation of the pharyngeal mucosa causing scratchiness, swallowing pain, and hoarseness. Natural demulcents and antimicrobials soothe the mucosal lining.',
    symptoms: [
      'Pain when swallowing',
      'Dry, scratchy throat feeling',
      'Hoarseness of voice',
      'Mildly swollen tonsils',
    ],
    iconName: 'record_voice_over',
    relatedPlantIds: ['tulsi', 'turmeric', 'ginger', 'chamomile'],
    homeRemedyIds: ['remedy_turmeric_salt_gargle', 'remedy_tulsi_honey_chew', 'remedy_chamomile_soother'],
  ),
  const Disease(
    id: 'indigestion',
    name: 'Indigestion, Gas & Acid Reflux',
    category: 'Digestive',
    description:
        'Discomfort in the upper abdomen characterized by bloating, fullness, burping, and acid sensation. Carminative and digestive herbs help regulate gastric motility and enzyme secretion.',
    symptoms: [
      'Upper abdominal bloating',
      'Burning sensation in chest or throat',
      'Excess gas and flatulence',
      'Post-meal heaviness and nausea',
    ],
    iconName: 'restaurant',
    relatedPlantIds: ['ginger', 'peppermint', 'aloe_vera', 'amla'],
    homeRemedyIds: ['remedy_ginger_lemon_digestive', 'remedy_peppermint_tea', 'remedy_aloe_vera_juice'],
  ),
  const Disease(
    id: 'headache',
    name: 'Tension Headache & Stress',
    category: 'Neurological',
    description:
        'Mild to moderate diffuse ache or pressure around the temples, forehead, and neck muscles caused by mental stress, eye strain, or muscular tension.',
    symptoms: [
      'Dull, aching head pain',
      'Tightness across forehead or back of head',
      'Tenderness in scalp, neck, and shoulder muscles',
      'Fatigue and irritability',
    ],
    iconName: 'psychology',
    relatedPlantIds: ['peppermint', 'ashwagandha', 'brahmi', 'chamomile'],
    homeRemedyIds: ['remedy_peppermint_temple_rub', 'remedy_ashwagandha_nightcap', 'remedy_brahmi_focus_infusion'],
  ),
  const Disease(
    id: 'skin_acne',
    name: 'Acne, Eczema & Skin Irritations',
    category: 'Dermatological',
    description:
        'Cutaneous inflammation, breakouts, or dry itchy patches caused by bacterial overgrowth, oxidative stress, or compromised barrier function.',
    symptoms: [
      'Inflammatory pimples or blemishes',
      'Redness, itching, and scaling',
      'Sunburn erythema',
      'Dry or cracked skin patches',
    ],
    iconName: 'face',
    relatedPlantIds: ['neem', 'aloe_vera', 'turmeric', 'amla'],
    homeRemedyIds: ['remedy_neem_turmeric_paste', 'remedy_pure_aloe_gel', 'remedy_amla_skin_elixir'],
  ),
  const Disease(
    id: 'anxiety_sleep',
    name: 'Insomnia, Anxiety & Fatigue',
    category: 'Mental Wellness',
    description:
        'Difficulty initiating or maintaining restful sleep accompanied by daytime restlessness, elevated cortisol, and mental hyperactivity.',
    symptoms: [
      'Trouble falling asleep',
      'Frequent nighttime awakenings',
      'Racing thoughts and mental tension',
      'Chronic daytime tiredness',
    ],
    iconName: 'bedtime',
    relatedPlantIds: ['ashwagandha', 'brahmi', 'chamomile', 'tulsi'],
    homeRemedyIds: ['remedy_ashwagandha_moon_milk', 'remedy_chamomile_bedtime_tea', 'remedy_brahmi_mind_tonic'],
  ),
  const Disease(
    id: 'joint_pain',
    name: 'Joint Stiffness & Arthritis',
    category: 'Musculoskeletal',
    description:
        'Chronic or exertion-induced joint inflammation, stiffness, and reduced mobility. Polyphenolic herbs inhibit inflammatory enzymes and protect cartilage.',
    symptoms: [
      'Morning joint stiffness',
      'Aching knees, wrists, or hips',
      'Localized mild swelling',
      'Reduced range of motion',
    ],
    iconName: 'accessibility_new',
    relatedPlantIds: ['turmeric', 'ginger', 'ashwagandha', 'neem'],
    homeRemedyIds: ['remedy_turmeric_golden_milk', 'remedy_ginger_compress', 'remedy_ashwagandha_joint_tonic'],
  ),
  const Disease(
    id: 'fever_immunity',
    name: 'Seasonal Fever & Weak Immunity',
    category: 'Immunity',
    description:
        'Elevated body temperature during viral seasons or recurring infections signaling a need for natural immunomodulators and antipyretics.',
    symptoms: [
      'Elevated body temperature',
      'Generalized body aches',
      'Loss of appetite and lethargy',
      'Susceptibility to recurrent infections',
    ],
    iconName: 'shield',
    relatedPlantIds: ['giloy', 'tulsi', 'amla', 'neem', 'ginger'],
    homeRemedyIds: ['remedy_giloy_kadha', 'remedy_amla_immune_shot', 'remedy_kadha_decoction'],
  ),
];
