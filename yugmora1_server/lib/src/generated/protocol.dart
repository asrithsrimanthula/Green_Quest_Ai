/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yugmora1_server/src/generated/greenquest/models/badge.dart'
    as _ipaep02f;
import 'package:yugmora1_server/src/generated/greenquest/models/challenge_category.dart'
    as _iwj7o1t7;
import 'package:yugmora1_server/src/generated/greenquest/models/challenge_with_status_dto.dart'
    as _ic7ddaj0;
import 'package:yugmora1_server/src/generated/greenquest/models/leaderboard_row_dto.dart'
    as _ix5m41i2;
import 'package:yugmora1_server/src/generated/greenquest/models/public_achievement_dto.dart'
    as _ib1ndj8c;
import 'package:yugmora1_server/src/generated/greenquest/models/submission_detail_dto.dart'
    as _iaff5l5q;
import 'package:yugmora1_server/src/generated/greenquest/models/user_profile.dart'
    as _i8g9h1w9;
import 'greenquest/models/admin_action_type.dart' as _ih2ybqgu;
import 'greenquest/models/admin_overview_dto.dart' as _ip5gav8h;
import 'greenquest/models/admin_review.dart' as _iutcxv7q;
import 'greenquest/models/ai_verification_result.dart' as _ih5cc2z1;
import 'greenquest/models/analytics_summary_dto.dart' as _ib00763n;
import 'greenquest/models/badge.dart' as _iuunhlil;
import 'greenquest/models/badge_progress_dto.dart' as _ie8njswd;
import 'greenquest/models/category_stat_dto.dart' as _izfouaku;
import 'greenquest/models/challenge.dart' as _imgxptw2;
import 'greenquest/models/challenge_category.dart' as _iq1rm8yr;
import 'greenquest/models/challenge_difficulty.dart' as _ip758bup;
import 'greenquest/models/challenge_frequency.dart' as _it5hif3m;
import 'greenquest/models/challenge_with_status_dto.dart' as _i7bvwcz2;
import 'greenquest/models/college_stat_dto.dart' as _ipjtvvmx;
import 'greenquest/models/dashboard_summary_dto.dart' as _iqap62a8;
import 'greenquest/models/friendship.dart' as _i9rsd6i0;
import 'greenquest/models/greenquest_exception.dart' as _iadnn3fc;
import 'greenquest/models/image_fingerprint.dart' as _i2rpfj8s;
import 'greenquest/models/leaderboard_entry.dart' as _i1tl2k7c;
import 'greenquest/models/leaderboard_period.dart' as _i3bakkli;
import 'greenquest/models/leaderboard_row_dto.dart' as _iacl6jlr;
import 'greenquest/models/leaderboard_scope.dart' as _i53ed8hm;
import 'greenquest/models/profile_overview_dto.dart' as _inmeyu2j;
import 'greenquest/models/public_achievement_dto.dart' as _i4hx89ki;
import 'greenquest/models/submission.dart' as _iej6z7o5;
import 'greenquest/models/submission_detail_dto.dart' as _icx638se;
import 'greenquest/models/submission_result_dto.dart' as _i6u1vgqd;
import 'greenquest/models/submission_status.dart' as _il34fmj8;
import 'greenquest/models/time_series_point_dto.dart' as _iwp6apd8;
import 'greenquest/models/upload_init_dto.dart' as _idd1ania;
import 'greenquest/models/user_badge.dart' as _i96fhsj0;
import 'greenquest/models/user_profile.dart' as _ixkr9w68;
import 'greenquest/models/user_streak.dart' as _i6k6db4n;
import 'greenquest/models/xp_transaction.dart' as _itrogfhi;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'greenquest/models/admin_action_type.dart';
export 'greenquest/models/admin_overview_dto.dart';
export 'greenquest/models/admin_review.dart';
export 'greenquest/models/ai_verification_result.dart';
export 'greenquest/models/analytics_summary_dto.dart';
export 'greenquest/models/badge.dart';
export 'greenquest/models/badge_progress_dto.dart';
export 'greenquest/models/category_stat_dto.dart';
export 'greenquest/models/challenge.dart';
export 'greenquest/models/challenge_category.dart';
export 'greenquest/models/challenge_difficulty.dart';
export 'greenquest/models/challenge_frequency.dart';
export 'greenquest/models/challenge_with_status_dto.dart';
export 'greenquest/models/college_stat_dto.dart';
export 'greenquest/models/dashboard_summary_dto.dart';
export 'greenquest/models/friendship.dart';
export 'greenquest/models/greenquest_exception.dart';
export 'greenquest/models/image_fingerprint.dart';
export 'greenquest/models/leaderboard_entry.dart';
export 'greenquest/models/leaderboard_period.dart';
export 'greenquest/models/leaderboard_row_dto.dart';
export 'greenquest/models/leaderboard_scope.dart';
export 'greenquest/models/profile_overview_dto.dart';
export 'greenquest/models/public_achievement_dto.dart';
export 'greenquest/models/submission.dart';
export 'greenquest/models/submission_detail_dto.dart';
export 'greenquest/models/submission_result_dto.dart';
export 'greenquest/models/submission_status.dart';
export 'greenquest/models/time_series_point_dto.dart';
export 'greenquest/models/upload_init_dto.dart';
export 'greenquest/models/user_badge.dart';
export 'greenquest/models/user_profile.dart';
export 'greenquest/models/user_streak.dart';
export 'greenquest/models/xp_transaction.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ih2ybqgu.AdminActionType>,
          _is.getType<_ip5gav8h.AdminOverviewDto>,
          _is.getType<_iutcxv7q.AdminReview>,
          _is.getType<_ih5cc2z1.AIVerificationResult>,
          _is.getType<_ib00763n.AnalyticsSummaryDto>,
          _is.getType<_iuunhlil.Badge>,
          _is.getType<_ie8njswd.BadgeProgressDto>,
          _is.getType<_izfouaku.CategoryStatDto>,
          _is.getType<_imgxptw2.Challenge>,
          _is.getType<_iq1rm8yr.ChallengeCategory>,
          _is.getType<_ip758bup.ChallengeDifficulty>,
          _is.getType<_it5hif3m.ChallengeFrequency>,
          _is.getType<_i7bvwcz2.ChallengeWithStatusDto>,
          _is.getType<_ipjtvvmx.CollegeStatDto>,
          _is.getType<_iqap62a8.DashboardSummaryDto>,
          _is.getType<_i9rsd6i0.Friendship>,
          _is.getType<_iadnn3fc.GreenQuestException>,
          _is.getType<_i2rpfj8s.ImageFingerprint>,
          _is.getType<_i1tl2k7c.LeaderboardEntry>,
          _is.getType<_i3bakkli.LeaderboardPeriod>,
          _is.getType<_iacl6jlr.LeaderboardRowDto>,
          _is.getType<_i53ed8hm.LeaderboardScope>,
          _is.getType<_inmeyu2j.ProfileOverviewDto>,
          _is.getType<_i4hx89ki.PublicAchievementDto>,
          _is.getType<_iej6z7o5.Submission>,
          _is.getType<_icx638se.SubmissionDetailDto>,
          _is.getType<_i6u1vgqd.SubmissionResultDto>,
          _is.getType<_il34fmj8.SubmissionStatus>,
          _is.getType<_iwp6apd8.TimeSeriesPointDto>,
          _is.getType<_idd1ania.UploadInitDto>,
          _is.getType<_i96fhsj0.UserBadge>,
          _is.getType<_ixkr9w68.UserProfile>,
          _is.getType<_i6k6db4n.UserStreak>,
          _is.getType<_itrogfhi.XPTransaction>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ih2ybqgu.AdminActionType?>,
          _is.getType<_ip5gav8h.AdminOverviewDto?>,
          _is.getType<_iutcxv7q.AdminReview?>,
          _is.getType<_ih5cc2z1.AIVerificationResult?>,
          _is.getType<_ib00763n.AnalyticsSummaryDto?>,
          _is.getType<_iuunhlil.Badge?>,
          _is.getType<_ie8njswd.BadgeProgressDto?>,
          _is.getType<_izfouaku.CategoryStatDto?>,
          _is.getType<_imgxptw2.Challenge?>,
          _is.getType<_iq1rm8yr.ChallengeCategory?>,
          _is.getType<_ip758bup.ChallengeDifficulty?>,
          _is.getType<_it5hif3m.ChallengeFrequency?>,
          _is.getType<_i7bvwcz2.ChallengeWithStatusDto?>,
          _is.getType<_ipjtvvmx.CollegeStatDto?>,
          _is.getType<_iqap62a8.DashboardSummaryDto?>,
          _is.getType<_i9rsd6i0.Friendship?>,
          _is.getType<_iadnn3fc.GreenQuestException?>,
          _is.getType<_i2rpfj8s.ImageFingerprint?>,
          _is.getType<_i1tl2k7c.LeaderboardEntry?>,
          _is.getType<_i3bakkli.LeaderboardPeriod?>,
          _is.getType<_iacl6jlr.LeaderboardRowDto?>,
          _is.getType<_i53ed8hm.LeaderboardScope?>,
          _is.getType<_inmeyu2j.ProfileOverviewDto?>,
          _is.getType<_i4hx89ki.PublicAchievementDto?>,
          _is.getType<_iej6z7o5.Submission?>,
          _is.getType<_icx638se.SubmissionDetailDto?>,
          _is.getType<_i6u1vgqd.SubmissionResultDto?>,
          _is.getType<_il34fmj8.SubmissionStatus?>,
          _is.getType<_iwp6apd8.TimeSeriesPointDto?>,
          _is.getType<_idd1ania.UploadInitDto?>,
          _is.getType<_i96fhsj0.UserBadge?>,
          _is.getType<_ixkr9w68.UserProfile?>,
          _is.getType<_i6k6db4n.UserStreak?>,
          _is.getType<_itrogfhi.XPTransaction?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_iutcxv7q.AdminReview>>,
          _is.getType<List<_izfouaku.CategoryStatDto>>,
          _is.getType<List<_imgxptw2.Challenge>>,
          _is.getType<List<_iwp6apd8.TimeSeriesPointDto>>,
          _is.getType<List<_ipjtvvmx.CollegeStatDto>>,
          _is.getType<List<_ie8njswd.BadgeProgressDto>>,
          _is.getType<List<_icx638se.SubmissionDetailDto>>,
          _is.getType<List<_itrogfhi.XPTransaction>>,
          _is.getType<List<_i7bvwcz2.ChallengeWithStatusDto>>,
          _is.getType<List<_iacl6jlr.LeaderboardRowDto>>,
          _is.getType<List<_iuunhlil.Badge>>,
          _is.getType<List<_iaff5l5q.SubmissionDetailDto>>,
          _is.getType<List<_i8g9h1w9.UserProfile>>,
          _is.getType<List<_ipaep02f.Badge>>,
          _is.getType<List<_iwj7o1t7.ChallengeCategory>>,
          _is.getType<List<_ic7ddaj0.ChallengeWithStatusDto>>,
          _is.getType<List<_ix5m41i2.LeaderboardRowDto>>,
          _is.getType<List<_ib1ndj8c.PublicAchievementDto>>,
          _is.getType<List<int>>,
          _is.getType<Map<String, bool>>,
          _is.getType<Map<String, int>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AdminActionType',
          'AdminOverviewDto',
          'AdminReview',
          'AIVerificationResult',
          'AnalyticsSummaryDto',
          'Badge',
          'BadgeProgressDto',
          'CategoryStatDto',
          'Challenge',
          'ChallengeCategory',
          'ChallengeDifficulty',
          'ChallengeFrequency',
          'ChallengeWithStatusDto',
          'CollegeStatDto',
          'DashboardSummaryDto',
          'Friendship',
          'GreenQuestException',
          'ImageFingerprint',
          'LeaderboardEntry',
          'LeaderboardPeriod',
          'LeaderboardRowDto',
          'LeaderboardScope',
          'ProfileOverviewDto',
          'PublicAchievementDto',
          'Submission',
          'SubmissionDetailDto',
          'SubmissionResultDto',
          'SubmissionStatus',
          'TimeSeriesPointDto',
          'UploadInitDto',
          'UserBadge',
          'UserProfile',
          'UserStreak',
          'XPTransaction',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'admin_review',
      dartName: 'AdminReview',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'adminAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'adminDisplayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'actionType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AdminActionType',
        ),
        _isp.ColumnDefinition(
          name: 'targetType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'targetId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'previousValue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'newValue',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'admin_review_created_at_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'admin_review_target_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetType',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'targetId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ai_verification_result',
      dartName: 'AIVerificationResult',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'submissionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sha256Hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'perceptualHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'exactDuplicateFound',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'similarImageFound',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'similarSubmissionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'similarityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'activityRelevanceScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'matchedLabels',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'decision',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'analyzedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ai_verification_result_fk_0',
          columns: ['submissionId'],
          referenceTable: 'submission',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ai_verification_submission_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submissionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'badge',
      dartName: 'Badge',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'milestoneType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'threshold',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'xpBonus',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'badge__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'challenge',
      dartName: 'Challenge',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'categoryId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'categoryName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'objective',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChallengeDifficulty',
        ),
        _isp.ColumnDefinition(
          name: 'xpReward',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requiredEvidence',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'guidelines',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'frequency',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChallengeFrequency',
          columnDefault: '\'standard\'',
        ),
        _isp.ColumnDefinition(
          name: 'sampleImageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationKeywords',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isFeatured',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'completionCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'challenge_fk_0',
          columns: ['categoryId'],
          referenceTable: 'challenge_category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'challenge__slug__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'challenge_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'categoryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'challenge_difficulty_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'difficulty',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'challenge_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'challenge_category',
      dartName: 'ChallengeCategory',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'iconName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'challenge_category__slug__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'friendship',
      dartName: 'Friendship',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requesterProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'addresseeProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'accepted\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'friendship_fk_0',
          columns: ['requesterProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'friendship_fk_1',
          columns: ['addresseeProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'friendship_unique_pair_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requesterProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'addresseeProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'image_fingerprint',
      dartName: 'ImageFingerprint',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'submissionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sha256Hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'perceptualHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'colorHistogram',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'image_fingerprint_fk_0',
          columns: ['submissionId'],
          referenceTable: 'submission',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'image_fingerprint_submission_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submissionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'image_fingerprint_sha256_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sha256Hash',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'image_fingerprint_phash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'perceptualHash',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'leaderboard_entry',
      dartName: 'LeaderboardEntry',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'period',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LeaderboardPeriod',
        ),
        _isp.ColumnDefinition(
          name: 'periodKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'xp',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'completedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'leaderboard_entry_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'leaderboard_entry_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'period',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'periodKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'leaderboard_entry_rank_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'period',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'periodKey',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'xp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'submission',
      dartName: 'Submission',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'imageStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'locationLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SubmissionStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'xpAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'rewardedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isPublicConsent',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'aiConfidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'aiReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isFlaggedDuplicate',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isFlaggedSimilar',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'reviewedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'reviewerNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'submission_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'submission_fk_1',
          columns: ['challengeId'],
          referenceTable: 'challenge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'submission_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'submission_challenge_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'challengeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'submission_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'submission_submitted_at_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submittedAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_badge',
      dartName: 'UserBadge',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'badgeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'earnedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_badge_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'user_badge_fk_1',
          columns: ['badgeId'],
          referenceTable: 'badge',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_badge_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'badgeId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profile',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'college',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'community',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'totalXp',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'level',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'completedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'currentStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'longestStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastActivityDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isAdmin',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isSuspended',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'publicAchievementsOptIn',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'publicProfileOptIn',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile__username__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'username',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_user_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_total_xp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'totalXp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_college_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'college',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_streak',
      dartName: 'UserStreak',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'currentStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'longestStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastQualifiedDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'streakFreezeCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_streak_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_streak_profile_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'xp_transaction',
      dartName: 'XPTransaction',
      schema: 'public',
      module: 'yugmora1',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'submissionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'amount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'transactionKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'xp_transaction_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'xp_transaction__transactionKey__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'transactionKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'xp_tx_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'xp_tx_submission_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'submissionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          nullsDistinct: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'xp_tx_created_at_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ih2ybqgu.AdminActionType) {
      return _ih2ybqgu.AdminActionType.fromJson(data) as T;
    }
    if (t == _ip5gav8h.AdminOverviewDto) {
      return _ip5gav8h.AdminOverviewDto.fromJson(data) as T;
    }
    if (t == _iutcxv7q.AdminReview) {
      return _iutcxv7q.AdminReview.fromJson(data) as T;
    }
    if (t == _ih5cc2z1.AIVerificationResult) {
      return _ih5cc2z1.AIVerificationResult.fromJson(data) as T;
    }
    if (t == _ib00763n.AnalyticsSummaryDto) {
      return _ib00763n.AnalyticsSummaryDto.fromJson(data) as T;
    }
    if (t == _iuunhlil.Badge) {
      return _iuunhlil.Badge.fromJson(data) as T;
    }
    if (t == _ie8njswd.BadgeProgressDto) {
      return _ie8njswd.BadgeProgressDto.fromJson(data) as T;
    }
    if (t == _izfouaku.CategoryStatDto) {
      return _izfouaku.CategoryStatDto.fromJson(data) as T;
    }
    if (t == _imgxptw2.Challenge) {
      return _imgxptw2.Challenge.fromJson(data) as T;
    }
    if (t == _iq1rm8yr.ChallengeCategory) {
      return _iq1rm8yr.ChallengeCategory.fromJson(data) as T;
    }
    if (t == _ip758bup.ChallengeDifficulty) {
      return _ip758bup.ChallengeDifficulty.fromJson(data) as T;
    }
    if (t == _it5hif3m.ChallengeFrequency) {
      return _it5hif3m.ChallengeFrequency.fromJson(data) as T;
    }
    if (t == _i7bvwcz2.ChallengeWithStatusDto) {
      return _i7bvwcz2.ChallengeWithStatusDto.fromJson(data) as T;
    }
    if (t == _ipjtvvmx.CollegeStatDto) {
      return _ipjtvvmx.CollegeStatDto.fromJson(data) as T;
    }
    if (t == _iqap62a8.DashboardSummaryDto) {
      return _iqap62a8.DashboardSummaryDto.fromJson(data) as T;
    }
    if (t == _i9rsd6i0.Friendship) {
      return _i9rsd6i0.Friendship.fromJson(data) as T;
    }
    if (t == _iadnn3fc.GreenQuestException) {
      return _iadnn3fc.GreenQuestException.fromJson(data) as T;
    }
    if (t == _i2rpfj8s.ImageFingerprint) {
      return _i2rpfj8s.ImageFingerprint.fromJson(data) as T;
    }
    if (t == _i1tl2k7c.LeaderboardEntry) {
      return _i1tl2k7c.LeaderboardEntry.fromJson(data) as T;
    }
    if (t == _i3bakkli.LeaderboardPeriod) {
      return _i3bakkli.LeaderboardPeriod.fromJson(data) as T;
    }
    if (t == _iacl6jlr.LeaderboardRowDto) {
      return _iacl6jlr.LeaderboardRowDto.fromJson(data) as T;
    }
    if (t == _i53ed8hm.LeaderboardScope) {
      return _i53ed8hm.LeaderboardScope.fromJson(data) as T;
    }
    if (t == _inmeyu2j.ProfileOverviewDto) {
      return _inmeyu2j.ProfileOverviewDto.fromJson(data) as T;
    }
    if (t == _i4hx89ki.PublicAchievementDto) {
      return _i4hx89ki.PublicAchievementDto.fromJson(data) as T;
    }
    if (t == _iej6z7o5.Submission) {
      return _iej6z7o5.Submission.fromJson(data) as T;
    }
    if (t == _icx638se.SubmissionDetailDto) {
      return _icx638se.SubmissionDetailDto.fromJson(data) as T;
    }
    if (t == _i6u1vgqd.SubmissionResultDto) {
      return _i6u1vgqd.SubmissionResultDto.fromJson(data) as T;
    }
    if (t == _il34fmj8.SubmissionStatus) {
      return _il34fmj8.SubmissionStatus.fromJson(data) as T;
    }
    if (t == _iwp6apd8.TimeSeriesPointDto) {
      return _iwp6apd8.TimeSeriesPointDto.fromJson(data) as T;
    }
    if (t == _idd1ania.UploadInitDto) {
      return _idd1ania.UploadInitDto.fromJson(data) as T;
    }
    if (t == _i96fhsj0.UserBadge) {
      return _i96fhsj0.UserBadge.fromJson(data) as T;
    }
    if (t == _ixkr9w68.UserProfile) {
      return _ixkr9w68.UserProfile.fromJson(data) as T;
    }
    if (t == _i6k6db4n.UserStreak) {
      return _i6k6db4n.UserStreak.fromJson(data) as T;
    }
    if (t == _itrogfhi.XPTransaction) {
      return _itrogfhi.XPTransaction.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_ih2ybqgu.AdminActionType?>()) {
      return (data != null ? _ih2ybqgu.AdminActionType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip5gav8h.AdminOverviewDto?>()) {
      return (data != null ? _ip5gav8h.AdminOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iutcxv7q.AdminReview?>()) {
      return (data != null ? _iutcxv7q.AdminReview.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih5cc2z1.AIVerificationResult?>()) {
      return (data != null
              ? _ih5cc2z1.AIVerificationResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ib00763n.AnalyticsSummaryDto?>()) {
      return (data != null
              ? _ib00763n.AnalyticsSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iuunhlil.Badge?>()) {
      return (data != null ? _iuunhlil.Badge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie8njswd.BadgeProgressDto?>()) {
      return (data != null ? _ie8njswd.BadgeProgressDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izfouaku.CategoryStatDto?>()) {
      return (data != null ? _izfouaku.CategoryStatDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imgxptw2.Challenge?>()) {
      return (data != null ? _imgxptw2.Challenge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq1rm8yr.ChallengeCategory?>()) {
      return (data != null ? _iq1rm8yr.ChallengeCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ip758bup.ChallengeDifficulty?>()) {
      return (data != null
              ? _ip758bup.ChallengeDifficulty.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_it5hif3m.ChallengeFrequency?>()) {
      return (data != null ? _it5hif3m.ChallengeFrequency.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7bvwcz2.ChallengeWithStatusDto?>()) {
      return (data != null
              ? _i7bvwcz2.ChallengeWithStatusDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ipjtvvmx.CollegeStatDto?>()) {
      return (data != null ? _ipjtvvmx.CollegeStatDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqap62a8.DashboardSummaryDto?>()) {
      return (data != null
              ? _iqap62a8.DashboardSummaryDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9rsd6i0.Friendship?>()) {
      return (data != null ? _i9rsd6i0.Friendship.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iadnn3fc.GreenQuestException?>()) {
      return (data != null
              ? _iadnn3fc.GreenQuestException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i2rpfj8s.ImageFingerprint?>()) {
      return (data != null ? _i2rpfj8s.ImageFingerprint.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i1tl2k7c.LeaderboardEntry?>()) {
      return (data != null ? _i1tl2k7c.LeaderboardEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3bakkli.LeaderboardPeriod?>()) {
      return (data != null ? _i3bakkli.LeaderboardPeriod.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iacl6jlr.LeaderboardRowDto?>()) {
      return (data != null ? _iacl6jlr.LeaderboardRowDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i53ed8hm.LeaderboardScope?>()) {
      return (data != null ? _i53ed8hm.LeaderboardScope.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_inmeyu2j.ProfileOverviewDto?>()) {
      return (data != null ? _inmeyu2j.ProfileOverviewDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4hx89ki.PublicAchievementDto?>()) {
      return (data != null
              ? _i4hx89ki.PublicAchievementDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iej6z7o5.Submission?>()) {
      return (data != null ? _iej6z7o5.Submission.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icx638se.SubmissionDetailDto?>()) {
      return (data != null
              ? _icx638se.SubmissionDetailDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6u1vgqd.SubmissionResultDto?>()) {
      return (data != null
              ? _i6u1vgqd.SubmissionResultDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_il34fmj8.SubmissionStatus?>()) {
      return (data != null ? _il34fmj8.SubmissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwp6apd8.TimeSeriesPointDto?>()) {
      return (data != null ? _iwp6apd8.TimeSeriesPointDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idd1ania.UploadInitDto?>()) {
      return (data != null ? _idd1ania.UploadInitDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i96fhsj0.UserBadge?>()) {
      return (data != null ? _i96fhsj0.UserBadge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixkr9w68.UserProfile?>()) {
      return (data != null ? _ixkr9w68.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6k6db4n.UserStreak?>()) {
      return (data != null ? _i6k6db4n.UserStreak.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itrogfhi.XPTransaction?>()) {
      return (data != null ? _itrogfhi.XPTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_iutcxv7q.AdminReview>) {
      return (data as List)
              .map((e) => deserialize<_iutcxv7q.AdminReview>(e))
              .toList()
          as T;
    }
    if (t == List<_izfouaku.CategoryStatDto>) {
      return (data as List)
              .map((e) => deserialize<_izfouaku.CategoryStatDto>(e))
              .toList()
          as T;
    }
    if (t == List<_imgxptw2.Challenge>) {
      return (data as List)
              .map((e) => deserialize<_imgxptw2.Challenge>(e))
              .toList()
          as T;
    }
    if (t == List<_iwp6apd8.TimeSeriesPointDto>) {
      return (data as List)
              .map((e) => deserialize<_iwp6apd8.TimeSeriesPointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ipjtvvmx.CollegeStatDto>) {
      return (data as List)
              .map((e) => deserialize<_ipjtvvmx.CollegeStatDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ie8njswd.BadgeProgressDto>) {
      return (data as List)
              .map((e) => deserialize<_ie8njswd.BadgeProgressDto>(e))
              .toList()
          as T;
    }
    if (t == List<_icx638se.SubmissionDetailDto>) {
      return (data as List)
              .map((e) => deserialize<_icx638se.SubmissionDetailDto>(e))
              .toList()
          as T;
    }
    if (t == List<_itrogfhi.XPTransaction>) {
      return (data as List)
              .map((e) => deserialize<_itrogfhi.XPTransaction>(e))
              .toList()
          as T;
    }
    if (t == List<_i7bvwcz2.ChallengeWithStatusDto>) {
      return (data as List)
              .map((e) => deserialize<_i7bvwcz2.ChallengeWithStatusDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iacl6jlr.LeaderboardRowDto>) {
      return (data as List)
              .map((e) => deserialize<_iacl6jlr.LeaderboardRowDto>(e))
              .toList()
          as T;
    }
    if (t == List<_iuunhlil.Badge>) {
      return (data as List).map((e) => deserialize<_iuunhlil.Badge>(e)).toList()
          as T;
    }
    if (t == List<_iaff5l5q.SubmissionDetailDto>) {
      return (data as List)
              .map((e) => deserialize<_iaff5l5q.SubmissionDetailDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i8g9h1w9.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_i8g9h1w9.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_ipaep02f.Badge>) {
      return (data as List).map((e) => deserialize<_ipaep02f.Badge>(e)).toList()
          as T;
    }
    if (t == List<_iwj7o1t7.ChallengeCategory>) {
      return (data as List)
              .map((e) => deserialize<_iwj7o1t7.ChallengeCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_ic7ddaj0.ChallengeWithStatusDto>) {
      return (data as List)
              .map((e) => deserialize<_ic7ddaj0.ChallengeWithStatusDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ix5m41i2.LeaderboardRowDto>) {
      return (data as List)
              .map((e) => deserialize<_ix5m41i2.LeaderboardRowDto>(e))
              .toList()
          as T;
    }
    if (t == List<_ib1ndj8c.PublicAchievementDto>) {
      return (data as List)
              .map((e) => deserialize<_ib1ndj8c.PublicAchievementDto>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == Map<String, bool>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<bool>(v)),
          )
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ih2ybqgu.AdminActionType => 'AdminActionType',
      _ip5gav8h.AdminOverviewDto => 'AdminOverviewDto',
      _iutcxv7q.AdminReview => 'AdminReview',
      _ih5cc2z1.AIVerificationResult => 'AIVerificationResult',
      _ib00763n.AnalyticsSummaryDto => 'AnalyticsSummaryDto',
      _iuunhlil.Badge => 'Badge',
      _ie8njswd.BadgeProgressDto => 'BadgeProgressDto',
      _izfouaku.CategoryStatDto => 'CategoryStatDto',
      _imgxptw2.Challenge => 'Challenge',
      _iq1rm8yr.ChallengeCategory => 'ChallengeCategory',
      _ip758bup.ChallengeDifficulty => 'ChallengeDifficulty',
      _it5hif3m.ChallengeFrequency => 'ChallengeFrequency',
      _i7bvwcz2.ChallengeWithStatusDto => 'ChallengeWithStatusDto',
      _ipjtvvmx.CollegeStatDto => 'CollegeStatDto',
      _iqap62a8.DashboardSummaryDto => 'DashboardSummaryDto',
      _i9rsd6i0.Friendship => 'Friendship',
      _iadnn3fc.GreenQuestException => 'GreenQuestException',
      _i2rpfj8s.ImageFingerprint => 'ImageFingerprint',
      _i1tl2k7c.LeaderboardEntry => 'LeaderboardEntry',
      _i3bakkli.LeaderboardPeriod => 'LeaderboardPeriod',
      _iacl6jlr.LeaderboardRowDto => 'LeaderboardRowDto',
      _i53ed8hm.LeaderboardScope => 'LeaderboardScope',
      _inmeyu2j.ProfileOverviewDto => 'ProfileOverviewDto',
      _i4hx89ki.PublicAchievementDto => 'PublicAchievementDto',
      _iej6z7o5.Submission => 'Submission',
      _icx638se.SubmissionDetailDto => 'SubmissionDetailDto',
      _i6u1vgqd.SubmissionResultDto => 'SubmissionResultDto',
      _il34fmj8.SubmissionStatus => 'SubmissionStatus',
      _iwp6apd8.TimeSeriesPointDto => 'TimeSeriesPointDto',
      _idd1ania.UploadInitDto => 'UploadInitDto',
      _i96fhsj0.UserBadge => 'UserBadge',
      _ixkr9w68.UserProfile => 'UserProfile',
      _i6k6db4n.UserStreak => 'UserStreak',
      _itrogfhi.XPTransaction => 'XPTransaction',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('yugmora1.', '');
    }

    switch (data) {
      case _ih2ybqgu.AdminActionType():
        return 'AdminActionType';
      case _ip5gav8h.AdminOverviewDto():
        return 'AdminOverviewDto';
      case _iutcxv7q.AdminReview():
        return 'AdminReview';
      case _ih5cc2z1.AIVerificationResult():
        return 'AIVerificationResult';
      case _ib00763n.AnalyticsSummaryDto():
        return 'AnalyticsSummaryDto';
      case _iuunhlil.Badge():
        return 'Badge';
      case _ie8njswd.BadgeProgressDto():
        return 'BadgeProgressDto';
      case _izfouaku.CategoryStatDto():
        return 'CategoryStatDto';
      case _imgxptw2.Challenge():
        return 'Challenge';
      case _iq1rm8yr.ChallengeCategory():
        return 'ChallengeCategory';
      case _ip758bup.ChallengeDifficulty():
        return 'ChallengeDifficulty';
      case _it5hif3m.ChallengeFrequency():
        return 'ChallengeFrequency';
      case _i7bvwcz2.ChallengeWithStatusDto():
        return 'ChallengeWithStatusDto';
      case _ipjtvvmx.CollegeStatDto():
        return 'CollegeStatDto';
      case _iqap62a8.DashboardSummaryDto():
        return 'DashboardSummaryDto';
      case _i9rsd6i0.Friendship():
        return 'Friendship';
      case _iadnn3fc.GreenQuestException():
        return 'GreenQuestException';
      case _i2rpfj8s.ImageFingerprint():
        return 'ImageFingerprint';
      case _i1tl2k7c.LeaderboardEntry():
        return 'LeaderboardEntry';
      case _i3bakkli.LeaderboardPeriod():
        return 'LeaderboardPeriod';
      case _iacl6jlr.LeaderboardRowDto():
        return 'LeaderboardRowDto';
      case _i53ed8hm.LeaderboardScope():
        return 'LeaderboardScope';
      case _inmeyu2j.ProfileOverviewDto():
        return 'ProfileOverviewDto';
      case _i4hx89ki.PublicAchievementDto():
        return 'PublicAchievementDto';
      case _iej6z7o5.Submission():
        return 'Submission';
      case _icx638se.SubmissionDetailDto():
        return 'SubmissionDetailDto';
      case _i6u1vgqd.SubmissionResultDto():
        return 'SubmissionResultDto';
      case _il34fmj8.SubmissionStatus():
        return 'SubmissionStatus';
      case _iwp6apd8.TimeSeriesPointDto():
        return 'TimeSeriesPointDto';
      case _idd1ania.UploadInitDto():
        return 'UploadInitDto';
      case _i96fhsj0.UserBadge():
        return 'UserBadge';
      case _ixkr9w68.UserProfile():
        return 'UserProfile';
      case _i6k6db4n.UserStreak():
        return 'UserStreak';
      case _itrogfhi.XPTransaction():
        return 'XPTransaction';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AdminActionType') {
      return deserialize<_ih2ybqgu.AdminActionType>(data['data']);
    }
    if (dataClassName == 'AdminOverviewDto') {
      return deserialize<_ip5gav8h.AdminOverviewDto>(data['data']);
    }
    if (dataClassName == 'AdminReview') {
      return deserialize<_iutcxv7q.AdminReview>(data['data']);
    }
    if (dataClassName == 'AIVerificationResult') {
      return deserialize<_ih5cc2z1.AIVerificationResult>(data['data']);
    }
    if (dataClassName == 'AnalyticsSummaryDto') {
      return deserialize<_ib00763n.AnalyticsSummaryDto>(data['data']);
    }
    if (dataClassName == 'Badge') {
      return deserialize<_iuunhlil.Badge>(data['data']);
    }
    if (dataClassName == 'BadgeProgressDto') {
      return deserialize<_ie8njswd.BadgeProgressDto>(data['data']);
    }
    if (dataClassName == 'CategoryStatDto') {
      return deserialize<_izfouaku.CategoryStatDto>(data['data']);
    }
    if (dataClassName == 'Challenge') {
      return deserialize<_imgxptw2.Challenge>(data['data']);
    }
    if (dataClassName == 'ChallengeCategory') {
      return deserialize<_iq1rm8yr.ChallengeCategory>(data['data']);
    }
    if (dataClassName == 'ChallengeDifficulty') {
      return deserialize<_ip758bup.ChallengeDifficulty>(data['data']);
    }
    if (dataClassName == 'ChallengeFrequency') {
      return deserialize<_it5hif3m.ChallengeFrequency>(data['data']);
    }
    if (dataClassName == 'ChallengeWithStatusDto') {
      return deserialize<_i7bvwcz2.ChallengeWithStatusDto>(data['data']);
    }
    if (dataClassName == 'CollegeStatDto') {
      return deserialize<_ipjtvvmx.CollegeStatDto>(data['data']);
    }
    if (dataClassName == 'DashboardSummaryDto') {
      return deserialize<_iqap62a8.DashboardSummaryDto>(data['data']);
    }
    if (dataClassName == 'Friendship') {
      return deserialize<_i9rsd6i0.Friendship>(data['data']);
    }
    if (dataClassName == 'GreenQuestException') {
      return deserialize<_iadnn3fc.GreenQuestException>(data['data']);
    }
    if (dataClassName == 'ImageFingerprint') {
      return deserialize<_i2rpfj8s.ImageFingerprint>(data['data']);
    }
    if (dataClassName == 'LeaderboardEntry') {
      return deserialize<_i1tl2k7c.LeaderboardEntry>(data['data']);
    }
    if (dataClassName == 'LeaderboardPeriod') {
      return deserialize<_i3bakkli.LeaderboardPeriod>(data['data']);
    }
    if (dataClassName == 'LeaderboardRowDto') {
      return deserialize<_iacl6jlr.LeaderboardRowDto>(data['data']);
    }
    if (dataClassName == 'LeaderboardScope') {
      return deserialize<_i53ed8hm.LeaderboardScope>(data['data']);
    }
    if (dataClassName == 'ProfileOverviewDto') {
      return deserialize<_inmeyu2j.ProfileOverviewDto>(data['data']);
    }
    if (dataClassName == 'PublicAchievementDto') {
      return deserialize<_i4hx89ki.PublicAchievementDto>(data['data']);
    }
    if (dataClassName == 'Submission') {
      return deserialize<_iej6z7o5.Submission>(data['data']);
    }
    if (dataClassName == 'SubmissionDetailDto') {
      return deserialize<_icx638se.SubmissionDetailDto>(data['data']);
    }
    if (dataClassName == 'SubmissionResultDto') {
      return deserialize<_i6u1vgqd.SubmissionResultDto>(data['data']);
    }
    if (dataClassName == 'SubmissionStatus') {
      return deserialize<_il34fmj8.SubmissionStatus>(data['data']);
    }
    if (dataClassName == 'TimeSeriesPointDto') {
      return deserialize<_iwp6apd8.TimeSeriesPointDto>(data['data']);
    }
    if (dataClassName == 'UploadInitDto') {
      return deserialize<_idd1ania.UploadInitDto>(data['data']);
    }
    if (dataClassName == 'UserBadge') {
      return deserialize<_i96fhsj0.UserBadge>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ixkr9w68.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserStreak') {
      return deserialize<_i6k6db4n.UserStreak>(data['data']);
    }
    if (dataClassName == 'XPTransaction') {
      return deserialize<_itrogfhi.XPTransaction>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('yugmora1', this);
    _iacs.Protocol().registerHostProtocol('yugmora1', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iutcxv7q.AdminReview:
        return _iutcxv7q.AdminReview.t;
      case _ih5cc2z1.AIVerificationResult:
        return _ih5cc2z1.AIVerificationResult.t;
      case _iuunhlil.Badge:
        return _iuunhlil.Badge.t;
      case _imgxptw2.Challenge:
        return _imgxptw2.Challenge.t;
      case _iq1rm8yr.ChallengeCategory:
        return _iq1rm8yr.ChallengeCategory.t;
      case _i9rsd6i0.Friendship:
        return _i9rsd6i0.Friendship.t;
      case _i2rpfj8s.ImageFingerprint:
        return _i2rpfj8s.ImageFingerprint.t;
      case _i1tl2k7c.LeaderboardEntry:
        return _i1tl2k7c.LeaderboardEntry.t;
      case _iej6z7o5.Submission:
        return _iej6z7o5.Submission.t;
      case _i96fhsj0.UserBadge:
        return _i96fhsj0.UserBadge.t;
      case _ixkr9w68.UserProfile:
        return _ixkr9w68.UserProfile.t;
      case _i6k6db4n.UserStreak:
        return _i6k6db4n.UserStreak.t;
      case _itrogfhi.XPTransaction:
        return _itrogfhi.XPTransaction.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'yugmora1';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
