import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import 'gamification_service.dart';

/// Idempotently seeds environmental challenge categories, real-world challenges,
/// and milestone badges. Never seeds fake user achievements as real activity.
class SeedService {
  SeedService._();

  static Future<void> ensureSeedData(Session session) async {
    await _seedCategories(session);
    await _seedChallenges(session);
    await _seedBadges(session);
  }

  static Future<void> _seedCategories(Session session) async {
    final categories = <ChallengeCategory>[
      ChallengeCategory(
        slug: 'waste-management',
        name: 'Waste Management',
        description: 'Segregate, compost, and dispose of waste responsibly.',
        iconName: 'delete_sweep',
        colorHex: '#2E7D32',
        sortOrder: 1,
      ),
      ChallengeCategory(
        slug: 'tree-plantation',
        name: 'Tree Plantation',
        description: 'Plant and care for native saplings and urban greenery.',
        iconName: 'park',
        colorHex: '#1B5E20',
        sortOrder: 2,
      ),
      ChallengeCategory(
        slug: 'plastic-reduction',
        name: 'Plastic Reduction',
        description: 'Eliminate single-use plastics from daily routines.',
        iconName: 'block',
        colorHex: '#00796B',
        sortOrder: 3,
      ),
      ChallengeCategory(
        slug: 'water-conservation',
        name: 'Water Conservation',
        description: 'Reduce waste, harvest rainwater, and fix leaks.',
        iconName: 'water_drop',
        colorHex: '#0277BD',
        sortOrder: 4,
      ),
      ChallengeCategory(
        slug: 'recycling',
        name: 'Recycling',
        description:
            'Sort, repurpose, and route recyclables to proper streams.',
        iconName: 'recycling',
        colorHex: '#388E3C',
        sortOrder: 5,
      ),
      ChallengeCategory(
        slug: 'community-cleanup',
        name: 'Community Cleanup',
        description:
            'Restore parks, beaches, campuses, and neighborhood streets.',
        iconName: 'cleaning_services',
        colorHex: '#43A047',
        sortOrder: 6,
      ),
      ChallengeCategory(
        slug: 'energy-conservation',
        name: 'Energy Conservation',
        description: 'Lower power demand with smarter lighting and appliances.',
        iconName: 'bolt',
        colorHex: '#F9A825',
        sortOrder: 7,
      ),
      ChallengeCategory(
        slug: 'sustainable-lifestyle',
        name: 'Sustainable Lifestyle',
        description:
            'Build lasting eco-habits through transit, food, and advocacy.',
        iconName: 'eco',
        colorHex: '#558B2F',
        sortOrder: 8,
      ),
    ];

    for (final cat in categories) {
      final existing = await ChallengeCategory.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(cat.slug),
      );
      if (existing == null) {
        await ChallengeCategory.db.insertRow(session, cat);
      }
    }
  }

  static Future<void> _seedChallenges(Session session) async {
    final allCategories = await ChallengeCategory.db.find(session);
    final catBySlug = {for (final c in allCategories) c.slug: c};

    Challenge makeChallenge({
      required String slug,
      required String title,
      required String categorySlug,
      required String description,
      required String instructions,
      required String objective,
      required ChallengeDifficulty difficulty,
      required int estimatedMinutes,
      required String requiredEvidence,
      required String guidelines,
      required String keywords,
      ChallengeFrequency frequency = ChallengeFrequency.standard,
      bool isFeatured = false,
      String? sampleImageUrl,
    }) {
      final cat = catBySlug[categorySlug]!;
      return Challenge(
        slug: slug,
        title: title,
        categoryId: cat.id!,
        categoryName: cat.name,
        description: description,
        instructions: instructions,
        objective: objective,
        difficulty: difficulty,
        xpReward: GamificationService.canonicalXpForDifficulty(difficulty),
        estimatedMinutes: estimatedMinutes,
        requiredEvidence: requiredEvidence,
        guidelines: guidelines,
        frequency: frequency,
        verificationKeywords: keywords,
        isActive: true,
        isFeatured: isFeatured,
        completionCount: 0,
        sampleImageUrl: sampleImageUrl,
      );
    }

    final seeds = <Challenge>[
      makeChallenge(
        slug: 'segregate-household-waste',
        title: 'Segregate Household Waste into Dry & Wet Bins',
        categorySlug: 'waste-management',
        description:
            'Separate your daily household waste into clearly labeled wet/organic and dry/recyclable containers before collection.',
        instructions:
            '1. Set up two distinct bins or bags (wet organic and dry recyclable).\n2. Sort today’s household waste accurately.\n3. Label both containers for easy daily reuse.',
        objective:
            'Prevent landfill contamination and improve composting and recycling recovery rates.',
        difficulty: ChallengeDifficulty.easy,
        estimatedMinutes: 15,
        requiredEvidence:
            'Clear photo showing both separated waste bins with visible contents or labels.',
        guidelines:
            'Use good lighting. Do not upload stock images or repeat photos from previous submissions.',
        keywords: 'waste,bin,segregation,organic,dry,recycle,green,sort',
        frequency: ChallengeFrequency.weekly,
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'plant-native-sapling',
        title: 'Plant and Mulch a Native Sapling',
        categorySlug: 'tree-plantation',
        description:
            'Plant a region-appropriate native sapling in soil, add protective mulch, and record its location for ongoing care.',
        instructions:
            '1. Select a native species suited for your local climate.\n2. Dig a hole twice as wide as the root ball.\n3. Plant, water thoroughly, and add organic mulch around the base.',
        objective:
            'Expand local urban tree cover and support biodiversity with resilient native species.',
        difficulty: ChallengeDifficulty.medium,
        estimatedMinutes: 45,
        requiredEvidence:
            'Photo of the newly planted sapling in soil with visible planting area and watering.',
        guidelines:
            'Ensure the plant and surrounding soil are clearly visible. Avoid damaging existing roots.',
        keywords: 'tree,sapling,plant,soil,leaf,foliage,green,garden,pot',
        frequency: ChallengeFrequency.weekly,
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'plastic-free-commute-kit',
        title: 'Carry a Zero-Plastic Daily Kit',
        categorySlug: 'plastic-reduction',
        description:
            'Replace disposable bottles, cutlery, and shopping bags for a full day using a reusable zero-plastic kit.',
        instructions:
            '1. Pack a reusable steel/glass water bottle, cloth tote bag, and reusable cutlery.\n2. Avoid buying single-use plastic items all day.\n3. Capture your assembled kit in use.',
        objective:
            'Cut everyday single-use plastic waste through repeatable daily habits.',
        difficulty: ChallengeDifficulty.easy,
        estimatedMinutes: 10,
        requiredEvidence:
            'Photo of your reusable bottle, cloth bag, and container kit.',
        guidelines:
            'Show actual reusable items you carry—no product catalog screenshots.',
        keywords: 'bottle,reusable,cloth,bag,steel,tote,plastic-free,eco',
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'community-park-cleanup',
        title: 'Lead a 30-Minute Neighborhood Cleanup',
        categorySlug: 'community-cleanup',
        description:
            'Grab gloves and reusable bags to collect litter from a local park, campus walkway, or street corner and dispose of it responsibly.',
        instructions:
            '1. Put on protective gloves.\n2. Collect littered items safely across a 50–100 meter stretch.\n3. Sort recyclables separately and drop waste at a proper collection point.',
        objective:
            'Remove street and park litter before it enters storm drains and waterways.',
        difficulty: ChallengeDifficulty.hard,
        estimatedMinutes: 60,
        requiredEvidence:
            'Clear photo showing collected litter bags and the cleaned public space.',
        guidelines:
            'Prioritize personal safety—avoid sharps or hazardous waste. Include teammates only with consent.',
        keywords: 'cleanup,park,litter,bag,gloves,outdoor,street,community',
        frequency: ChallengeFrequency.monthly,
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'rainwater-or-greywater-capture',
        title: 'Set Up a Greywater / Water-Saving Collector',
        categorySlug: 'water-conservation',
        description:
            'Collect rinse water from kitchen vegetables or AC condensation to irrigate houseplants or garden beds.',
        instructions:
            '1. Place a clean bucket or container beneath an approved runoff or rinse station.\n2. Collect usable water.\n3. Use it directly to water plants or clean outdoor surfaces.',
        objective:
            'Reduce potable water consumption for non-drinking household tasks.',
        difficulty: ChallengeDifficulty.medium,
        estimatedMinutes: 25,
        requiredEvidence:
            'Photo showing the water collection container and plants being watered.',
        guidelines:
            'Only use soap-free or plant-safe greywater for irrigation.',
        keywords:
            'water,bucket,conservation,plant,tap,rainwater,blue,irrigation',
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'ewaste-drop-off',
        title: 'Recycle E-Waste at an Authorized Drop-Off',
        categorySlug: 'recycling',
        description:
            'Gather broken cables, old batteries, or defunct electronics and deliver them to a certified e-waste recycling point.',
        instructions:
            '1. Collect unused electronic items and wipe any personal data.\n2. Locate an authorized municipal or retail e-waste drop-off bin.\n3. Deposit the items safely and capture the drop-off.',
        objective:
            'Keep heavy metals out of landfills and recover reusable electronic materials.',
        difficulty: ChallengeDifficulty.medium,
        estimatedMinutes: 40,
        requiredEvidence:
            'Photo of your sorted e-waste items at the collection bin or drop-off center.',
        guidelines: 'Do not open batteries or remove hazardous components.',
        keywords: 'ewaste,electronics,recycle,bin,cables,battery,drop-off',
        frequency: ChallengeFrequency.monthly,
      ),
      makeChallenge(
        slug: 'home-energy-audit',
        title: 'Switch Off Standby Loads & Audit Room Lighting',
        categorySlug: 'energy-conservation',
        description:
            'Inspect one study or living area to turn off vampire power strips, replace or switch to LED lighting, and maximize natural daylight.',
        instructions:
            '1. Identify idle chargers, monitors, or appliances plugged in.\n2. Unplug or switch off unused power strips.\n3. Note lighting wattage and use natural light where possible.',
        objective:
            'Cut unnecessary standby electricity usage and promote energy awareness.',
        difficulty: ChallengeDifficulty.easy,
        estimatedMinutes: 20,
        requiredEvidence:
            'Photo showing switched-off power strip or daylight/LED workspace setup.',
        guidelines:
            'Never unplug critical medical, refrigeration, or safety equipment.',
        keywords: 'energy,light,led,switch,power,solar,window,room',
      ),
      makeChallenge(
        slug: 'compost-starter-bin',
        title: 'Start a Kitchen Compost Container',
        categorySlug: 'waste-management',
        description:
            'Build an aerated compost bin layered with fruit/vegetable scraps (greens) and dry leaves or cardboard (browns).',
        instructions:
            '1. Pick a ventilated container.\n2. Layer dry browns at the bottom and add kitchen scraps.\n3. Cover lightly with soil or more browns and keep mildly damp.',
        objective:
            'Divert organic waste from landfills and produce nutrient-rich soil.',
        difficulty: ChallengeDifficulty.hard,
        estimatedMinutes: 50,
        requiredEvidence:
            'Photo showing layered organic scraps and dry matter inside your compost bin.',
        guidelines:
            'Avoid meat, dairy, and oily food scraps in home compost setups.',
        keywords: 'compost,organic,soil,leaves,bin,waste,brown,green',
      ),
      makeChallenge(
        slug: 'public-awareness-campaign',
        title: 'Host a Sustainability Awareness Session',
        categorySlug: 'sustainable-lifestyle',
        description:
            'Run a short workshop, poster drive, or campus talk teaching peers practical waste sorting, recycling, or water-saving habits.',
        instructions:
            '1. Prepare clear educational materials (posters or slides).\n2. Lead a 15–30 minute session for classmates or neighbors.\n3. Share practical takeaways participants can adopt immediately.',
        objective:
            'Multiply civic impact by turning individual action into shared community knowledge.',
        difficulty: ChallengeDifficulty.expert,
        estimatedMinutes: 120,
        requiredEvidence:
            'Photo of your awareness poster, session board, or workshop activity (consent obtained for people shown).',
        guidelines:
            'Blur or omit faces if participants have not given public display consent.',
        keywords: 'awareness,campaign,poster,workshop,eco,community,group',
        frequency: ChallengeFrequency.monthly,
        isFeatured: true,
      ),
      makeChallenge(
        slug: 'campus-tree-drive',
        title: 'Organize a Multi-Sapling Plantation Drive',
        categorySlug: 'tree-plantation',
        description:
            'Coordinate with friends, classmates, or a local RWA to plant at least five saplings and assign a watering steward for each.',
        instructions:
            '1. Obtain site permission from campus or local authorities.\n2. Coordinate volunteers and plant 5+ native saplings.\n3. Assign care schedules for the first 90 days.',
        objective:
            'Create durable, cared-for green zones through collective civic stewardship.',
        difficulty: ChallengeDifficulty.expert,
        estimatedMinutes: 150,
        requiredEvidence:
            'Wide photo showing multiple planted saplings and planting tools/volunteers.',
        guidelines:
            'Include site permission details in your description when planting in public spaces.',
        keywords: 'trees,plantation,drive,sapling,group,foliage,park,soil',
      ),
      makeChallenge(
        slug: 'upcycle-household-item',
        title: 'Upcycle a Packaging Container into Useful Storage',
        categorySlug: 'recycling',
        description:
            'Give a glass jar, carton, or tin container a functional second life as a planter, desk organizer, or pantry jar.',
        instructions:
            '1. Clean and dry a discarded container thoroughly.\n2. Repurpose it cleanly for storage or indoor planting.\n3. Label or decorate it for lasting reuse.',
        objective:
            'Extend material lifecycles and lower demand for new packaging.',
        difficulty: ChallengeDifficulty.easy,
        estimatedMinutes: 20,
        requiredEvidence:
            'Photo showing the repurposed container actively used as storage or a planter.',
        guidelines: 'Ensure sharp tin edges are smoothed or safely covered.',
        keywords: 'upcycle,jar,bottle,planter,recycle,craft,storage,reuse',
      ),
      makeChallenge(
        slug: 'plastic-audit-week',
        title: 'Conduct a Household Single-Use Plastic Audit',
        categorySlug: 'plastic-reduction',
        description:
            'Collect and categorize every single-use plastic item your household uses across 48 hours and plan two concrete swaps.',
        instructions:
            '1. Gather clean used single-use plastic wrappers, bottles, and bags.\n2. Group them by type (films, bottles, cutlery).\n3. Write down two realistic reusable swaps in your submission notes.',
        objective:
            'Make hidden plastic habits visible so households can target the biggest sources first.',
        difficulty: ChallengeDifficulty.medium,
        estimatedMinutes: 35,
        requiredEvidence:
            'Photo showing the sorted plastic audit items alongside your swap list.',
        guidelines:
            'Rinse items before sorting and recycle eligible categories afterward.',
        keywords: 'plastic,audit,wrapper,bottle,sort,swap,list,waste',
        frequency: ChallengeFrequency.weekly,
      ),
    ];

    for (final challenge in seeds) {
      final existing = await Challenge.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(challenge.slug),
      );
      if (existing == null) {
        await Challenge.db.insertRow(session, challenge);
      }
    }
  }

  static Future<void> _seedBadges(Session session) async {
    final badges = <Badge>[
      Badge(
        code: 'first_action',
        title: 'First Green Step',
        description:
            'Complete your very first approved environmental challenge.',
        iconName: 'eco',
        colorHex: '#2E7D32',
        milestoneType: 'completions',
        threshold: 1,
        xpBonus: 25,
        isActive: true,
      ),
      Badge(
        code: 'five_actions',
        title: 'Civic Catalyst',
        description: 'Complete 5 approved environmental challenges.',
        iconName: 'volunteer_activism',
        colorHex: '#1B5E20',
        milestoneType: 'completions',
        threshold: 5,
        xpBonus: 75,
        isActive: true,
      ),
      Badge(
        code: 'ten_actions',
        title: 'Planet Steward',
        description: 'Complete 10 approved environmental challenges.',
        iconName: 'public',
        colorHex: '#00695C',
        milestoneType: 'completions',
        threshold: 10,
        xpBonus: 150,
        isActive: true,
      ),
      Badge(
        code: 'xp_250',
        title: 'Rising Sprout',
        description: 'Earn 250 total XP through verified civic actions.',
        iconName: 'spa',
        colorHex: '#558B2F',
        milestoneType: 'xp',
        threshold: 250,
        xpBonus: 30,
        isActive: true,
      ),
      Badge(
        code: 'xp_1000',
        title: 'Canopy Guardian',
        description: 'Earn 1,000 total XP through verified civic actions.',
        iconName: 'forest',
        colorHex: '#2E7D32',
        milestoneType: 'xp',
        threshold: 1000,
        xpBonus: 100,
        isActive: true,
      ),
      Badge(
        code: 'xp_2500',
        title: 'Sustainability Champion',
        description: 'Reach 2,500 total XP and inspire the leaderboard.',
        iconName: 'workspace_premium',
        colorHex: '#F9A825',
        milestoneType: 'xp',
        threshold: 2500,
        xpBonus: 250,
        isActive: true,
      ),
      Badge(
        code: 'streak_3',
        title: '3-Day Momentum',
        description: 'Maintain an active eco-streak for 3 consecutive days.',
        iconName: 'local_fire_department',
        colorHex: '#EF6C00',
        milestoneType: 'streak',
        threshold: 3,
        xpBonus: 40,
        isActive: true,
      ),
      Badge(
        code: 'streak_7',
        title: 'Weekly Habit Builder',
        description: 'Maintain an active eco-streak for 7 consecutive days.',
        iconName: 'whatshot',
        colorHex: '#D84315',
        milestoneType: 'streak',
        threshold: 7,
        xpBonus: 100,
        isActive: true,
      ),
    ];

    for (final badge in badges) {
      final existing = await Badge.db.findFirstRow(
        session,
        where: (t) => t.code.equals(badge.code),
      );
      if (existing == null) {
        await Badge.db.insertRow(session, badge);
      }
    }
  }
}
