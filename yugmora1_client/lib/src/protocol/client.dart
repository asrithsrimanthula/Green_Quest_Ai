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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora1_client/src/protocol/greenquest/models/admin_overview_dto.dart'
    as _ikq53ne3;
import 'package:yugmora1_client/src/protocol/greenquest/models/analytics_summary_dto.dart'
    as _imok1uyr;
import 'package:yugmora1_client/src/protocol/greenquest/models/badge.dart'
    as _iq1z5v1i;
import 'package:yugmora1_client/src/protocol/greenquest/models/challenge.dart'
    as _ixumzoxk;
import 'package:yugmora1_client/src/protocol/greenquest/models/challenge_category.dart'
    as _irdkpdhr;
import 'package:yugmora1_client/src/protocol/greenquest/models/challenge_difficulty.dart'
    as _iqmf83ey;
import 'package:yugmora1_client/src/protocol/greenquest/models/challenge_frequency.dart'
    as _iqema3pw;
import 'package:yugmora1_client/src/protocol/greenquest/models/challenge_with_status_dto.dart'
    as _imr1v1i2;
import 'package:yugmora1_client/src/protocol/greenquest/models/dashboard_summary_dto.dart'
    as _iqaozr1k;
import 'package:yugmora1_client/src/protocol/greenquest/models/leaderboard_period.dart'
    as _iakjtw4q;
import 'package:yugmora1_client/src/protocol/greenquest/models/leaderboard_row_dto.dart'
    as _iz192mwa;
import 'package:yugmora1_client/src/protocol/greenquest/models/leaderboard_scope.dart'
    as _ifs9uinx;
import 'package:yugmora1_client/src/protocol/greenquest/models/profile_overview_dto.dart'
    as _itfgs11n;
import 'package:yugmora1_client/src/protocol/greenquest/models/public_achievement_dto.dart'
    as _ier4hx0o;
import 'package:yugmora1_client/src/protocol/greenquest/models/submission_detail_dto.dart'
    as _ipgazrt1;
import 'package:yugmora1_client/src/protocol/greenquest/models/submission_result_dto.dart'
    as _i7l9dsbi;
import 'package:yugmora1_client/src/protocol/greenquest/models/submission_status.dart'
    as _i7f00gd3;
import 'package:yugmora1_client/src/protocol/greenquest/models/time_series_point_dto.dart'
    as _i42pn325;
import 'package:yugmora1_client/src/protocol/greenquest/models/upload_init_dto.dart'
    as _ipe68vkr;
import 'package:yugmora1_client/src/protocol/greenquest/models/user_profile.dart'
    as _if0v09xp;
import 'package:yugmora1_client/src/protocol/greetings/greeting.dart'
    as _i2m1t11i;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Secure administrator endpoints. Every action verifies `profile.isAdmin`
/// on the server and records an immutable [AdminReview] audit trail entry.
/// {@category Endpoint}
class EndpointAdmin extends _isc.EndpointRef {
  EndpointAdmin(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  _ida.Future<_ikq53ne3.AdminOverviewDto> getOverview() =>
      caller.callServerEndpoint<_ikq53ne3.AdminOverviewDto>(
        'admin',
        'getOverview',
        {},
      );

  _ida.Future<List<_ipgazrt1.SubmissionDetailDto>> listSubmissions({
    _i7f00gd3.SubmissionStatus? statusFilter,
    required bool flaggedOnly,
    required int limit,
  }) => caller.callServerEndpoint<List<_ipgazrt1.SubmissionDetailDto>>(
    'admin',
    'listSubmissions',
    {
      'statusFilter': statusFilter,
      'flaggedOnly': flaggedOnly,
      'limit': limit,
    },
  );

  _ida.Future<_i7l9dsbi.SubmissionResultDto> reviewSubmission({
    required int submissionId,
    required bool approve,
    required String reason,
  }) => caller.callServerEndpoint<_i7l9dsbi.SubmissionResultDto>(
    'admin',
    'reviewSubmission',
    {
      'submissionId': submissionId,
      'approve': approve,
      'reason': reason,
    },
  );

  _ida.Future<List<_if0v09xp.UserProfile>> listUsers({
    String? search,
    required int limit,
  }) => caller.callServerEndpoint<List<_if0v09xp.UserProfile>>(
    'admin',
    'listUsers',
    {
      'search': search,
      'limit': limit,
    },
  );

  _ida.Future<_if0v09xp.UserProfile> setUserAdmin({
    required int userProfileId,
    required bool isAdmin,
    required String reason,
  }) => caller.callServerEndpoint<_if0v09xp.UserProfile>(
    'admin',
    'setUserAdmin',
    {
      'userProfileId': userProfileId,
      'isAdmin': isAdmin,
      'reason': reason,
    },
  );

  _ida.Future<_if0v09xp.UserProfile> setUserSuspended({
    required int userProfileId,
    required bool isSuspended,
    required String reason,
  }) => caller.callServerEndpoint<_if0v09xp.UserProfile>(
    'admin',
    'setUserSuspended',
    {
      'userProfileId': userProfileId,
      'isSuspended': isSuspended,
      'reason': reason,
    },
  );

  _ida.Future<_ixumzoxk.Challenge> saveChallenge({
    int? challengeId,
    required String title,
    required int categoryId,
    required String description,
    required String instructions,
    required String objective,
    required _iqmf83ey.ChallengeDifficulty difficulty,
    required int xpReward,
    required int estimatedMinutes,
    required String requiredEvidence,
    required String guidelines,
    required String verificationKeywords,
    required _iqema3pw.ChallengeFrequency frequency,
    required bool isFeatured,
    required bool isActive,
  }) => caller.callServerEndpoint<_ixumzoxk.Challenge>(
    'admin',
    'saveChallenge',
    {
      'challengeId': challengeId,
      'title': title,
      'categoryId': categoryId,
      'description': description,
      'instructions': instructions,
      'objective': objective,
      'difficulty': difficulty,
      'xpReward': xpReward,
      'estimatedMinutes': estimatedMinutes,
      'requiredEvidence': requiredEvidence,
      'guidelines': guidelines,
      'verificationKeywords': verificationKeywords,
      'frequency': frequency,
      'isFeatured': isFeatured,
      'isActive': isActive,
    },
  );

  _ida.Future<bool> deleteChallenge({
    required int challengeId,
    required String reason,
  }) => caller.callServerEndpoint<bool>(
    'admin',
    'deleteChallenge',
    {
      'challengeId': challengeId,
      'reason': reason,
    },
  );

  _ida.Future<List<_iq1z5v1i.Badge>> listBadges() =>
      caller.callServerEndpoint<List<_iq1z5v1i.Badge>>(
        'admin',
        'listBadges',
        {},
      );

  _ida.Future<_iq1z5v1i.Badge> createBadge({
    required String code,
    required String title,
    required String description,
    required String iconName,
    required String colorHex,
    required String milestoneType,
    required int threshold,
    required int xpBonus,
  }) => caller.callServerEndpoint<_iq1z5v1i.Badge>(
    'admin',
    'createBadge',
    {
      'code': code,
      'title': title,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'milestoneType': milestoneType,
      'threshold': threshold,
      'xpBonus': xpBonus,
    },
  );
}

/// Public/authenticated analytics endpoint reporting strictly verified metrics.
/// Never auto-converts XP into speculative kg of waste, carbon saved, or trees.
/// {@category Endpoint}
class EndpointAnalytics extends _isc.EndpointRef {
  EndpointAnalytics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'analytics';

  _ida.Future<_imok1uyr.AnalyticsSummaryDto> getSummary() =>
      caller.callServerEndpoint<_imok1uyr.AnalyticsSummaryDto>(
        'analytics',
        'getSummary',
        {},
      );
}

/// Public and authenticated challenge exploration endpoint.
/// {@category Endpoint}
class EndpointChallenge extends _isc.EndpointRef {
  EndpointChallenge(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'challenge';

  /// Returns all environmental challenge categories ordered for display.
  _ida.Future<List<_irdkpdhr.ChallengeCategory>> listCategories() =>
      caller.callServerEndpoint<List<_irdkpdhr.ChallengeCategory>>(
        'challenge',
        'listCategories',
        {},
      );

  /// Lists active environmental challenges with filters and optional user status.
  _ida.Future<List<_imr1v1i2.ChallengeWithStatusDto>> listChallenges({
    int? categoryId,
    _iqmf83ey.ChallengeDifficulty? difficulty,
    _iqema3pw.ChallengeFrequency? frequency,
    int? minXp,
    int? maxXp,
    String? search,
    String? statusFilter,
  }) => caller.callServerEndpoint<List<_imr1v1i2.ChallengeWithStatusDto>>(
    'challenge',
    'listChallenges',
    {
      'categoryId': categoryId,
      'difficulty': difficulty,
      'frequency': frequency,
      'minXp': minXp,
      'maxXp': maxXp,
      'search': search,
      'statusFilter': statusFilter,
    },
  );

  /// Fetches full details for a single challenge.
  _ida.Future<_imr1v1i2.ChallengeWithStatusDto> getChallenge(int challengeId) =>
      caller.callServerEndpoint<_imr1v1i2.ChallengeWithStatusDto>(
        'challenge',
        'getChallenge',
        {'challengeId': challengeId},
      );

  /// Returns challenge IDs the signed-in user has applied/registered for.
  _ida.Future<List<int>> myRegisteredChallengeIds() =>
      caller.callServerEndpoint<List<int>>(
        'challenge',
        'myRegisteredChallengeIds',
        {},
      );

  /// Applies/registers the signed-in user for an active challenge.
  _ida.Future<bool> registerForChallenge(int challengeId) =>
      caller.callServerEndpoint<bool>(
        'challenge',
        'registerForChallenge',
        {'challengeId': challengeId},
      );

  /// Withdraws registration if no evidence has been submitted yet.
  _ida.Future<bool> unregisterFromChallenge(int challengeId) =>
      caller.callServerEndpoint<bool>(
        'challenge',
        'unregisterFromChallenge',
        {'challengeId': challengeId},
      );
}

/// Dashboard, XP/badges, leaderboard, real-time updates, profile & friends.
/// {@category Endpoint}
class EndpointGamification extends _isc.EndpointRef {
  EndpointGamification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'gamification';

  /// Returns personalized dashboard summary for the authenticated user.
  _ida.Future<_iqaozr1k.DashboardSummaryDto> getDashboard() =>
      caller.callServerEndpoint<_iqaozr1k.DashboardSummaryDto>(
        'gamification',
        'getDashboard',
        {},
      );

  /// Queries Global, College, or Friends leaderboard across Weekly, Monthly, or All-Time.
  _ida.Future<List<_iz192mwa.LeaderboardRowDto>> getLeaderboard({
    required _ifs9uinx.LeaderboardScope scope,
    required _iakjtw4q.LeaderboardPeriod period,
    String? search,
    required int limit,
  }) => caller.callServerEndpoint<List<_iz192mwa.LeaderboardRowDto>>(
    'gamification',
    'getLeaderboard',
    {
      'scope': scope,
      'period': period,
      'search': search,
      'limit': limit,
    },
  );

  /// Real-time Serverpod stream emitting refresh signals whenever rankings change.
  _ida.Stream<_i42pn325.TimeSeriesPointDto> leaderboardUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i42pn325.TimeSeriesPointDto>,
        _i42pn325.TimeSeriesPointDto
      >(
        'gamification',
        'leaderboardUpdates',
        {},
        {},
      );

  /// Returns full profile, badges, approved gallery, and XP history.
  _ida.Future<_itfgs11n.ProfileOverviewDto> getProfile({int? userProfileId}) =>
      caller.callServerEndpoint<_itfgs11n.ProfileOverviewDto>(
        'gamification',
        'getProfile',
        {'userProfileId': userProfileId},
      );

  /// Updates permitted profile fields and privacy settings.
  _ida.Future<_if0v09xp.UserProfile> updateProfile({
    required String displayName,
    String? bio,
    String? college,
    String? community,
    required bool publicAchievementsOptIn,
    required bool publicProfileOptIn,
  }) => caller.callServerEndpoint<_if0v09xp.UserProfile>(
    'gamification',
    'updateProfile',
    {
      'displayName': displayName,
      'bio': bio,
      'college': college,
      'community': community,
      'publicAchievementsOptIn': publicAchievementsOptIn,
      'publicProfileOptIn': publicProfileOptIn,
    },
  );

  /// Adds another user by username to the caller's friends leaderboard.
  _ida.Future<bool> addFriendByUsername(String username) =>
      caller.callServerEndpoint<bool>(
        'gamification',
        'addFriendByUsername',
        {'username': username},
      );

  /// Issues a user-scoped upload description for a profile picture (DP).
  _ida.Future<_ipe68vkr.UploadInitDto> createAvatarUpload({
    required String fileName,
    required String contentType,
  }) => caller.callServerEndpoint<_ipe68vkr.UploadInitDto>(
    'gamification',
    'createAvatarUpload',
    {
      'fileName': fileName,
      'contentType': contentType,
    },
  );

  /// Finalizes an uploaded profile picture (DP) and updates `avatarUrl`.
  _ida.Future<_if0v09xp.UserProfile> setAvatar({
    required String storagePath,
  }) => caller.callServerEndpoint<_if0v09xp.UserProfile>(
    'gamification',
    'setAvatar',
    {'storagePath': storagePath},
  );

  /// Removes the caller's profile picture (DP) and restores initials.
  _ida.Future<_if0v09xp.UserProfile> removeAvatar() =>
      caller.callServerEndpoint<_if0v09xp.UserProfile>(
        'gamification',
        'removeAvatar',
        {},
      );
}

/// Direct account registration & password sign-in backed by Serverpod's
/// built-in `AuthUsers`, `EmailIdp` password hashing, and JWT `TokenManager`.
///
/// Allows users to create their own account immediately in local development
/// without requiring an external Gmail/SMTP server, while staying 100%
/// compatible with Serverpod's native auth sessions and email OTP flows.
/// {@category Endpoint}
class EndpointGqAuth extends _isc.EndpointRef {
  EndpointGqAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'gqAuth';

  _ida.Future<bool> isGmailConfigured() => caller.callServerEndpoint<bool>(
    'gqAuth',
    'isGmailConfigured',
    {},
  );

  _ida.Future<Map<String, bool>> sendRegistrationCode({
    required String fullName,
    required String email,
    required String password,
  }) => caller.callServerEndpoint<Map<String, bool>>(
    'gqAuth',
    'sendRegistrationCode',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
    },
  );

  _ida.Future<_iacc.AuthSuccess> completeRegistration({
    required String fullName,
    required String email,
    required String password,
    required String verificationCode,
    String? college,
    String? community,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'gqAuth',
    'completeRegistration',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
      'verificationCode': verificationCode,
      'college': college,
      'community': community,
    },
  );

  _ida.Future<Map<String, bool>> sendLoginCode({
    required String email,
  }) => caller.callServerEndpoint<Map<String, bool>>(
    'gqAuth',
    'sendLoginCode',
    {'email': email},
  );

  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String email,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'gqAuth',
    'loginWithCode',
    {
      'email': email,
      'verificationCode': verificationCode,
    },
  );

  _ida.Future<Map<String, bool>> sendPasswordResetCode({
    required String email,
  }) => caller.callServerEndpoint<Map<String, bool>>(
    'gqAuth',
    'sendPasswordResetCode',
    {'email': email},
  );

  _ida.Future<_iacc.AuthSuccess> completePasswordReset({
    required String email,
    required String verificationCode,
    required String newPassword,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'gqAuth',
    'completePasswordReset',
    {
      'email': email,
      'verificationCode': verificationCode,
      'newPassword': newPassword,
    },
  );

  /// Registers a new user account, hashes the password with PBKDF2-HMAC-SHA256,
  /// `EmailIdp` pepper/hasher, creates the GreenQuest profile & streak, and
  /// returns a real Serverpod JWT [AuthSuccess] session.
  _ida.Future<_iacc.AuthSuccess> register({
    required String fullName,
    required String email,
    required String password,
    String? college,
    String? community,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'gqAuth',
    'register',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
      'college': college,
      'community': community,
    },
  );

  /// Authenticates an existing user using Serverpod's secure `EmailIdp.login`
  /// and returns a real Serverpod JWT [AuthSuccess] session.
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'gqAuth',
    'login',
    {
      'email': email,
      'password': password,
    },
  );
}

/// Public, unauthenticated endpoints powering the GreenQuest AI landing page.
/// Never exposes private user emails, exact coordinates, or unconsented photos.
/// {@category Endpoint}
class EndpointPublicShowcase extends _isc.EndpointRef {
  EndpointPublicShowcase(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'publicShowcase';

  /// Returns recent approved & publicly consented achievements.
  /// When no real approved achievements exist yet, returns clearly labelled
  /// sample challenge examples (`isSampleExample: true`).
  _ida.Future<List<_ier4hx0o.PublicAchievementDto>> getApprovedAchievements({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ier4hx0o.PublicAchievementDto>>(
    'publicShowcase',
    'getApprovedAchievements',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns a compact public leaderboard preview (only opted-in profiles).
  _ida.Future<List<_iz192mwa.LeaderboardRowDto>> getPublicLeaderboardPreview({
    required int limit,
  }) => caller.callServerEndpoint<List<_iz192mwa.LeaderboardRowDto>>(
    'publicShowcase',
    'getPublicLeaderboardPreview',
    {'limit': limit},
  );

  /// Returns a base64 data URI for a profile picture (DP) if accessible.
  _ida.Future<String?> getAvatarDataUri(String avatarUrl) =>
      caller.callServerEndpoint<String?>(
        'publicShowcase',
        'getAvatarDataUri',
        {'avatarUrl': avatarUrl},
      );

  /// Returns honest high-level platform stats for the landing page hero/about.
  _ida.Future<Map<String, int>> getPublicStats() =>
      caller.callServerEndpoint<Map<String, int>>(
        'publicShowcase',
        'getPublicStats',
        {},
      );
}

/// Handles authenticated evidence uploads, AI verification, and submission history.
/// {@category Endpoint}
class EndpointSubmission extends _isc.EndpointRef {
  EndpointSubmission(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'submission';

  /// Issues a server-scoped Serverpod Cloud Storage upload description.
  _ida.Future<_ipe68vkr.UploadInitDto> createEvidenceUpload({
    required int challengeId,
    required String fileName,
    required String contentType,
  }) => caller.callServerEndpoint<_ipe68vkr.UploadInitDto>(
    'submission',
    'createEvidenceUpload',
    {
      'challengeId': challengeId,
      'fileName': fileName,
      'contentType': contentType,
    },
  );

  /// Finalizes an uploaded photo, runs AI verification & duplicate detection,
  /// stores metadata & fingerprints, and rewards XP atomically when approved.
  _ida.Future<_i7l9dsbi.SubmissionResultDto> submitEvidence({
    required int challengeId,
    required String storagePath,
    String? description,
    String? locationLabel,
    required bool isPublicConsent,
  }) => caller.callServerEndpoint<_i7l9dsbi.SubmissionResultDto>(
    'submission',
    'submitEvidence',
    {
      'challengeId': challengeId,
      'storagePath': storagePath,
      'description': description,
      'locationLabel': locationLabel,
      'isPublicConsent': isPublicConsent,
    },
  );

  /// Returns the authenticated user's submission history with AI diagnostics.
  _ida.Future<List<_ipgazrt1.SubmissionDetailDto>> mySubmissions({
    required int limit,
  }) => caller.callServerEndpoint<List<_ipgazrt1.SubmissionDetailDto>>(
    'submission',
    'mySubmissions',
    {'limit': limit},
  );

  /// Securely returns a base64 data URI for a submission image belonging to the
  /// caller or an administrator (used for private evidence previews).
  _ida.Future<String> getEvidenceDataUri(int submissionId) =>
      caller.callServerEndpoint<String>(
        'submission',
        'getEvidenceDataUri',
        {'submissionId': submissionId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i2m1t11i.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i2m1t11i.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointAdmin admin = EndpointAdmin(this);

  late final EndpointAnalytics analytics = EndpointAnalytics(this);

  late final EndpointChallenge challenge = EndpointChallenge(this);

  late final EndpointGamification gamification = EndpointGamification(this);

  late final EndpointGqAuth gqAuth = EndpointGqAuth(this);

  late final EndpointPublicShowcase publicShowcase = EndpointPublicShowcase(
    this,
  );

  late final EndpointSubmission submission = EndpointSubmission(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'admin': admin,
    'analytics': analytics,
    'challenge': challenge,
    'gamification': gamification,
    'gqAuth': gqAuth,
    'publicShowcase': publicShowcase,
    'submission': submission,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
