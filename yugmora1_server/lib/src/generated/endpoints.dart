/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:yugmora1_server/src/generated/greenquest/models/challenge_difficulty.dart'
    as _i1lvijaf;
import 'package:yugmora1_server/src/generated/greenquest/models/challenge_frequency.dart'
    as _ityd4xnt;
import 'package:yugmora1_server/src/generated/greenquest/models/leaderboard_period.dart'
    as _ifbhmxlx;
import 'package:yugmora1_server/src/generated/greenquest/models/leaderboard_scope.dart'
    as _i8qyavsh;
import 'package:yugmora1_server/src/generated/greenquest/models/submission_status.dart'
    as _iq9cwxzj;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../greenquest/endpoints/admin_endpoint.dart' as _i7k82yev;
import '../greenquest/endpoints/analytics_endpoint.dart' as _i9r94lmh;
import '../greenquest/endpoints/challenge_endpoint.dart' as _ikqufiu3;
import '../greenquest/endpoints/gamification_endpoint.dart' as _ihtekao7;
import '../greenquest/endpoints/gq_auth_endpoint.dart' as _i9g5p3oz;
import '../greenquest/endpoints/public_showcase_endpoint.dart' as _ivs2xiaa;
import '../greenquest/endpoints/submission_endpoint.dart' as _in071mnb;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'admin': _i7k82yev.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'analytics': _i9r94lmh.AnalyticsEndpoint()
        ..initialize(
          server,
          'analytics',
          null,
        ),
      'challenge': _ikqufiu3.ChallengeEndpoint()
        ..initialize(
          server,
          'challenge',
          null,
        ),
      'gamification': _ihtekao7.GamificationEndpoint()
        ..initialize(
          server,
          'gamification',
          null,
        ),
      'gqAuth': _i9g5p3oz.GqAuthEndpoint()
        ..initialize(
          server,
          'gqAuth',
          null,
        ),
      'publicShowcase': _ivs2xiaa.PublicShowcaseEndpoint()
        ..initialize(
          server,
          'publicShowcase',
          null,
        ),
      'submission': _in071mnb.SubmissionEndpoint()
        ..initialize(
          server,
          'submission',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['admin'] = _is.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getOverview': _is.MethodConnector(
          name: 'getOverview',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .getOverview(session),
        ),
        'listSubmissions': _is.MethodConnector(
          name: 'listSubmissions',
          params: {
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_iq9cwxzj.SubmissionStatus?>(),
              nullable: true,
            ),
            'flaggedOnly': _is.ParameterDescription(
              name: 'flaggedOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .listSubmissions(
                    session,
                    statusFilter: params['statusFilter'],
                    flaggedOnly: params['flaggedOnly'],
                    limit: params['limit'],
                  ),
        ),
        'reviewSubmission': _is.MethodConnector(
          name: 'reviewSubmission',
          params: {
            'submissionId': _is.ParameterDescription(
              name: 'submissionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'approve': _is.ParameterDescription(
              name: 'approve',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .reviewSubmission(
                    session,
                    submissionId: params['submissionId'],
                    approve: params['approve'],
                    reason: params['reason'],
                  ),
        ),
        'listUsers': _is.MethodConnector(
          name: 'listUsers',
          params: {
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i7k82yev.AdminEndpoint).listUsers(
                    session,
                    search: params['search'],
                    limit: params['limit'],
                  ),
        ),
        'setUserAdmin': _is.MethodConnector(
          name: 'setUserAdmin',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isAdmin': _is.ParameterDescription(
              name: 'isAdmin',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i7k82yev.AdminEndpoint).setUserAdmin(
                    session,
                    userProfileId: params['userProfileId'],
                    isAdmin: params['isAdmin'],
                    reason: params['reason'],
                  ),
        ),
        'setUserSuspended': _is.MethodConnector(
          name: 'setUserSuspended',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isSuspended': _is.ParameterDescription(
              name: 'isSuspended',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .setUserSuspended(
                    session,
                    userProfileId: params['userProfileId'],
                    isSuspended: params['isSuspended'],
                    reason: params['reason'],
                  ),
        ),
        'saveChallenge': _is.MethodConnector(
          name: 'saveChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'instructions': _is.ParameterDescription(
              name: 'instructions',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'objective': _is.ParameterDescription(
              name: 'objective',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'difficulty': _is.ParameterDescription(
              name: 'difficulty',
              type: _is.getType<_i1lvijaf.ChallengeDifficulty>(),
              nullable: false,
            ),
            'xpReward': _is.ParameterDescription(
              name: 'xpReward',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'estimatedMinutes': _is.ParameterDescription(
              name: 'estimatedMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'requiredEvidence': _is.ParameterDescription(
              name: 'requiredEvidence',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'guidelines': _is.ParameterDescription(
              name: 'guidelines',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationKeywords': _is.ParameterDescription(
              name: 'verificationKeywords',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'frequency': _is.ParameterDescription(
              name: 'frequency',
              type: _is.getType<_ityd4xnt.ChallengeFrequency>(),
              nullable: false,
            ),
            'isFeatured': _is.ParameterDescription(
              name: 'isFeatured',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'isActive': _is.ParameterDescription(
              name: 'isActive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i7k82yev.AdminEndpoint).saveChallenge(
                    session,
                    challengeId: params['challengeId'],
                    title: params['title'],
                    categoryId: params['categoryId'],
                    description: params['description'],
                    instructions: params['instructions'],
                    objective: params['objective'],
                    difficulty: params['difficulty'],
                    xpReward: params['xpReward'],
                    estimatedMinutes: params['estimatedMinutes'],
                    requiredEvidence: params['requiredEvidence'],
                    guidelines: params['guidelines'],
                    verificationKeywords: params['verificationKeywords'],
                    frequency: params['frequency'],
                    isFeatured: params['isFeatured'],
                    isActive: params['isActive'],
                  ),
        ),
        'deleteChallenge': _is.MethodConnector(
          name: 'deleteChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .deleteChallenge(
                    session,
                    challengeId: params['challengeId'],
                    reason: params['reason'],
                  ),
        ),
        'listBadges': _is.MethodConnector(
          name: 'listBadges',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['admin'] as _i7k82yev.AdminEndpoint)
                  .listBadges(session),
        ),
        'createBadge': _is.MethodConnector(
          name: 'createBadge',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'iconName': _is.ParameterDescription(
              name: 'iconName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'colorHex': _is.ParameterDescription(
              name: 'colorHex',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'milestoneType': _is.ParameterDescription(
              name: 'milestoneType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'threshold': _is.ParameterDescription(
              name: 'threshold',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'xpBonus': _is.ParameterDescription(
              name: 'xpBonus',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['admin'] as _i7k82yev.AdminEndpoint).createBadge(
                    session,
                    code: params['code'],
                    title: params['title'],
                    description: params['description'],
                    iconName: params['iconName'],
                    colorHex: params['colorHex'],
                    milestoneType: params['milestoneType'],
                    threshold: params['threshold'],
                    xpBonus: params['xpBonus'],
                  ),
        ),
      },
    );
    connectors['analytics'] = _is.EndpointConnector(
      name: 'analytics',
      endpoint: endpoints['analytics']!,
      methodConnectors: {
        'getSummary': _is.MethodConnector(
          name: 'getSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['analytics'] as _i9r94lmh.AnalyticsEndpoint)
                  .getSummary(session),
        ),
      },
    );
    connectors['challenge'] = _is.EndpointConnector(
      name: 'challenge',
      endpoint: endpoints['challenge']!,
      methodConnectors: {
        'listCategories': _is.MethodConnector(
          name: 'listCategories',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .listCategories(session),
        ),
        'listChallenges': _is.MethodConnector(
          name: 'listChallenges',
          params: {
            'categoryId': _is.ParameterDescription(
              name: 'categoryId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'difficulty': _is.ParameterDescription(
              name: 'difficulty',
              type: _is.getType<_i1lvijaf.ChallengeDifficulty?>(),
              nullable: true,
            ),
            'frequency': _is.ParameterDescription(
              name: 'frequency',
              type: _is.getType<_ityd4xnt.ChallengeFrequency?>(),
              nullable: true,
            ),
            'minXp': _is.ParameterDescription(
              name: 'minXp',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'maxXp': _is.ParameterDescription(
              name: 'maxXp',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .listChallenges(
                    session,
                    categoryId: params['categoryId'],
                    difficulty: params['difficulty'],
                    frequency: params['frequency'],
                    minXp: params['minXp'],
                    maxXp: params['maxXp'],
                    search: params['search'],
                    statusFilter: params['statusFilter'],
                  ),
        ),
        'getChallenge': _is.MethodConnector(
          name: 'getChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .getChallenge(
                    session,
                    params['challengeId'],
                  ),
        ),
        'myRegisteredChallengeIds': _is.MethodConnector(
          name: 'myRegisteredChallengeIds',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .myRegisteredChallengeIds(session),
        ),
        'registerForChallenge': _is.MethodConnector(
          name: 'registerForChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .registerForChallenge(
                    session,
                    params['challengeId'],
                  ),
        ),
        'unregisterFromChallenge': _is.MethodConnector(
          name: 'unregisterFromChallenge',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ikqufiu3.ChallengeEndpoint)
                  .unregisterFromChallenge(
                    session,
                    params['challengeId'],
                  ),
        ),
      },
    );
    connectors['gamification'] = _is.EndpointConnector(
      name: 'gamification',
      endpoint: endpoints['gamification']!,
      methodConnectors: {
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .getDashboard(session),
        ),
        'getLeaderboard': _is.MethodConnector(
          name: 'getLeaderboard',
          params: {
            'scope': _is.ParameterDescription(
              name: 'scope',
              type: _is.getType<_i8qyavsh.LeaderboardScope>(),
              nullable: false,
            ),
            'period': _is.ParameterDescription(
              name: 'period',
              type: _is.getType<_ifbhmxlx.LeaderboardPeriod>(),
              nullable: false,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .getLeaderboard(
                        session,
                        scope: params['scope'],
                        period: params['period'],
                        search: params['search'],
                        limit: params['limit'],
                      ),
        ),
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'userProfileId': _is.ParameterDescription(
              name: 'userProfileId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .getProfile(
                        session,
                        userProfileId: params['userProfileId'],
                      ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'community': _is.ParameterDescription(
              name: 'community',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'publicAchievementsOptIn': _is.ParameterDescription(
              name: 'publicAchievementsOptIn',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'publicProfileOptIn': _is.ParameterDescription(
              name: 'publicProfileOptIn',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .updateProfile(
                        session,
                        displayName: params['displayName'],
                        bio: params['bio'],
                        college: params['college'],
                        community: params['community'],
                        publicAchievementsOptIn:
                            params['publicAchievementsOptIn'],
                        publicProfileOptIn: params['publicProfileOptIn'],
                      ),
        ),
        'addFriendByUsername': _is.MethodConnector(
          name: 'addFriendByUsername',
          params: {
            'username': _is.ParameterDescription(
              name: 'username',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .addFriendByUsername(
                        session,
                        params['username'],
                      ),
        ),
        'createAvatarUpload': _is.MethodConnector(
          name: 'createAvatarUpload',
          params: {
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .createAvatarUpload(
                        session,
                        fileName: params['fileName'],
                        contentType: params['contentType'],
                      ),
        ),
        'setAvatar': _is.MethodConnector(
          name: 'setAvatar',
          params: {
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .setAvatar(
                        session,
                        storagePath: params['storagePath'],
                      ),
        ),
        'removeAvatar': _is.MethodConnector(
          name: 'removeAvatar',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                      .removeAvatar(session),
        ),
        'leaderboardUpdates': _is.MethodStreamConnector(
          name: 'leaderboardUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['gamification'] as _ihtekao7.GamificationEndpoint)
                  .leaderboardUpdates(session),
        ),
      },
    );
    connectors['gqAuth'] = _is.EndpointConnector(
      name: 'gqAuth',
      endpoint: endpoints['gqAuth']!,
      methodConnectors: {
        'isGmailConfigured': _is.MethodConnector(
          name: 'isGmailConfigured',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .isGmailConfigured(session),
        ),
        'sendRegistrationCode': _is.MethodConnector(
          name: 'sendRegistrationCode',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .sendRegistrationCode(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'completeRegistration': _is.MethodConnector(
          name: 'completeRegistration',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'community': _is.ParameterDescription(
              name: 'community',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .completeRegistration(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    password: params['password'],
                    verificationCode: params['verificationCode'],
                    college: params['college'],
                    community: params['community'],
                  ),
        ),
        'sendLoginCode': _is.MethodConnector(
          name: 'sendLoginCode',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .sendLoginCode(
                    session,
                    email: params['email'],
                  ),
        ),
        'loginWithCode': _is.MethodConnector(
          name: 'loginWithCode',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .loginWithCode(
                    session,
                    email: params['email'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'sendPasswordResetCode': _is.MethodConnector(
          name: 'sendPasswordResetCode',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .sendPasswordResetCode(
                    session,
                    email: params['email'],
                  ),
        ),
        'completePasswordReset': _is.MethodConnector(
          name: 'completePasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint)
                  .completePasswordReset(
                    session,
                    email: params['email'],
                    verificationCode: params['verificationCode'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'college': _is.ParameterDescription(
              name: 'college',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'community': _is.ParameterDescription(
              name: 'community',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint).register(
                    session,
                    fullName: params['fullName'],
                    email: params['email'],
                    password: params['password'],
                    college: params['college'],
                    community: params['community'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['gqAuth'] as _i9g5p3oz.GqAuthEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
      },
    );
    connectors['publicShowcase'] = _is.EndpointConnector(
      name: 'publicShowcase',
      endpoint: endpoints['publicShowcase']!,
      methodConnectors: {
        'getApprovedAchievements': _is.MethodConnector(
          name: 'getApprovedAchievements',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicShowcase']
                          as _ivs2xiaa.PublicShowcaseEndpoint)
                      .getApprovedAchievements(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getPublicLeaderboardPreview': _is.MethodConnector(
          name: 'getPublicLeaderboardPreview',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicShowcase']
                          as _ivs2xiaa.PublicShowcaseEndpoint)
                      .getPublicLeaderboardPreview(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'getPublicStats': _is.MethodConnector(
          name: 'getPublicStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicShowcase']
                          as _ivs2xiaa.PublicShowcaseEndpoint)
                      .getPublicStats(session),
        ),
        'getAvatarDataUri': _is.MethodConnector(
          name: 'getAvatarDataUri',
          params: {
            'avatarUrl': _is.ParameterDescription(
              name: 'avatarUrl',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['publicShowcase']
                          as _ivs2xiaa.PublicShowcaseEndpoint)
                      .getAvatarDataUri(
                        session,
                        params['avatarUrl'],
                      ),
        ),
      },
    );
    connectors['submission'] = _is.EndpointConnector(
      name: 'submission',
      endpoint: endpoints['submission']!,
      methodConnectors: {
        'createEvidenceUpload': _is.MethodConnector(
          name: 'createEvidenceUpload',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentType': _is.ParameterDescription(
              name: 'contentType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['submission'] as _in071mnb.SubmissionEndpoint)
                      .createEvidenceUpload(
                        session,
                        challengeId: params['challengeId'],
                        fileName: params['fileName'],
                        contentType: params['contentType'],
                      ),
        ),
        'submitEvidence': _is.MethodConnector(
          name: 'submitEvidence',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'locationLabel': _is.ParameterDescription(
              name: 'locationLabel',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'isPublicConsent': _is.ParameterDescription(
              name: 'isPublicConsent',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['submission'] as _in071mnb.SubmissionEndpoint)
                      .submitEvidence(
                        session,
                        challengeId: params['challengeId'],
                        storagePath: params['storagePath'],
                        description: params['description'],
                        locationLabel: params['locationLabel'],
                        isPublicConsent: params['isPublicConsent'],
                      ),
        ),
        'mySubmissions': _is.MethodConnector(
          name: 'mySubmissions',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['submission'] as _in071mnb.SubmissionEndpoint)
                      .mySubmissions(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'getEvidenceDataUri': _is.MethodConnector(
          name: 'getEvidenceDataUri',
          params: {
            'submissionId': _is.ParameterDescription(
              name: 'submissionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['submission'] as _in071mnb.SubmissionEndpoint)
                      .getEvidenceDataUri(
                        session,
                        params['submissionId'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
