BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "admin_review" (
    "id" bigserial PRIMARY KEY,
    "adminAuthUserId" uuid NOT NULL,
    "adminDisplayName" text NOT NULL,
    "actionType" text NOT NULL,
    "targetType" text NOT NULL,
    "targetId" text NOT NULL,
    "reason" text NOT NULL,
    "previousValue" text,
    "newValue" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "admin_review_created_at_idx" ON "admin_review" USING btree ("createdAt");
CREATE INDEX "admin_review_target_idx" ON "admin_review" USING btree ("targetType", "targetId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ai_verification_result" (
    "id" bigserial PRIMARY KEY,
    "submissionId" bigint NOT NULL,
    "sha256Hash" text NOT NULL,
    "perceptualHash" text NOT NULL,
    "exactDuplicateFound" boolean NOT NULL DEFAULT false,
    "similarImageFound" boolean NOT NULL DEFAULT false,
    "similarSubmissionId" bigint,
    "similarityScore" double precision NOT NULL DEFAULT 0.0,
    "activityRelevanceScore" double precision NOT NULL DEFAULT 0.0,
    "matchedLabels" text NOT NULL,
    "decision" text NOT NULL,
    "reason" text NOT NULL,
    "modelVersion" text NOT NULL,
    "analyzedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ai_verification_submission_unique_idx" ON "ai_verification_result" USING btree ("submissionId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "badge" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "iconName" text NOT NULL,
    "colorHex" text NOT NULL,
    "milestoneType" text NOT NULL,
    "threshold" bigint NOT NULL,
    "xpBonus" bigint NOT NULL DEFAULT 0,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "badge__code__unique_idx" ON "badge" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "challenge" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "title" text NOT NULL,
    "categoryId" bigint NOT NULL,
    "categoryName" text NOT NULL,
    "description" text NOT NULL,
    "instructions" text NOT NULL,
    "objective" text NOT NULL,
    "difficulty" text NOT NULL,
    "xpReward" bigint NOT NULL,
    "estimatedMinutes" bigint NOT NULL,
    "requiredEvidence" text NOT NULL,
    "guidelines" text NOT NULL,
    "frequency" text NOT NULL DEFAULT 'standard'::text,
    "sampleImageUrl" text,
    "verificationKeywords" text NOT NULL,
    "isActive" boolean NOT NULL DEFAULT true,
    "isFeatured" boolean NOT NULL DEFAULT false,
    "completionCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "challenge__slug__unique_idx" ON "challenge" USING btree ("slug");
CREATE INDEX "challenge_category_idx" ON "challenge" USING btree ("categoryId");
CREATE INDEX "challenge_difficulty_idx" ON "challenge" USING btree ("difficulty");
CREATE INDEX "challenge_active_idx" ON "challenge" USING btree ("isActive");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "challenge_category" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "description" text NOT NULL,
    "iconName" text NOT NULL,
    "colorHex" text NOT NULL,
    "sortOrder" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE UNIQUE INDEX "challenge_category__slug__unique_idx" ON "challenge_category" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "friendship" (
    "id" bigserial PRIMARY KEY,
    "requesterProfileId" bigint NOT NULL,
    "addresseeProfileId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'accepted'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "friendship_unique_pair_idx" ON "friendship" USING btree ("requesterProfileId", "addresseeProfileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "image_fingerprint" (
    "id" bigserial PRIMARY KEY,
    "submissionId" bigint NOT NULL,
    "authUserId" uuid NOT NULL,
    "challengeId" bigint NOT NULL,
    "sha256Hash" text NOT NULL,
    "perceptualHash" text NOT NULL,
    "colorHistogram" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "image_fingerprint_submission_unique_idx" ON "image_fingerprint" USING btree ("submissionId");
CREATE INDEX "image_fingerprint_sha256_idx" ON "image_fingerprint" USING btree ("sha256Hash");
CREATE INDEX "image_fingerprint_phash_idx" ON "image_fingerprint" USING btree ("perceptualHash");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "leaderboard_entry" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "period" text NOT NULL,
    "periodKey" text NOT NULL,
    "xp" bigint NOT NULL DEFAULT 0,
    "completedCount" bigint NOT NULL DEFAULT 0,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "leaderboard_entry_unique_idx" ON "leaderboard_entry" USING btree ("userProfileId", "period", "periodKey");
CREATE INDEX "leaderboard_entry_rank_idx" ON "leaderboard_entry" USING btree ("period", "periodKey", "xp");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "submission" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "userProfileId" bigint NOT NULL,
    "challengeId" bigint NOT NULL,
    "imageStoragePath" text NOT NULL,
    "imageUrl" text,
    "description" text,
    "locationLabel" text,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "xpAwarded" bigint NOT NULL DEFAULT 0,
    "rewardedAt" timestamp without time zone,
    "isPublicConsent" boolean NOT NULL DEFAULT false,
    "aiConfidence" double precision,
    "aiReason" text,
    "isFlaggedDuplicate" boolean NOT NULL DEFAULT false,
    "isFlaggedSimilar" boolean NOT NULL DEFAULT false,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reviewedAt" timestamp without time zone,
    "reviewerNote" text
);

-- Indexes
CREATE INDEX "submission_auth_user_idx" ON "submission" USING btree ("authUserId");
CREATE INDEX "submission_challenge_idx" ON "submission" USING btree ("challengeId");
CREATE INDEX "submission_status_idx" ON "submission" USING btree ("status");
CREATE INDEX "submission_submitted_at_idx" ON "submission" USING btree ("submittedAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_badge" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "userProfileId" bigint NOT NULL,
    "badgeId" bigint NOT NULL,
    "earnedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_badge_unique_idx" ON "user_badge" USING btree ("userProfileId", "badgeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "displayName" text NOT NULL,
    "username" text NOT NULL,
    "bio" text,
    "college" text,
    "community" text,
    "avatarUrl" text,
    "totalXp" bigint NOT NULL DEFAULT 0,
    "level" bigint NOT NULL DEFAULT 1,
    "completedCount" bigint NOT NULL DEFAULT 0,
    "currentStreak" bigint NOT NULL DEFAULT 0,
    "longestStreak" bigint NOT NULL DEFAULT 0,
    "lastActivityDate" timestamp without time zone,
    "isAdmin" boolean NOT NULL DEFAULT false,
    "isSuspended" boolean NOT NULL DEFAULT false,
    "publicAchievementsOptIn" boolean NOT NULL DEFAULT true,
    "publicProfileOptIn" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile__username__unique_idx" ON "user_profile" USING btree ("username");
CREATE UNIQUE INDEX "user_profile_auth_user_unique_idx" ON "user_profile" USING btree ("authUserId");
CREATE INDEX "user_profile_total_xp_idx" ON "user_profile" USING btree ("totalXp");
CREATE INDEX "user_profile_college_idx" ON "user_profile" USING btree ("college");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_streak" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "currentStreak" bigint NOT NULL DEFAULT 0,
    "longestStreak" bigint NOT NULL DEFAULT 0,
    "lastQualifiedDate" timestamp without time zone,
    "streakFreezeCount" bigint NOT NULL DEFAULT 0,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_streak_profile_unique_idx" ON "user_streak" USING btree ("userProfileId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "xp_transaction" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "userProfileId" bigint NOT NULL,
    "submissionId" bigint,
    "amount" bigint NOT NULL,
    "reason" text NOT NULL,
    "transactionKey" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "xp_transaction__transactionKey__unique_idx" ON "xp_transaction" USING btree ("transactionKey");
CREATE INDEX "xp_tx_auth_user_idx" ON "xp_transaction" USING btree ("authUserId");
CREATE UNIQUE INDEX "xp_tx_submission_unique_idx" ON "xp_transaction" USING btree ("submissionId") NULLS DISTINCT;
CREATE INDEX "xp_tx_created_at_idx" ON "xp_transaction" USING btree ("createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ai_verification_result"
    ADD CONSTRAINT "ai_verification_result_fk_0"
    FOREIGN KEY("submissionId")
    REFERENCES "submission"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "challenge"
    ADD CONSTRAINT "challenge_fk_0"
    FOREIGN KEY("categoryId")
    REFERENCES "challenge_category"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "friendship"
    ADD CONSTRAINT "friendship_fk_0"
    FOREIGN KEY("requesterProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "friendship"
    ADD CONSTRAINT "friendship_fk_1"
    FOREIGN KEY("addresseeProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "image_fingerprint"
    ADD CONSTRAINT "image_fingerprint_fk_0"
    FOREIGN KEY("submissionId")
    REFERENCES "submission"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "leaderboard_entry"
    ADD CONSTRAINT "leaderboard_entry_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "submission"
    ADD CONSTRAINT "submission_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "submission"
    ADD CONSTRAINT "submission_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "challenge"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_badge"
    ADD CONSTRAINT "user_badge_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "user_badge"
    ADD CONSTRAINT "user_badge_fk_1"
    FOREIGN KEY("badgeId")
    REFERENCES "badge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_profile"
    ADD CONSTRAINT "user_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_streak"
    ADD CONSTRAINT "user_streak_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "xp_transaction"
    ADD CONSTRAINT "xp_transaction_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yugmora1
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yugmora1', '20261219121509978-greenquest-init', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219121509978-greenquest-init', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
