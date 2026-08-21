import '../models/plant_model.dart';

/// Rich mock database of well-documented medicinal plants
final List<Plant> mockPlants = [
  const Plant(
    id: 'tulsi',
    commonName: 'Holy Basil (Tulsi)',
    scientificName: 'Ocimum tenuiflorum',
    family: 'Lamiaceae (Mint Family)',
    vernacularNames: {
      'Hindi': 'Tulsi',
      'Sanskrit': 'Surasa / Tulasi',
      'Tamil': 'Tulaci',
      'Spanish': 'Albahaca Sagrada',
    },
    description:
        'Tulsi, revered as the "Queen of Herbs", is an aromatic perennial plant endemic to the Indian subcontinent. It is celebrated in Ayurveda as an adaptogen that enhances the body’s resilience against physiological, chemical, and psychological stressors.',
    imageUrl:
        'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Relief from acute cough and common cold',
      'Anti-inflammatory & adaptogenic stress reducer',
      'Immunomodulator for seasonal viral infections',
      'Mild antimicrobial for oral health and breath freshening',
    ],
    healthBenefits: [
      'Boosts natural T-cell immunity & cytokine balance',
      'Helps regulate fasting blood glucose levels',
      'Protects vital organs from metabolic stress',
      'Supports respiratory lung capacity & clears airways',
    ],
    traditionalUses: [
      'Boiled decoction (Kadha) consumed for seasonal fevers and congestion',
      'Fresh leaf juice combined with raw honey for soothing sore throat',
      'Chewed raw on an empty stomach for daily digestive vitality',
    ],
    activeConstituents: ['Eugenol', 'Rosmarinic Acid', 'Ursolic Acid', 'Caryophyllene'],
    partsUsed: ['Leaves', 'Seeds', 'Flowers', 'Stem'],
    sideEffects: [
      'May mildy slow blood clotting if taken in excessive concentrated extracts',
      'May lower blood sugar when combined with prescription antidiabetic drugs',
    ],
    precautions: [
      'Discontinue high-dose extracts 2 weeks before scheduled surgery',
      'Pregnant or nursing mothers should consult a physician before using concentrated oil',
    ],
    contraindications: [
      'Patients on prescription anticoagulants (warfarin, heparin)',
      'Severe hypoglycemia',
    ],
    preparationMethods:
        'Infuse 5-8 fresh leaves or 1 tsp dried leaves in 200ml boiling water for 5-7 minutes. Strain and add a spoonful of pure honey and fresh crushed black pepper.',
    dosageGuidelines: '1 to 2 cups of herbal infusion daily; 5 to 10 ml of fresh leaf extract.',
    habitat: 'Tropical and subtropical lowlands, home gardens, fertile moist soil.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'neem',
    commonName: 'Neem (Indian Lilac)',
    scientificName: 'Azadirachta indica',
    family: 'Meliaceae (Mahogany Family)',
    vernacularNames: {
      'Hindi': 'Neem',
      'Sanskrit': 'Nimba / Arishta',
      'Tamil': 'Veppam',
      'Spanish': 'Nim',
    },
    description:
        'Neem is a fast-growing evergreen tree celebrated for over four millennia in traditional pharmacopeias. Known as "Nature\'s Drugstore", every part contains potent limonoids and triterpenoids with broad-spectrum antimicrobial properties.',
    imageUrl:
        'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Topical treatment for acne, eczema, and skin infections',
      'Natural dental disinfectant for plaque and gingivitis',
      'Blood purification and liver detox support',
      'Potent antifungal and antibacterial application',
    ],
    healthBenefits: [
      'Cleanses dermal impurities and accelerates wound healing',
      'Assists in lipid and glucose homeostasis',
      'Supports healthy gut microbiome by inhibiting pathogens',
      'Enhances natural antibody defense',
    ],
    traditionalUses: [
      'Neem twigs (Datun) traditionally used as natural toothbrushes',
      'Crushed leaf paste applied directly to dermal eruptions and burns',
      'Leaves added to warm bathwater for relieving rashes and insect bites',
    ],
    activeConstituents: ['Azadirachtin', 'Nimbin', 'Nimbidin', 'Quercetin'],
    partsUsed: ['Leaves', 'Bark', 'Seeds', 'Oil'],
    sideEffects: [
      'High internal doses can cause gastric irritation or mild nausea',
      'Neem seed oil should NEVER be consumed internally by infants or children',
    ],
    precautions: [
      'Avoid continuous internal usage exceeding 2 weeks without a medical break',
      'Do a patch test before applying undiluted neem seed oil on sensitive skin',
    ],
    contraindications: [
      'Pregnancy & couples actively trying to conceive (has mild spermicidal properties in high doses)',
      'Autoimmune conditions unless supervised by a physician',
    ],
    preparationMethods:
        'Boil 10 fresh leaves in 500ml water until reduced by half for a topical skin toner or mouthwash. Grind fresh leaves into a smooth paste for localized skin application.',
    dosageGuidelines: 'Topical use as needed; internal leaf decoction 15-30 ml under guidance.',
    habitat: 'Arid, semi-arid, and tropical regions with well-drained soil.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'aloe_vera',
    commonName: 'Aloe Vera',
    scientificName: 'Aloe barbadensis miller',
    family: 'Asphodelaceae',
    vernacularNames: {
      'Hindi': 'Ghritkumari',
      'Sanskrit': 'Kumari',
      'Tamil': 'Kathalai',
      'Spanish': 'Sábila',
    },
    description:
        'Aloe Vera is a succulent plant species known worldwide for its thick fleshy leaves filled with nutrient-rich soothing gel. It contains over 75 active compounds including polysaccharides, vitamins A, C, E, minerals, and healing enzymes.',
    imageUrl:
        'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Instant soothing for first-degree thermal burns and sunburns',
      'Gastrointestinal relief from acid reflux, gastritis, and ulcers',
      'Deep cutaneous hydration and barrier repair',
      'Mild natural laxative (from inner latex when processed)',
    ],
    healthBenefits: [
      'Accelerates collagen synthesis in skin abrasions',
      'Reduces inflammatory erythema and irritation',
      'Alkalizes digestive tract and coats stomach lining',
      'Improves hair follicle strength and combats dandruff',
    ],
    traditionalUses: [
      'Fresh inner clear gel applied directly to sunburns and cuts',
      'Aloe gel blended with water and pinch of rock salt for morning gut cleanse',
      'Applied to scalp as an overnight conditioning hair pack',
    ],
    activeConstituents: ['Acemannan', 'Aloin', 'Bradykinase', 'Salicylic Acid'],
    partsUsed: ['Inner Gel', 'Leaf Latex'],
    sideEffects: [
      'Yellow leaf latex (aloin) can cause abdominal cramps and diarrhea if not rinsed off',
      'May lower potassium levels with prolonged high-dose oral laxative use',
    ],
    precautions: [
      'Always wash out the yellow latex resin when extracting fresh inner gel for oral consumption',
      'Ensure store-bought gel is pure and free from artificial fragrances if ingested',
    ],
    contraindications: [
      'Ulcerative colitis, Crohn\'s disease, and intestinal obstruction',
      'Children under 12 years of age for oral latex',
    ],
    preparationMethods:
        'Slice leaf horizontally, drain yellow sap for 10 minutes, scoop clear inner fillet. Blend 2 tbsp fresh gel with 1 glass of water or coconut water.',
    dosageGuidelines: 'Topical gel applied generously 2-3 times daily; oral gel 30ml daily.',
    habitat: 'Dry, sunny tropical and subtropical arid climates.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'ashwagandha',
    commonName: 'Ashwagandha (Indian Ginseng)',
    scientificName: 'Withania somnifera',
    family: 'Solanaceae (Nightshade Family)',
    vernacularNames: {
      'Hindi': 'Ashwagandha',
      'Sanskrit': 'Ashwagandha / Hayagandha',
      'Tamil': 'Amukkuram',
      'Spanish': 'Bufera',
    },
    description:
        'Ashwagandha is one of the most foundational herbs in Ayurvedic medicine. It is a premier adaptogen renowned for normalizing cortisol levels, enhancing cognitive vitality, fighting physical fatigue, and promoting deep restorative sleep.',
    imageUrl:
        'https://images.unsplash.com/photo-1611080626919-7cf5a9dbab5b?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Reduction of chronic anxiety, mental stress, and panic symptoms',
      'Improvement of sleep quality and insomnia mitigation',
      'Enhancement of physical stamina, muscle recovery, and vitality',
      'Cognitive focus, neuroprotection, and memory support',
    ],
    healthBenefits: [
      'Lowers serum cortisol and modulates adrenal stress responses',
      'Increases VO2 max and muscular strength output in athletes',
      'Supports healthy thyroid hormone synthesis (T3/T4 balance)',
      'Enhances natural male reproductive vitality and female hormone balance',
    ],
    traditionalUses: [
      'Root powder stirred into warm milk with honey and ghee at bedtime',
      'Formulated in herbal lehyams (jams) for post-illness convalescence',
    ],
    activeConstituents: ['Withanolides', 'Withaferin A', 'Sitoindosides', 'Alkaloids'],
    partsUsed: ['Roots', 'Leaves'],
    sideEffects: [
      'High doses may cause mild drowsiness or gastrointestinal upset',
      'May stimulate thyroid gland activity',
    ],
    precautions: [
      'Take with food or warm milk to avoid mild stomach irritation',
      'Inform your physician if you are taking prescription sedatives or thyroid medication',
    ],
    contraindications: [
      'Pregnancy (may trigger uterine spasms in very high pharmacological doses)',
      'Severe hyperthyroidism',
    ],
    preparationMethods:
        'Mix 1/2 tsp (3g) of pure root powder in 150ml warm milk or oat milk. Add a dash of cinnamon and 1/2 tsp raw honey before retiring to bed.',
    dosageGuidelines: '300mg to 600mg standardized root extract or 3g root powder once or twice daily.',
    habitat: 'Dry stony soil, semi-tropical arid scrublands.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'turmeric',
    commonName: 'Turmeric (Curcuma)',
    scientificName: 'Curcuma longa',
    family: 'Zingiberaceae (Ginger Family)',
    vernacularNames: {
      'Hindi': 'Haldi',
      'Sanskrit': 'Haridra',
      'Tamil': 'Manjal',
      'Spanish': 'Cúrcuma',
    },
    description:
        'Turmeric is a vibrant golden rhizome recognized as one of the most extensively researched medicinal spices on Earth. Its signature polyphenol, Curcumin, provides extraordinary systemic anti-inflammatory, antioxidant, and tissue-protective properties.',
    imageUrl:
        'https://images.unsplash.com/photo-1615485500704-8e990f9900f7?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Management of joint stiffness, arthritis, and inflammatory pain',
      'Accelerates tissue healing for cuts, sprains, and bruises',
      'Cardiovascular endothelial protection and lipid support',
      'Digestive anti-spasmodic and liver bile stimulation',
    ],
    healthBenefits: [
      'Potent inhibitor of NF-kB inflammatory cascade pathway',
      'Scavenges free radicals and boosts body\'s endogenous antioxidant enzymes',
      'Improves brain-derived neurotrophic factor (BDNF) levels',
      'Supports healthy skin radiance and reduces hyperpigmentation',
    ],
    traditionalUses: [
      '"Golden Milk" (Haldi Doodh) consumed for colds, aches, and bedtime healing',
      'Turmeric & mustard oil paste applied to sprains, bruises, and swollen joints',
      'Daily culinary base to preserve food and enhance systemic digestion',
    ],
    activeConstituents: ['Curcumin', 'Demethoxycurcumin', 'Turmerones', 'Zingiberene'],
    partsUsed: ['Rhizome / Root'],
    sideEffects: [
      'Rare mild stomach upset or reflux in individuals taking very large isolated extract doses',
    ],
    precautions: [
      'Always pair with a pinch of black pepper (piperine) and healthy fats to increase bioavailability by up to 2000%',
    ],
    contraindications: [
      'Bile duct obstruction and symptomatic gallstones',
      'Patients taking high-dose blood-thinning medications without medical supervision',
    ],
    preparationMethods:
        'Simmer 1/2 tsp turmeric powder with 1 cup milk, 1/4 tsp crushed black pepper, and 1/4 tsp ghee or coconut oil for 3 minutes. Sweeten with jaggery or honey.',
    dosageGuidelines: '500mg to 1500mg standardized curcumin with piperine daily; culinary use 1-3g daily.',
    habitat: 'Warm, humid tropical climates with abundant rainfall and rich soil.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'ginger',
    commonName: 'Ginger',
    scientificName: 'Zingiber officinale',
    family: 'Zingiberaceae (Ginger Family)',
    vernacularNames: {
      'Hindi': 'Adrak / Sonth (dry)',
      'Sanskrit': 'Ardraka / Shunti',
      'Tamil': 'Inji',
      'Spanish': 'Jengibre',
    },
    description:
        'Ginger is a globally celebrated rhizome with a spicy, warming aroma and profound therapeutic versatility. It is famous for relieving nausea, promoting gastric motility, dispersing respiratory phlegm, and improving peripheral blood circulation.',
    imageUrl:
        'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Immediate relief from motion sickness, morning sickness, and chemotherapy nausea',
      'Soothes chest congestion, mucus build-up, and productive coughs',
      'Relieves bloating, intestinal gas, and post-meal sluggishness',
      'Alleviates menstrual cramps (dysmenorrhea) and muscular soreness',
    ],
    healthBenefits: [
      'Gingerols provide potent gastroprotective and prokinetic actions',
      'Stimulates saliva, gastric juices, and bile enzyme secretions',
      'Inhibits prostaglandins to alleviate inflammatory muscle pain',
      'Natural thermogenic that activates peripheral blood flow',
    ],
    traditionalUses: [
      'Fresh ginger juice mixed with honey and crushed black pepper for persistent cough',
      'Ginger tea sipped 20 minutes before meals to stimulate low digestive fire (Agni)',
    ],
    activeConstituents: ['Gingerols', 'Shogaols', 'Zingiberene', 'Paradols'],
    partsUsed: ['Fresh & Dried Rhizome'],
    sideEffects: [
      'Excessive doses may trigger mild heartburn or acid sensation in sensitive individuals',
    ],
    precautions: [
      'Limit intake to under 4 grams of fresh ginger daily in pregnant women',
    ],
    contraindications: [
      'Active gastric ulcers with active bleeding',
      'Upcoming major surgery due to mild antiplatelet effects',
    ],
    preparationMethods:
        'Grate 1 inch of fresh peeled ginger into 250ml water. Simmer gently for 8-10 minutes. Add lemon juice and honey to taste.',
    dosageGuidelines: '1 to 3 cups of fresh ginger tea daily; 1-4 grams fresh root per day.',
    habitat: 'Humid tropical lowlands in rich, well-drained loam.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'peppermint',
    commonName: 'Peppermint',
    scientificName: 'Mentha piperita',
    family: 'Lamiaceae (Mint Family)',
    vernacularNames: {
      'Hindi': 'Pudina',
      'Sanskrit': 'Putiha',
      'Tamil': 'Pudhina',
      'Spanish': 'Menta Pipirita',
    },
    description:
        'Peppermint is a natural aromatic hybrid of watermint and spearmint. Its high concentration of menthol imparts a sharp cooling sensation that relaxes smooth muscles of the digestive tract and clears nasal breathing passages instantly.',
    imageUrl:
        'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Rapid relief from Irritable Bowel Syndrome (IBS) spasms and gas',
      'Clears sinus congestion and unblocks upper nasal airways',
      'Relieves tension headaches when applied topically to temples',
      'Soothes nausea, dyspepsia, and bad breath',
    ],
    healthBenefits: [
      'Menthol acts as a natural antispasmodic on gastrointestinal smooth muscle',
      'Provides cooling vasoconstriction to ease vascular throbbing headaches',
      'Exerts mild antibacterial action against oral bacteria',
      'Enhances alertness and reduces mental fatigue',
    ],
    traditionalUses: [
      'Peppermint tea sipped after rich, heavy meals to prevent bloating',
      'Steam inhalation with fresh mint leaves for stubborn sinus blockage',
      'Diluted peppermint oil massaged gently into temples and back of neck',
    ],
    activeConstituents: ['Menthol', 'Menthone', 'Rosmarinic Acid', 'Limonene'],
    partsUsed: ['Leaves', 'Essential Oil'],
    sideEffects: [
      'May relax lower esophageal sphincter and exacerbate GERD/acid reflux in some users',
    ],
    precautions: [
      'Do not apply concentrated essential oil near the face of infants or toddlers',
    ],
    contraindications: [
      'Severe gastroesophageal reflux disease (GERD) or hiatal hernia',
      'Gallbladder inflammation or severe liver damage',
    ],
    preparationMethods:
        'Steep 8-10 fresh leaves or 1 tsp dried peppermint leaves in freshly boiled water for 5 minutes. Inhale the refreshing steam while steeping.',
    dosageGuidelines: '2 to 3 cups of tea per day; enteric-coated oil capsules 0.2ml under advice.',
    habitat: 'Moist, shady soils along stream banks and garden beds.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'giloy',
    commonName: 'Giloy (Guduchi)',
    scientificName: 'Tinospora cordifolia',
    family: 'Menispermaceae (Moonseed Family)',
    vernacularNames: {
      'Hindi': 'Giloy / Guruch',
      'Sanskrit': 'Guduchi / Amrita (Immortality)',
      'Tamil': 'Seenthil Kodi',
      'Spanish': 'Tinospora',
    },
    description:
        'Giloy is an Ayurvedic climbing shrub crowned as "Amrita" (the root of immortality). It is widely celebrated as an antipyretic for recurrent seasonal fevers and a powerhouse immunomodulator that stimulates macrophage activity.',
    imageUrl:
        'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Antipyretic support for chronic fevers, viral flu, and dengue recovery',
      'Enhances body resistance and boosts platelet count during viral infections',
      'Supports healthy liver detoxification and uric acid elimination',
      'Regulates allergic rhinitis and chronic skin allergies',
    ],
    healthBenefits: [
      'Stimulates phagocytic and protective immune cell production',
      'Protects hepatocytes from toxin-induced cellular oxidation',
      'Helps maintain balanced blood sugar metabolism',
      'Purifies blood and clears systemic inflammatory toxins (Ama)',
    ],
    traditionalUses: [
      'Stem decoction (Kadha) consumed twice daily during viral fever recovery',
      'Giloy juice blended with Amla juice for comprehensive daily immunity booster',
    ],
    activeConstituents: ['Tinosporide', 'Cordifolioside A', 'Berberine', 'Palmatine'],
    partsUsed: ['Stem', 'Leaves', 'Root'],
    sideEffects: [
      'Generally very safe; excessive dose might cause mild constipation in dry body types',
    ],
    precautions: [
      'Monitor blood sugar levels if taking alongside antidiabetic pharmaceutical therapy',
    ],
    contraindications: [
      'Severe autoimmune flare-ups without medical oversight',
      'Pregnancy unless approved by a qualified Ayurvedic doctor',
    ],
    preparationMethods:
        'Crush a 4-inch piece of fresh stem, boil in 2 cups of water until 1/2 cup remains. Strain and drink warm.',
    dosageGuidelines: '15-30 ml stem decoction or 500mg standardized extract twice daily.',
    habitat: 'Tropical deciduous forests, climbing on large trees like Neem.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'brahmi',
    commonName: 'Brahmi (Waterhyssop)',
    scientificName: 'Bacopa monnieri',
    family: 'Plantaginaceae',
    vernacularNames: {
      'Hindi': 'Brahmi',
      'Sanskrit': 'Brahmi / Medhya Rasayana',
      'Tamil': 'Brahmi / Neerbrahmi',
      'Spanish': 'Bacopa',
    },
    description:
        'Brahmi is a revered nootropic creeping herb flourishing in wetlands. It has been used for centuries to sharpen memory recall, enhance synaptic transmission, alleviate mental fatigue, and soothe neuro-inflammation.',
    imageUrl:
        'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Enhancement of working memory, retention, and learning capacity',
      'Reduction of mental anxiety and ADHD symptoms in young and elderly',
      'Neuroprotective support against cognitive decline and brain fog',
      'Calming central nervous system overstimulation',
    ],
    healthBenefits: [
      'Bacosides repair damaged neurons by enhancing kinase activity and synaptic restoration',
      'Increases cerebral blood flow and neurotransmitter synthesis (serotonin, acetylcholine)',
      'Acts as a powerful neuro-antioxidant against oxidative stress in the hippocampus',
      'Helps maintain calm focus under high-pressure work or study',
    ],
    traditionalUses: [
      'Brahmi Ghee (medicated clarified butter) taken in the morning on an empty stomach',
      'Fresh leaf juice combined with raw honey for speech and intellect development',
    ],
    activeConstituents: ['Bacoside A & B', 'Bacopasides', 'Luteolin', 'Apigenin'],
    partsUsed: ['Whole Plant', 'Leaves', 'Stems'],
    sideEffects: [
      'May cause mild dry mouth or nausea if taken on an empty stomach without fats',
    ],
    precautions: [
      'Always consume with a lipid source (ghee, milk, coconut oil) to optimize bacoside uptake',
    ],
    contraindications: [
      'Bradycardia (slow heart rate) and gastrointestinal blockages',
    ],
    preparationMethods:
        'Infuse 1 tsp dried Brahmi in warm water or warm organic milk with 1/2 tsp ghee. Steep for 8 minutes.',
    dosageGuidelines: '300mg to 450mg standardized extract containing 55% bacosides daily.',
    habitat: 'Wet marshy wetlands, riverbanks, and tropical paddy margins.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'amla',
    commonName: 'Amla (Indian Gooseberry)',
    scientificName: 'Phyllanthus emblica',
    family: 'Phyllanthaceae',
    vernacularNames: {
      'Hindi': 'Amla',
      'Sanskrit': 'Amalaki / Dhatri',
      'Tamil': 'Nellikai',
      'Spanish': 'Grosella de la India',
    },
    description:
        'Amla is a sour, nutrient-dense fruit renowned as nature’s most stable source of Vitamin C and complex bioflavonoids. In traditional medicine, it is a premier rejuvenator (Rasayana) that supports cellular longevity, clear vision, and digestion.',
    imageUrl:
        'https://images.unsplash.com/photo-1598880940371-c756e015fea1?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Potent antioxidant booster for immune resilience and longevity',
      'Promotes vibrant hair growth, root strength, and prevents premature graying',
      'Assists digestive acid regulation and liver metabolism',
      'Enhances collagen production for radiant, youthful skin',
    ],
    healthBenefits: [
      'High tannin structure preserves Vitamin C potency even during gentle heating',
      'Lowers LDL cholesterol and maintains healthy lipid profiles',
      'Protects retina from oxidative photo-damage and eye strain',
      'Aids systemic cellular detoxification and gut flora vitality',
    ],
    traditionalUses: [
      'Key ingredient of Chyawanprash herbal jam taken with warm milk',
      'Fresh juice with a dash of honey consumed as a morning health tonic',
      'Dried fruit powder soaked in water and used as a hair conditioning wash',
    ],
    activeConstituents: ['Ascorbic Acid (Vitamin C)', 'Emblicanin A & B', 'Punigluconin', 'Gallic Acid'],
    partsUsed: ['Fruit', 'Seeds', 'Leaves'],
    sideEffects: [
      'Excess raw consumption may cause mild sour hyperacidity in sensitive stomachs',
    ],
    precautions: [
      'Drink plenty of water when consuming dried amla powder to stay well hydrated',
    ],
    contraindications: [
      'Acute dehydration or severe hypokalemia',
    ],
    preparationMethods:
        'Extract 20ml fresh juice from 2 fruits, mix with 100ml water and 1 tsp honey. Or take 1 tsp dry powder in warm water.',
    dosageGuidelines: '20ml fresh juice daily or 3-6 grams dried powder per day.',
    habitat: 'Tropical and subtropical deciduous forests and open fertile soils.',
    isSupportedInModel2: true,
  ),
  const Plant(
    id: 'chamomile',
    commonName: 'Chamomile',
    scientificName: 'Matricaria chamomilla',
    family: 'Asteraceae (Daisy Family)',
    vernacularNames: {
      'Hindi': 'Babuna',
      'Sanskrit': 'Chandrika',
      'Tamil': 'Chamomile',
      'Spanish': 'Manzanilla',
    },
    description:
        'Chamomile is a gentle daisy-like herb loved globally for its comforting apple-honey fragrance. Its rich apigenin content binds to GABA receptors in the brain, promoting tranquility, sound sleep, and easing digestive cramps.',
    imageUrl:
        'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Natural sleep aid and nighttime restlessness soother',
      'Gentle relief from stomach cramps, bloating, and infant colic',
      'Topical anti-inflammatory for eye puffiness and sensitive eczema',
      'Sore throat gargle and oral mucosal rinse',
    ],
    healthBenefits: [
      'Apigenin activates benzodiazepine receptors to induce calming neuro-relaxation',
      'Chamazulene reduces inflammatory cytokine production',
      'Relaxes visceral smooth muscle contractions in intestinal wall',
      'Soothes skin redness and allergic flare-ups',
    ],
    traditionalUses: [
      'Chamomile flower tea sipped 30 minutes before bedtime',
      'Cooled tea bags placed over tired eyes to reduce dark circles and swelling',
      'Herbal bath infusion to calm stressed skin and promote relaxation',
    ],
    activeConstituents: ['Apigenin', 'Bisabolol', 'Chamazulene', 'Matricin'],
    partsUsed: ['Dried Flowers'],
    sideEffects: [
      'Extremely rare allergic reactions in individuals severely allergic to ragweed or daisies',
    ],
    precautions: [
      'Check for asteraceae family plant sensitivities prior to topical skin applications',
    ],
    contraindications: [
      'Severe known allergies to daisies, marigolds, or ragweed',
    ],
    preparationMethods:
        'Steep 2 tsp dried chamomile blossoms in 200ml boiling water covered for 8-10 minutes. Cover while steeping to retain aromatic volatile oils.',
    dosageGuidelines: '1 to 3 cups of herbal infusion daily as needed.',
    habitat: 'Sunny meadows, temperate well-drained pastures, and garden borders.',
    isSupportedInModel2: false, // External API verified plant (sample outside internal model)
  ),
  const Plant(
    id: 'eucalyptus',
    commonName: 'Eucalyptus (Blue Gum)',
    scientificName: 'Eucalyptus globulus',
    family: 'Myrtaceae (Myrtle Family)',
    vernacularNames: {
      'Hindi': 'Nilgiri / Safeda',
      'Sanskrit': 'Tailaparna',
      'Tamil': 'Thailamaram',
      'Spanish': 'Eucalipto',
    },
    description:
        'Eucalyptus is a tall aromatic tree native to Australia and cultivated worldwide. Its leaves contain eucalyptol (cineole), a potent natural mucolytic and decongestant that rapidly opens clogged respiratory bronchia.',
    imageUrl:
        'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?auto=format&fit=crop&w=800&q=80',
    medicinalUses: [
      'Potent steam decongestant for chest colds, bronchitis, and sinusitis',
      'Topical muscle and joint balm for relieving stiffness',
      'Antiseptic inhalation for clearing viral respiratory pathways',
      'Natural insect repellent and antimicrobial air purifier',
    ],
    healthBenefits: [
      '1,8-Cineole breaks disulfide bonds in respiratory mucus to ease expectoration',
      'Exerts strong antiviral and antibacterial vapor activity',
      'Stimulates sensory cold receptors in the nose, improving sensation of airflow',
      'Reduces inflammatory airway hyperresponsiveness',
    ],
    traditionalUses: [
      'Steam inhalation: 3-4 drops of oil in a steaming bowl of water with a towel over head',
      'Chest rub: Diluted in coconut oil and massaged into chest and upper back before sleep',
    ],
    activeConstituents: ['1,8-Cineole (Eucalyptol)', 'Alpha-pinene', 'Limonene', 'Terpineol'],
    partsUsed: ['Leaves', 'Essential Oil'],
    sideEffects: [
      'Pure concentrated eucalyptus oil is toxic if swallowed undiluted!',
    ],
    precautions: [
      'NEVER ingest pure eucalyptus essential oil internally',
      'Do not apply directly to facial area of children under 3 years old',
    ],
    contraindications: [
      'Internal ingestion of pure essential oil',
      'Severe acute asthma attacks (steam vapor may trigger bronchospasm in rare cases)',
    ],
    preparationMethods:
        'Add 4-5 fresh crushed leaves or 3 drops of essential oil to a basin of steaming water. Inhale vapors deeply for 5-7 minutes.',
    dosageGuidelines: 'Steam inhalation 1-2 times daily; topical rub diluted to 2% in carrier oil.',
    habitat: 'Temperate to subtropical highlands and well-drained sunny hillsides.',
    isSupportedInModel2: false, // External API verified plant
  ),
];
