//
//  TestRegistry.swift — 测试用例清单
//
//  新增用例后记得在这里登记一行,否则不会被执行。
//  (标准 XCTest 靠 ObjC runtime 自动发现;本机没有 XCTest,换成显式登记,
//   少一层运行时魔法,行为完全可预测。)
//

let allSuites: [TestSuite] = [

    ("TestSupportTests", [
        ("testAccuracyAssertionPassesWithinTolerance", { TestSupportTests().testAccuracyAssertionPassesWithinTolerance() }),
        ("testAccuracyAssertionFailsOutsideTolerance", { TestSupportTests().testAccuracyAssertionFailsOutsideTolerance() }),
        ("testAccuracyAssertionRejectsNaN", { TestSupportTests().testAccuracyAssertionRejectsNaN() }),
        ("testAccuracyAssertionHandlesInfinity", { TestSupportTests().testAccuracyAssertionHandlesInfinity() }),
        ("testNoThrowAssertionReportsAThrow", { TestSupportTests().testNoThrowAssertionReportsAThrow() }),
        ("testEveryTestMethodIsRegistered", { TestSupportTests().testEveryTestMethodIsRegistered() }),
    ]),

    ("TimeWindowTests", [
        ("testElapsedAndRemainingRatio", { TimeWindowTests().testElapsedAndRemainingRatio() }),
        ("testRatiosAreClampedOutsideTheWindow", { TimeWindowTests().testRatiosAreClampedOutsideTheWindow() }),
        ("testZeroDurationDoesNotDivideByZero", { TimeWindowTests().testZeroDurationDoesNotDivideByZero() }),
        ("testNearingResetStartsBelowTwentyPercentOfTimeLeft", { TimeWindowTests().testNearingResetStartsBelowTwentyPercentOfTimeLeft() }),
        ("testNearingResetScalesWithWindowLength", { TimeWindowTests().testNearingResetScalesWithWindowLength() }),
        ("testZeroDurationWindowIsNeverNearingReset", { TimeWindowTests().testZeroDurationWindowIsNeverNearingReset() }),
    ]),

    ("PaceTests", [
        ("testRealWorldWindowIsOnPace", { PaceTests().testRealWorldWindowIsOnPace() }),
        ("testOverPaceWhenQuotaDropsFasterThanTime", { PaceTests().testOverPaceWhenQuotaDropsFasterThanTime() }),
        ("testNoWindowMeansNoPaceVerdict", { PaceTests().testNoWindowMeansNoPaceVerdict() }),
        ("testUnlimitedGaugeHasNoPaceAndIsNeverCritical", { PaceTests().testUnlimitedGaugeHasNoPaceAndIsNeverCritical() }),
        ("testCriticalOutranksOverPace", { PaceTests().testCriticalOutranksOverPace() }),
        ("testRemainingAndUsedRatioAreClamped", { PaceTests().testRemainingAndUsedRatioAreClamped() }),
    ]),

    ("ResetScheduleTests", [
        ("testWindowUsesExactTimestampsWhenPresent", { ResetScheduleTests().testWindowUsesExactTimestampsWhenPresent() }),
        ("testWindowFallsBackToRemainingSeconds", { ResetScheduleTests().testWindowFallsBackToRemainingSeconds() }),
        ("testFallbackWindowStartIsStableAcrossRefreshes", { ResetScheduleTests().testFallbackWindowStartIsStableAcrossRefreshes() }),
        ("testWindowIsNilWhenNoTimingDataAtAll", { ResetScheduleTests().testWindowIsNilWhenNoTimingDataAtAll() }),
        ("testAnAbsurdWindowLengthIsNoWindowRatherThanACrash", { ResetScheduleTests().testAnAbsurdWindowLengthIsNoWindowRatherThanACrash() }),
        ("testTimestampsBeyondAnyRealDateAreNoWindow", { ResetScheduleTests().testTimestampsBeyondAnyRealDateAreNoWindow() }),
        ("testAnUnrealWindowReachesTheAlertKeyWithoutCrashing", { ResetScheduleTests().testAnUnrealWindowReachesTheAlertKeyWithoutCrashing() }),
        ("testWeeklyIntervalResolvesToPreviousMonday", { ResetScheduleTests().testWeeklyIntervalResolvesToPreviousMonday() }),
        ("testWeeklyIntervalIsNilWhenFieldsMissing", { ResetScheduleTests().testWeeklyIntervalIsNilWhenFieldsMissing() }),
        ("testDailyIntervalSpansLocalMidnightAndIsMarkedInferred", { ResetScheduleTests().testDailyIntervalSpansLocalMidnightAndIsMarkedInferred() }),
        ("testObservedDailyResetHourIsNotMarkedInferred", { ResetScheduleTests().testObservedDailyResetHourIsNotMarkedInferred() }),
        ("testNowExactlyOnBoundaryStartsNewWindow", { ResetScheduleTests().testNowExactlyOnBoundaryStartsNewWindow() }),
    ]),

    ("DailyResetLearnerTests", [
        ("testCounterDroppingSignalsAReset", { DailyResetLearnerTests().testCounterDroppingSignalsAReset() }),
        ("testRisingCounterIsNotAReset", { DailyResetLearnerTests().testRisingCounterIsNotAReset() }),
        ("testWideSamplingGapIsRejected", { DailyResetLearnerTests().testWideSamplingGapIsRejected() }),
        ("testResetAtNonMidnightHourIsLearned", { DailyResetLearnerTests().testResetAtNonMidnightHourIsLearned() }),
        ("testAResetOnTheHalfHourKeepsItsMinutes", { DailyResetLearnerTests().testAResetOnTheHalfHourKeepsItsMinutes() }),
        ("testASmallCorrectionIsNotAReset", { DailyResetLearnerTests().testASmallCorrectionIsNotAReset() }),
    ]),

    ("LearnedDailyResetTests", [
        ("testRecordOnlyAppliesInTheZoneItWasLearnedIn", { LearnedDailyResetTests().testRecordOnlyAppliesInTheZoneItWasLearnedIn() }),
        ("testFirstObservationIsAdopted", { LearnedDailyResetTests().testFirstObservationIsAdopted() }),
        ("testSameHourNeedsNoWrite", { LearnedDailyResetTests().testSameHourNeedsNoWrite() }),
        ("testContradictingObservationUpdatesTheRule", { LearnedDailyResetTests().testContradictingObservationUpdatesTheRule() }),
        ("testTimeZoneChangeDiscardsTheOldRule", { LearnedDailyResetTests().testTimeZoneChangeDiscardsTheOldRule() }),
        ("testUnknownRuleKeepsTheInferredMarker", { LearnedDailyResetTests().testUnknownRuleKeepsTheInferredMarker() }),
        ("testSameHourDifferentMinuteUpdatesTheRule", { LearnedDailyResetTests().testSameHourDifferentMinuteUpdatesTheRule() }),
    ]),

    ("AccountKeyScopeTests", [
        ("testStorageKeyIgnoresTheEndpoint", { AccountKeyScopeTests().testStorageKeyIgnoresTheEndpoint() }),
        ("testPreferenceKeyDistinguishesTheEndpoint", { AccountKeyScopeTests().testPreferenceKeyDistinguishesTheEndpoint() }),
        ("testPreferenceKeyDistinguishesTheAccount", { AccountKeyScopeTests().testPreferenceKeyDistinguishesTheAccount() }),
        ("testNeitherKeyLeaksRawCredentials", { AccountKeyScopeTests().testNeitherKeyLeaksRawCredentials() }),
        ("testSinglePartDeriveMatchesTheLegacyAccountKey", { AccountKeyScopeTests().testSinglePartDeriveMatchesTheLegacyAccountKey() }),
        ("testMultiPartDeriveHasNoConcatenationAmbiguity", { AccountKeyScopeTests().testMultiPartDeriveHasNoConcatenationAmbiguity() }),
    ]),

    ("RelayProviderTests", [
        ("testIdentityIsStableAndNotTheDisplayName", { RelayProviderTests().testIdentityIsStableAndNotTheDisplayName() }),
        ("testDetectsTheStatsPagePath", { RelayProviderTests().testDetectsTheStatsPagePath() }),
        ("testDetectIgnoresTheDomain", { RelayProviderTests().testDetectIgnoresTheDomain() }),
        ("testDetectRejectsNonSense", { RelayProviderTests().testDetectRejectsNonSense() }),
        ("testParsesSchemeHostAndApiId", { RelayProviderTests().testParsesSchemeHostAndApiId() }),
        ("testTheRelayConnectionCarriesNoSecret", { RelayProviderTests().testTheRelayConnectionCarriesNoSecret() }),
        ("testTheRelayDoesNotNeedTheResponseToKnowItsAccountID", { RelayProviderTests().testTheRelayDoesNotNeedTheResponseToKnowItsAccountID() }),
        ("testTheRelayNamesTheQuotaWhoseDailyResetMustBeLearned", { RelayProviderTests().testTheRelayNamesTheQuotaWhoseDailyResetMustBeLearned() }),
        ("testKeepsANonStandardPort", { RelayProviderTests().testKeepsANonStandardPort() }),
        ("testMissingOrEmptyApiIdDoesNotParse", { RelayProviderTests().testMissingOrEmptyApiIdDoesNotParse() }),
        ("testSurroundingWhitespaceIsTolerated", { RelayProviderTests().testSurroundingWhitespaceIsTolerated() }),
        ("testManagementURLIsBuiltByTheAdapter", { RelayProviderTests().testManagementURLIsBuiltByTheAdapter() }),
        ("testNoManagementURLWithoutAConfiguredAccount", { RelayProviderTests().testNoManagementURLWithoutAConfiguredAccount() }),
        ("testDeclaresWhatTheRelayActuallyProvides", { RelayProviderTests().testDeclaresWhatTheRelayActuallyProvides() }),
        ("testDeclaresTheRelayHasNoUsageHistory", { RelayProviderTests().testDeclaresTheRelayHasNoUsageHistory() }),
    ]),

    ("ClaudeCodeHubProviderTests", [
        ("testBothLayersBecomeScopedBuckets", { ClaudeCodeHubProviderTests().testBothLayersBecomeScopedBuckets() }),
        ("testUnsetLimitsProduceNoBucket", { ClaudeCodeHubProviderTests().testUnsetLimitsProduceNoBucket() }),
        ("testTheKeysFixedDailyResetUsesTheServersTimeAndZone", { ClaudeCodeHubProviderTests().testTheKeysFixedDailyResetUsesTheServersTimeAndZone() }),
        ("testARollingDailyQuotaHasNoPeriod", { ClaudeCodeHubProviderTests().testARollingDailyQuotaHasNoPeriod() }),
        ("testWeeksAndMonthsFollowTheServersCalendar", { ClaudeCodeHubProviderTests().testWeeksAndMonthsFollowTheServersCalendar() }),
        ("testRulesTheResponseDoesNotStateGetNoPeriod", { ClaudeCodeHubProviderTests().testRulesTheResponseDoesNotStateGetNoPeriod() }),
        ("testWithoutTheServersTimeZoneNothingGetsAPeriod", { ClaudeCodeHubProviderTests().testWithoutTheServersTimeZoneNothingGetsAPeriod() }),
        ("testAStoredSessionIsReusedWithoutLoggingIn", { ClaudeCodeHubProviderTests().testAStoredSessionIsReusedWithoutLoggingIn() }),
        ("testWhenTheKeyIsRefusedItLogsInOnceAndKeepsTheSession", { ClaudeCodeHubProviderTests().testWhenTheKeyIsRefusedItLogsInOnceAndKeepsTheSession() }),
        ("testAnExpiredSessionIsReplaced", { ClaudeCodeHubProviderTests().testAnExpiredSessionIsReplaced() }),
        ("testASiteThatAcceptsTheKeyNeedsNoLogin", { ClaudeCodeHubProviderTests().testASiteThatAcceptsTheKeyNeedsNoLogin() }),
        ("testABadKeySurfacesTheLoginError", { ClaudeCodeHubProviderTests().testABadKeySurfacesTheLoginError() }),
        ("testLoginKeepsTheSessionOutOfTheCookieJar", { ClaudeCodeHubProviderTests().testLoginKeepsTheSessionOutOfTheCookieJar() }),
        ("testIdentityIsTheKeyHashAtTheSiteRoot", { ClaudeCodeHubProviderTests().testIdentityIsTheKeyHashAtTheSiteRoot() }),
        ("testALimitWithoutItsUsageIsNotStoredAsZero", { ClaudeCodeHubProviderTests().testALimitWithoutItsUsageIsNotStoredAsZero() }),
        ("testAMissingUsageOnAnUnlimitedTierDoesNotCount", { ClaudeCodeHubProviderTests().testAMissingUsageOnAnUnlimitedTierDoesNotCount() }),
        ("testVerifyRejectsAnUnrelatedJSONObject", { ClaudeCodeHubProviderTests().testVerifyRejectsAnUnrelatedJSONObject() }),
        ("testAScopedVerifyKeepsTheSessionOutOfTheSharedStore", { ClaudeCodeHubProviderTests().testAScopedVerifyKeepsTheSessionOutOfTheSharedStore() }),
        ("testARefreshKeepsItsNewSessionAsideUntilCommitted", { ClaudeCodeHubProviderTests().testARefreshKeepsItsNewSessionAsideUntilCommitted() }),
        ("testAnUncommittedRefreshCannotWriteBackACleanedUpSession", { ClaudeCodeHubProviderTests().testAnUncommittedRefreshCannotWriteBackACleanedUpSession() }),
        ("testADroppedSessionIsDroppedOnlyOnCommit", { ClaudeCodeHubProviderTests().testADroppedSessionIsDroppedOnlyOnCommit() }),
        ("testAdaptersWithoutSessionsIgnoreTheScope", { ClaudeCodeHubProviderTests().testAdaptersWithoutSessionsIgnoreTheScope() }),
    ]),

    ("Sub2APIProviderTests", [
        ("testKeyWindowsUseTheServersResetTimes", { Sub2APIProviderTests().testKeyWindowsUseTheServersResetTimes() }),
        ("testKeyWindowTitlesDoNotClaimCalendarPeriods", { Sub2APIProviderTests().testKeyWindowTitlesDoNotClaimCalendarPeriods() }),
        ("testTheTotalQuotaHasNoPeriod", { Sub2APIProviderTests().testTheTotalQuotaHasNoPeriod() }),
        ("testAnUnusedWindowHasNoPeriod", { Sub2APIProviderTests().testAnUnusedWindowHasNoPeriod() }),
        ("testTotalsComeFromUsageTotal", { Sub2APIProviderTests().testTotalsComeFromUsageTotal() }),
        ("testSubscriptionDailyResetIsInferredAtTheServersMidnight", { Sub2APIProviderTests().testSubscriptionDailyResetIsInferredAtTheServersMidnight() }),
        ("testSubscriptionWeekRunsSevenDaysFromTheServersAnchor", { Sub2APIProviderTests().testSubscriptionWeekRunsSevenDaysFromTheServersAnchor() }),
        ("testSubscriptionMonthHasNoPeriodBecauseTheAnchorIsNotReported", { Sub2APIProviderTests().testSubscriptionMonthHasNoPeriodBecauseTheAnchorIsNotReported() }),
        ("testASubscriptionPeriodWithoutALimitIsNotShown", { Sub2APIProviderTests().testASubscriptionPeriodWithoutALimitIsNotShown() }),
        ("testTheInferredFindingFollowsTheMode", { Sub2APIProviderTests().testTheInferredFindingFollowsTheMode() }),
        ("testTheRequestGoesToTheSiteRootWithTheKey", { Sub2APIProviderTests().testTheRequestGoesToTheSiteRootWithTheKey() }),
        ("testAWalletOnlyKeyIsRejectedWithAClearMessage", { Sub2APIProviderTests().testAWalletOnlyKeyIsRejectedWithAClearMessage() }),
        ("testBothFailureShapesSurfaceTheServersMessage", { Sub2APIProviderTests().testBothFailureShapesSurfaceTheServersMessage() }),
        ("testIdentityIsAStableHashOfTheKey", { Sub2APIProviderTests().testIdentityIsAStableHashOfTheKey() }),
        ("testAMissingTotalDoesNotInflateTheDaysUsage", { Sub2APIProviderTests().testAMissingTotalDoesNotInflateTheDaysUsage() }),
        ("testANullTotalMakesTheReadingIncomplete", { Sub2APIProviderTests().testANullTotalMakesTheReadingIncomplete() }),
        ("testANegativeTotalMakesTheReadingIncomplete", { Sub2APIProviderTests().testANegativeTotalMakesTheReadingIncomplete() }),
        ("testALimitWithoutItsUsageIsNotStoredAsZero", { Sub2APIProviderTests().testALimitWithoutItsUsageIsNotStoredAsZero() }),
        ("testAFullReadingIsStillComplete", { Sub2APIProviderTests().testAFullReadingIsStillComplete() }),
        ("testAnUnrelatedJSONObjectIsNotTakenForSub2API", { Sub2APIProviderTests().testAnUnrelatedJSONObjectIsNotTakenForSub2API() }),
    ]),

    ("TuziDecodingTests", [
        ("testAccountIDComesFromKeyID", { TuziDecodingTests().testAccountIDComesFromKeyID() }),
        ("testDecodesTheThreeWindows", { TuziDecodingTests().testDecodesTheThreeWindows() }),
        ("testParsesMicrosecondTimestampsWithOffset", { TuziDecodingTests().testParsesMicrosecondTimestampsWithOffset() }),
        ("testAlsoParsesTimestampsWithoutFractionalSeconds", { TuziDecodingTests().testAlsoParsesTimestampsWithoutFractionalSeconds() }),
        ("testNonZeroCodeSurfacesTheServerMessage", { TuziDecodingTests().testNonZeroCodeSurfacesTheServerMessage() }),
        ("testNonNumericUsageIsRejectedByName", { TuziDecodingTests().testNonNumericUsageIsRejectedByName() }),
        ("testGarbageResponseGivesAReadableError", { TuziDecodingTests().testGarbageResponseGivesAReadableError() }),
    ]),

    ("TuziSnapshotTests", [
        ("testBuildsThreeBucketsInDisplayOrder", { TuziSnapshotTests().testBuildsThreeBucketsInDisplayOrder() }),
        ("testAmountsAreUSDPerTheProvidersOwnUsagePage", { TuziSnapshotTests().testAmountsAreUSDPerTheProvidersOwnUsagePage() }),
        ("testNeedsNoDailyResetLearning", { TuziSnapshotTests().testNeedsNoDailyResetLearning() }),
        ("testDeclaresTheThingsItDoesNotProvide", { TuziSnapshotTests().testDeclaresTheThingsItDoesNotProvide() }),
        ("testResetRuleIsServerProvidedAndNotExtrapolated", { TuziSnapshotTests().testResetRuleIsServerProvidedAndNotExtrapolated() }),
        ("testWindowUsesTheExactTimestampsTheServerGave", { TuziSnapshotTests().testWindowUsesTheExactTimestampsTheServerGave() }),
        ("testTheUnusedBillingPathProducesNoBuckets", { TuziSnapshotTests().testTheUnusedBillingPathProducesNoBuckets() }),
        ("testTheFuelPackBalanceIsNotForcedIntoAQuotaBucket", { TuziSnapshotTests().testTheFuelPackBalanceIsNotForcedIntoAQuotaBucket() }),
        ("testUnreportedTotalsAreNilNotZero", { TuziSnapshotTests().testUnreportedTotalsAreNilNotZero() }),
        ("testMonthlyIsABucketNotADuplicatedSummary", { TuziSnapshotTests().testMonthlyIsABucketNotADuplicatedSummary() }),
        ("testOverlappingWindowsAreBothShownAndNotSummed", { TuziSnapshotTests().testOverlappingWindowsAreBothShownAndNotSummed() }),
        ("testTheSubscriptionNameBecomesTheAccountName", { TuziSnapshotTests().testTheSubscriptionNameBecomesTheAccountName() }),
    ]),

    ("TuziMissingDataTests", [
        ("testAnUnreportedWindowProducesNoBucket", { TuziMissingDataTests().testAnUnreportedWindowProducesNoBucket() }),
        ("testAHalfReportedWindowIsDroppedRatherThanGuessed", { TuziMissingDataTests().testAHalfReportedWindowIsDroppedRatherThanGuessed() }),
        ("testANullLimitIsTreatedAsUnreported", { TuziMissingDataTests().testANullLimitIsTreatedAsUnreported() }),
        ("testASubscriptionlessResponseIsNotComplete", { TuziMissingDataTests().testASubscriptionlessResponseIsNotComplete() }),
        ("testAResponseWithQuotasIsComplete", { TuziMissingDataTests().testAResponseWithQuotasIsComplete() }),
        ("testAnUnparsableTimestampCostsTheWindowNotTheQuota", { TuziMissingDataTests().testAnUnparsableTimestampCostsTheWindowNotTheQuota() }),
    ]),

    ("TuziConnectionTests", [
        ("testParsesAnApiKeyIntoAConnectionCarryingTheSecret", { TuziConnectionTests().testParsesAnApiKeyIntoAConnectionCarryingTheSecret() }),
        ("testTolerratesSurroundingWhitespace", { TuziConnectionTests().testTolerratesSurroundingWhitespace() }),
        ("testRejectsThingsThatAreNotKeys", { TuziConnectionTests().testRejectsThingsThatAreNotKeys() }),
        ("testTheParsedIdentityIsOnlyAPlaceholder", { TuziConnectionTests().testTheParsedIdentityIsOnlyAPlaceholder() }),
        ("testAnApiKeyMayNotReusePlainTextStorage", { TuziConnectionTests().testAnApiKeyMayNotReusePlainTextStorage() }),
        ("testTheTwoAdaptersDoNotClaimEachOthersInput", { TuziConnectionTests().testTheTwoAdaptersDoNotClaimEachOthersInput() }),
        ("testTheConnectionDescriptionNeverLeaksTheSecret", { TuziConnectionTests().testTheConnectionDescriptionNeverLeaksTheSecret() }),
    ]),

    ("ResolvedForSavingTests", [
        ("testAnUnverifiedSecretConnectionCannotBeSaved", { ResolvedForSavingTests().testAnUnverifiedSecretConnectionCannotBeSaved() }),
        ("testVerificationReplacesThePlaceholderWithTheRealAccountID", { ResolvedForSavingTests().testVerificationReplacesThePlaceholderWithTheRealAccountID() }),
        ("testAReportWithoutAnAccountIDDoesNotUnlockSaving", { ResolvedForSavingTests().testAReportWithoutAnAccountIDDoesNotUnlockSaving() }),
        ("testAReportFromAnotherProviderIsNotAccepted", { ResolvedForSavingTests().testAReportFromAnotherProviderIsNotAccepted() }),
        ("testTheRelayCanBeSavedWithoutVerifying", { ResolvedForSavingTests().testTheRelayCanBeSavedWithoutVerifying() }),
    ]),

    ("AuthFailureTests", [
        ("testRelaySurfacesAnUnauthorizedStatus", { AuthFailureTests().testRelaySurfacesAnUnauthorizedStatus() }),
        ("testTuziSurfacesAnUnauthorizedStatus", { AuthFailureTests().testTuziSurfacesAnUnauthorizedStatus() }),
        ("testAServerSideFailureInsideA200IsSurfacedVerbatim", { AuthFailureTests().testAServerSideFailureInsideA200IsSurfacedVerbatim() }),
    ]),

    ("TransportFailureTests", [
        ("testATimeoutReachesTheUserAsATimeout", { TransportFailureTests().testATimeoutReachesTheUserAsATimeout() }),
        ("testAConnectionFailureReachesTheUserAsANetworkError", { TransportFailureTests().testAConnectionFailureReachesTheUserAsANetworkError() }),
        ("testAnHTMLPageAtTheRightURLGivesAReadableError", { TransportFailureTests().testAnHTMLPageAtTheRightURLGivesAReadableError() }),
    ]),

    ("RequestShapeTests", [
        ("testTuziSendsTheKeyAsABearerToken", { RequestShapeTests().testTuziSendsTheKeyAsABearerToken() }),
        ("testNoRequestIsSentWithoutACredential", { RequestShapeTests().testNoRequestIsSentWithoutACredential() }),
        ("testTheRelaySendsNoAuthorizationHeader", { RequestShapeTests().testTheRelaySendsNoAuthorizationHeader() }),
    ]),

    ("TransportHappyPathTests", [
        ("testTheRelayStillBuildsASnapshotThroughTheSeam", { TransportHappyPathTests().testTheRelayStillBuildsASnapshotThroughTheSeam() }),
        ("testTuziStillBuildsASnapshotThroughTheSeam", { TransportHappyPathTests().testTuziStillBuildsASnapshotThroughTheSeam() }),
        ("testVerifyReportsTheAccountIDFromTheSameRequest", { TransportHappyPathTests().testVerifyReportsTheAccountIDFromTheSameRequest() }),
    ]),

    ("ProviderRegistryTests", [
        ("testResolvesByProviderID", { ProviderRegistryTests().testResolvesByProviderID() }),
        ("testAGuessedSiteCannotBeSavedWithoutVerification", { ProviderRegistryTests().testAGuessedSiteCannotBeSavedWithoutVerification() }),
        ("testARecognizedSiteStillSavesWithoutVerification", { ProviderRegistryTests().testARecognizedSiteStillSavesWithoutVerification() }),
        ("testUnknownOrMissingProviderIDFallsBack", { ProviderRegistryTests().testUnknownOrMissingProviderIDFallsBack() }),
        ("testParseReturnsBothTheAdapterAndTheAccount", { ProviderRegistryTests().testParseReturnsBothTheAdapterAndTheAccount() }),
        ("testUnparsableInputResolvesToNothing", { ProviderRegistryTests().testUnparsableInputResolvesToNothing() }),
        ("testCandidatesAreFilteredByDetect", { ProviderRegistryTests().testCandidatesAreFilteredByDetect() }),
        ("testATuziPageIsPointedToTheKey", { ProviderRegistryTests().testATuziPageIsPointedToTheKey() }),
        ("testTheTuziPayAsYouGoConsoleIsNotTuziCoding", { ProviderRegistryTests().testTheTuziPayAsYouGoConsoleIsNotTuziCoding() }),
        ("testLookalikeDomainsAreNotTuzi", { ProviderRegistryTests().testLookalikeDomainsAreNotTuzi() }),
        ("testARelayAdminPageWithoutApiIdIsPointedToTheStatsURL", { ProviderRegistryTests().testARelayAdminPageWithoutApiIdIsPointedToTheStatsURL() }),
        ("testNonURLsHaveNoOwner", { ProviderRegistryTests().testNonURLsHaveNoOwner() }),
        ("testUnknownSitesFallToTheGenericRelaySoftwareAsAGuess", { ProviderRegistryTests().testUnknownSitesFallToTheGenericRelaySoftwareAsAGuess() }),
        ("testUnknownSitesTryClaudeCodeHubBeforeSub2API", { ProviderRegistryTests().testUnknownSitesTryClaudeCodeHubBeforeSub2API() }),
        ("testTheGenericAdapterNeverShadowsASpecificOne", { ProviderRegistryTests().testTheGenericAdapterNeverShadowsASpecificOne() }),
        ("testTheTuziBaseURLPlusAKeyMakesTheSameConnection", { ProviderRegistryTests().testTheTuziBaseURLPlusAKeyMakesTheSameConnection() }),
        ("testSitePlusKeyNeedsASiteThatTakesAKey", { ProviderRegistryTests().testSitePlusKeyNeedsASiteThatTakesAKey() }),
    ]),

    ("ProviderScopedIdentityTests", [
        ("testProviderIDIsPartOfTheIdentity", { ProviderScopedIdentityTests().testProviderIDIsPartOfTheIdentity() }),
        ("testTheStorageKeyDistinguishesTheProvider", { ProviderScopedIdentityTests().testTheStorageKeyDistinguishesTheProvider() }),
        ("testThePreferenceKeyNeedsNoProviderBecauseItAlreadyHasTheEndpoint", { ProviderScopedIdentityTests().testThePreferenceKeyNeedsNoProviderBecauseItAlreadyHasTheEndpoint() }),
        ("testOnlyTheFallbackProviderMayAdoptALegacyPartition", { ProviderScopedIdentityTests().testOnlyTheFallbackProviderMayAdoptALegacyPartition() }),
    ]),

    ("PathPrefixTests", [
        ("testSubPathDeploymentKeepsItsPrefix", { PathPrefixTests().testSubPathDeploymentKeepsItsPrefix() }),
        ("testMultiSegmentPrefixIsKept", { PathPrefixTests().testMultiSegmentPrefixIsKept() }),
        ("testRootDeploymentHasNoPrefix", { PathPrefixTests().testRootDeploymentHasNoPrefix() }),
        ("testPrefixSurvivesAlongsideAPort", { PathPrefixTests().testPrefixSurvivesAlongsideAPort() }),
        ("testManagementURLRoundTripsThePrefix", { PathPrefixTests().testManagementURLRoundTripsThePrefix() }),
    ]),

    ("ProviderResolutionTests", [
        ("testKnownLinkResolves", { ProviderResolutionTests().testKnownLinkResolves() }),
        ("testUnknownLinkIsUnsupportedNotGuessed", { ProviderResolutionTests().testUnknownLinkIsUnsupportedNotGuessed() }),
        ("testManuallyChosenProviderIsHonoured", { ProviderResolutionTests().testManuallyChosenProviderIsHonoured() }),
        ("testManuallyChosenProviderThatCannotParseIsUnsupported", { ProviderResolutionTests().testManuallyChosenProviderThatCannotParseIsUnsupported() }),
    ]),

    ("CredentialSensitivityTests", [
        ("testRelayIdentifierMayBeStoredInPlainText", { CredentialSensitivityTests().testRelayIdentifierMayBeStoredInPlainText() }),
        ("testSecretBearingAdapterMayNotReusePlainTextStorage", { CredentialSensitivityTests().testSecretBearingAdapterMayNotReusePlainTextStorage() }),
    ]),

    ("ConnectionReportTests", [
        ("testAccountFactsComeFromTheResponse", { ConnectionReportTests().testAccountFactsComeFromTheResponse() }),
        ("testNoLimitedQuotaIsReported", { ConnectionReportTests().testNoLimitedQuotaIsReported() }),
        ("testIncompleteUsageIsReported", { ConnectionReportTests().testIncompleteUsageIsReported() }),
        ("testNoResetWindowIsReported", { ConnectionReportTests().testNoResetWindowIsReported() }),
        ("testAMissingHistoryCapabilityBecomesAFinding", { ConnectionReportTests().testAMissingHistoryCapabilityBecomesAFinding() }),
        ("testOnlyAnInferredPeriodBecomesTheInferredFinding", { ConnectionReportTests().testOnlyAnInferredPeriodBecomesTheInferredFinding() }),
        ("testDeclaredHistoryAndGivenPeriodsProduceNoFindings", { ConnectionReportTests().testDeclaredHistoryAndGivenPeriodsProduceNoFindings() }),
        ("testRelayReportsItsTwoKnownLimitations", { ConnectionReportTests().testRelayReportsItsTwoKnownLimitations() }),
    ]),

    ("InFlightGateTests", [
        ("testIdleGateIsNotBusy", { InFlightGateTests().testIdleGateIsNotBusy() }),
        ("testSameTokenDoesNotReenter", { InFlightGateTests().testSameTokenDoesNotReenter() }),
        ("testDifferentTokenIsLetThrough", { InFlightGateTests().testDifferentTokenIsLetThrough() }),
        ("testStaleFinishDoesNotClearTheNewerToken", { InFlightGateTests().testStaleFinishDoesNotClearTheNewerToken() }),
        ("testAnEarlierRunOfTheSameTokenNoLongerCounts", { InFlightGateTests().testAnEarlierRunOfTheSameTokenNoLongerCounts() }),
    ]),

    ("SecretVaultTests", [
        ("testWritingCreatesOrReplacesTheItem", { SecretVaultTests().testWritingCreatesOrReplacesTheItem() }),
        ("testAFailedAddKeepsTheOldValue", { SecretVaultTests().testAFailedAddKeepsTheOldValue() }),
        ("testAFailedDeleteKeepsTheOldValueAndReportsItsOwnError", { SecretVaultTests().testAFailedDeleteKeepsTheOldValueAndReportsItsOwnError() }),
        ("testAFailedRenameLeavesTheNewValueReadable", { SecretVaultTests().testAFailedRenameLeavesTheNewValueReadable() }),
        ("testALeftoverStagingItemNeverShadowsTheMainItem", { SecretVaultTests().testALeftoverStagingItemNeverShadowsTheMainItem() }),
        ("testRemovingDeletesTheStagedCopyToo", { SecretVaultTests().testRemovingDeletesTheStagedCopyToo() }),
        ("testAReadFailureIsNotTakenForAMissingItem", { SecretVaultTests().testAReadFailureIsNotTakenForAMissingItem() }),
    ]),

    ("CalendarDailyTests", [
        ("testPeriodStartsAtTheConfiguredLocalHour", { CalendarDailyTests().testPeriodStartsAtTheConfiguredLocalHour() }),
        ("testNonIntegerHourResetTime", { CalendarDailyTests().testNonIntegerHourResetTime() }),
        ("testMomentExactlyOnTheBoundaryStartsTheNewPeriod", { CalendarDailyTests().testMomentExactlyOnTheBoundaryStartsTheNewPeriod() }),
    ]),

    ("DaylightSavingTests", [
        ("testSpringForwardDayIsTwentyThreeHoursButStillStartsAtMidnight", { DaylightSavingTests().testSpringForwardDayIsTwentyThreeHoursButStillStartsAtMidnight() }),
        ("testFallBackDayIsTwentyFiveHoursButStillStartsAtMidnight", { DaylightSavingTests().testFallBackDayIsTwentyFiveHoursButStillStartsAtMidnight() }),
        ("testSteppingBackAcrossTheTransitionKeepsTheLocalHour", { DaylightSavingTests().testSteppingBackAcrossTheTransitionKeepsTheLocalHour() }),
        ("testCalendarAndFixedDurationDivergeAfterTheTransition", { DaylightSavingTests().testCalendarAndFixedDurationDivergeAfterTheTransition() }),
        ("testFixedDurationKeepsItsExactLengthAcrossTheTransition", { DaylightSavingTests().testFixedDurationKeepsItsExactLengthAcrossTheTransition() }),
    ]),

    ("CalendarBoundaryTests", [
        ("testAResetInsideTheSkippedHourDoesNotOverlapTheNextDay", { CalendarBoundaryTests().testAResetInsideTheSkippedHourDoesNotOverlapTheNextDay() }),
        ("testDailyPeriodsAreSeamlessAcrossSpringForward", { CalendarBoundaryTests().testDailyPeriodsAreSeamlessAcrossSpringForward() }),
        ("testDailyPeriodsAreSeamlessAcrossFallBack", { CalendarBoundaryTests().testDailyPeriodsAreSeamlessAcrossFallBack() }),
        ("testWeeklyPeriodsAreSeamlessAcrossTheTransition", { CalendarBoundaryTests().testWeeklyPeriodsAreSeamlessAcrossTheTransition() }),
        ("testARepeatedResetTimeStartsTheDayOnlyOnce", { CalendarBoundaryTests().testARepeatedResetTimeStartsTheDayOnlyOnce() }),
        ("testAHalfHourShiftKeepsEveryDaysBoundary", { CalendarBoundaryTests().testAHalfHourShiftKeepsEveryDaysBoundary() }),
        ("testPeriodsAreSeamlessAcrossAHalfHourShift", { CalendarBoundaryTests().testPeriodsAreSeamlessAcrossAHalfHourShift() }),
        ("testHalfASecondBeforeTheBoundaryIsStillTheOldPeriod", { CalendarBoundaryTests().testHalfASecondBeforeTheBoundaryIsStillTheOldPeriod() }),
    ]),

    ("ResetTimeZoneTests", [
        ("testSameLocalHourInAnotherZoneIsADifferentInstant", { ResetTimeZoneTests().testSameLocalHourInAnotherZoneIsADifferentInstant() }),
    ]),

    ("CalendarWeeklyTests", [
        ("testWeeklyPeriodSpansSevenDays", { CalendarWeeklyTests().testWeeklyPeriodSpansSevenDays() }),
        ("testInvalidWeekdayHasNoPeriod", { CalendarWeeklyTests().testInvalidWeekdayHasNoPeriod() }),
    ]),

    ("SubscriptionAnniversaryTests", [
        ("testMonthlyPeriodFollowsTheCalendarNotThirtyDays", { SubscriptionAnniversaryTests().testMonthlyPeriodFollowsTheCalendarNotThirtyDays() }),
        ("testBeforeTheAnniversaryBelongsToThePreviousMonth", { SubscriptionAnniversaryTests().testBeforeTheAnniversaryBelongsToThePreviousMonth() }),
        ("testDayIsClampedToShortMonths", { SubscriptionAnniversaryTests().testDayIsClampedToShortMonths() }),
        ("testClampedAnniversaryHasNotHappenedYetEarlierInTheMonth", { SubscriptionAnniversaryTests().testClampedAnniversaryHasNotHappenedYetEarlierInTheMonth() }),
        ("testInvalidDayHasNoPeriod", { SubscriptionAnniversaryTests().testInvalidDayHasNoPeriod() }),
    ]),

    ("UncomputablePeriodTests", [
        ("testRollingWindowHasNoPeriodAndNoCountdown", { UncomputablePeriodTests().testRollingWindowHasNoPeriodAndNoCountdown() }),
        ("testUnknownProducesNoFabricatedPeriod", { UncomputablePeriodTests().testUnknownProducesNoFabricatedPeriod() }),
        ("testServerProvidedIsNotExtrapolated", { UncomputablePeriodTests().testServerProvidedIsNotExtrapolated() }),
    ]),

    ("PeriodIdentityTests", [
        ("testPeriodIDIsStableAcrossMomentsInTheSamePeriod", { PeriodIdentityTests().testPeriodIDIsStableAcrossMomentsInTheSamePeriod() }),
        ("testDifferentPeriodsHaveDifferentIDs", { PeriodIdentityTests().testDifferentPeriodsHaveDifferentIDs() }),
        ("testDifferentPoliciesDoNotCollide", { PeriodIdentityTests().testDifferentPoliciesDoNotCollide() }),
        ("testProvenanceDecidesTheInferredLabel", { PeriodIdentityTests().testProvenanceDecidesTheInferredLabel() }),
        ("testProvenanceOrdering", { PeriodIdentityTests().testProvenanceOrdering() }),
    ]),

    ("ExpiredWindowPaceTests", [
        ("testInsideTheWindowStillGivesAVerdict", { ExpiredWindowPaceTests().testInsideTheWindowStillGivesAVerdict() }),
        ("testExpiredWindowGivesNoVerdict", { ExpiredWindowPaceTests().testExpiredWindowGivesNoVerdict() }),
        ("testTheEndInstantIsAlreadyOutside", { ExpiredWindowPaceTests().testTheEndInstantIsAlreadyOutside() }),
        ("testBeforeTheWindowGivesNoVerdict", { ExpiredWindowPaceTests().testBeforeTheWindowGivesNoVerdict() }),
        ("testExpiredWindowStillReportsCriticalOnQuotaAlone", { ExpiredWindowPaceTests().testExpiredWindowStillReportsCriticalOnQuotaAlone() }),
    ]),

    ("AlertLedgerAccountScopeTests", [
        ("testTwoAccountsAlertIndependentlyInTheSameCycle", { AlertLedgerAccountScopeTests().testTwoAccountsAlertIndependentlyInTheSameCycle() }),
        ("testSwitchingBackKeepsTheOriginalAccountsRecords", { AlertLedgerAccountScopeTests().testSwitchingBackKeepsTheOriginalAccountsRecords() }),
        ("testRecordsFromAnotherAccountDoNotSilenceThisOne", { AlertLedgerAccountScopeTests().testRecordsFromAnotherAccountDoNotSilenceThisOne() }),
        ("testNamespaceCoversTheWholeIdentity", { AlertLedgerAccountScopeTests().testNamespaceCoversTheWholeIdentity() }),
        ("testNamespaceDoesNotLeakRawCredentials", { AlertLedgerAccountScopeTests().testNamespaceDoesNotLeakRawCredentials() }),
    ]),

    ("AlertLedgerDeliveryTests", [
        ("testConfirmedAlertIsNotSentAgain", { AlertLedgerDeliveryTests().testConfirmedAlertIsNotSentAgain() }),
        ("testAbandonedAlertLeavesNoRecordAndCanRetry", { AlertLedgerDeliveryTests().testAbandonedAlertLeavesNoRecordAndCanRetry() }),
        ("testRetryAfterFailureCanSucceed", { AlertLedgerDeliveryTests().testRetryAfterFailureCanSucceed() }),
        ("testInFlightAlertIsNotSubmittedTwice", { AlertLedgerDeliveryTests().testInFlightAlertIsNotSubmittedTwice() }),
        ("testInFlightStateIsNotPersisted", { AlertLedgerDeliveryTests().testInFlightStateIsNotPersisted() }),
        ("testConfirmIsIdempotent", { AlertLedgerDeliveryTests().testConfirmIsIdempotent() }),
        ("testClearAllowsAlertingAgain", { AlertLedgerDeliveryTests().testClearAllowsAlertingAgain() }),
        ("testLedgerIsCappedAndDropsTheOldest", { AlertLedgerDeliveryTests().testLedgerIsCappedAndDropsTheOldest() }),
        ("testLoadingMoreThanCapacityIsTrimmed", { AlertLedgerDeliveryTests().testLoadingMoreThanCapacityIsTrimmed() }),
    ]),

    ("HistoricalLimitTests", [
        ("testRaisingTheLimitDoesNotRewriteOlderPoints", { HistoricalLimitTests().testRaisingTheLimitDoesNotRewriteOlderPoints() }),
        ("testLoweringTheLimitDoesNotRewriteOlderPoints", { HistoricalLimitTests().testLoweringTheLimitDoesNotRewriteOlderPoints() }),
        ("testRemovingTheLimitOnlyDropsThePointsAfterIt", { HistoricalLimitTests().testRemovingTheLimitOnlyDropsThePointsAfterIt() }),
        ("testLegacySamplesWithoutRecordedLimitsAreSkipped", { HistoricalLimitTests().testLegacySamplesWithoutRecordedLimitsAreSkipped() }),
        ("testAllLegacySamplesProduceNoCurve", { HistoricalLimitTests().testAllLegacySamplesProduceNoCurve() }),
        ("testSkippedSamplesDoNotCorruptSegmentNumbering", { HistoricalLimitTests().testSkippedSamplesDoNotCorruptSegmentNumbering() }),
        ("testChangingOnlyTheLimitIsNotAUsageChange", { HistoricalLimitTests().testChangingOnlyTheLimitIsNotAUsageChange() }),
        ("testAnEmptyCurveDoesNotRevealWhyItIsEmpty", { HistoricalLimitTests().testAnEmptyCurveDoesNotRevealWhyItIsEmpty() }),
        ("testAPartialCurveDoesNotRevealWhatItSkipped", { HistoricalLimitTests().testAPartialCurveDoesNotRevealWhatItSkipped() }),
    ]),

    ("SchemaMigrationTests", [
        ("testReadingsRoundTrip", { SchemaMigrationTests().testReadingsRoundTrip() }),
        ("testAnArbitrarySetOfBucketsSurvivesARoundTrip", { SchemaMigrationTests().testAnArbitrarySetOfBucketsSurvivesARoundTrip() }),
        ("testZeroLimitIsDistinctFromUnknown", { SchemaMigrationTests().testZeroLimitIsDistinctFromUnknown() }),
        ("testOneUnknownLimitDoesNotPoisonTheOthers", { SchemaMigrationTests().testOneUnknownLimitDoesNotPoisonTheOthers() }),
        ("testRewritingASampleDropsBucketsThatVanished", { SchemaMigrationTests().testRewritingASampleDropsBucketsThatVanished() }),
        ("testASampleWithNoQuotasIsStillReadBack", { SchemaMigrationTests().testASampleWithNoQuotasIsStillReadBack() }),
        ("testPruneRemovesTheQuotaRowsToo", { SchemaMigrationTests().testPruneRemovesTheQuotaRowsToo() }),
        ("testKnownBucketIDsListsEveryBucketEverSeen", { SchemaMigrationTests().testKnownBucketIDsListsEveryBucketEverSeen() }),
        ("testKnownBucketIDsArePartitionedByAccount", { SchemaMigrationTests().testKnownBucketIDsArePartitionedByAccount() }),
        ("testUpgradingFromV1LeavesOldRowsUnknown", { SchemaMigrationTests().testUpgradingFromV1LeavesOldRowsUnknown() }),
        ("testUpgradingFromV3ExpandsTheFixedColumnsIntoBuckets", { SchemaMigrationTests().testUpgradingFromV3ExpandsTheFixedColumnsIntoBuckets() }),
        ("testV3RowsWithoutLimitsStayUnknownAfterMigration", { SchemaMigrationTests().testV3RowsWithoutLimitsStayUnknownAfterMigration() }),
        ("testTheV4ExpansionDoesNotRunTwice", { SchemaMigrationTests().testTheV4ExpansionDoesNotRunTwice() }),
        ("testRollingBackToV3AndUpgradingAgainAddsNoGhostBuckets", { SchemaMigrationTests().testRollingBackToV3AndUpgradingAgainAddsNoGhostBuckets() }),
        ("testANewerSchemaIsLeftUntouched", { SchemaMigrationTests().testANewerSchemaIsLeftUntouched() }),
        ("testALegacyPartitionIsAdoptedUnderTheNewKey", { SchemaMigrationTests().testALegacyPartitionIsAdoptedUnderTheNewKey() }),
        ("testEveryPartitionedTableIsCarriedOver", { SchemaMigrationTests().testEveryPartitionedTableIsCarriedOver() }),
        ("testAdoptingIsIdempotentAcrossReopens", { SchemaMigrationTests().testAdoptingIsIdempotentAcrossReopens() }),
        ("testAPartitionThatAlreadyHasDataIsNeverMergedWith", { SchemaMigrationTests().testAPartitionThatAlreadyHasDataIsNeverMergedWith() }),
        ("testWithoutALegacyKeyNothingIsAdopted", { SchemaMigrationTests().testWithoutALegacyKeyNothingIsAdopted() }),
        ("testAnIdenticalLegacyKeyIsANoOp", { SchemaMigrationTests().testAnIdenticalLegacyKeyIsANoOp() }),
        ("testReopeningAnAlreadyMigratedStoreIsFine", { SchemaMigrationTests().testReopeningAnAlreadyMigratedStoreIsFine() }),
    ]),

    ("PeriodBasedSplitTests", [
        ("testCrossingAPeriodIsDetectedEvenWithoutACounterDrop", { PeriodBasedSplitTests().testCrossingAPeriodIsDetectedEvenWithoutACounterDrop() }),
        ("testWithoutARuleTheSilentResetIsInvisible", { PeriodBasedSplitTests().testWithoutARuleTheSilentResetIsInvisible() }),
        ("testCounterDropStillSplitsWithinOnePeriod", { PeriodBasedSplitTests().testCounterDropStillSplitsWithinOnePeriod() }),
        ("testSamePeriodStaysOneSegment", { PeriodBasedSplitTests().testSamePeriodStaysOneSegment() }),
        ("testNonIntegerHourResetSplitsAtTheRightMoment", { PeriodBasedSplitTests().testNonIntegerHourResetSplitsAtTheRightMoment() }),
        ("testRollingWindowRuleDoesNotSplit", { PeriodBasedSplitTests().testRollingWindowRuleDoesNotSplit() }),
    ]),

    ("ConnectorAlignmentTests", [
        ("testConnectorsUseTheRightPointsWhenSomeSamplesAreSkipped", { ConnectorAlignmentTests().testConnectorsUseTheRightPointsWhenSomeSamplesAreSkipped() }),
        ("testNoGapConnectorWhenThePreviousSampleIsNotDrawn", { ConnectorAlignmentTests().testNoGapConnectorWhenThePreviousSampleIsNotDrawn() }),
    ]),

    ("TokenAttributionTests", [
        ("testSameDayIsAttributedToThatDay", { TokenAttributionTests().testSameDayIsAttributedToThatDay() }),
        ("testWideGapIsNotAttributedToAnyDay", { TokenAttributionTests().testWideGapIsNotAttributedToAnyDay() }),
        ("testLongGapWithinOneDayIsAttributedToThatDay", { TokenAttributionTests().testLongGapWithinOneDayIsAttributedToThatDay() }),
        ("testCrossingMidnightIsNotAttributedToEitherDay", { TokenAttributionTests().testCrossingMidnightIsNotAttributedToEitherDay() }),
        ("testAttributionFollowsTheGivenTimeZone", { TokenAttributionTests().testAttributionFollowsTheGivenTimeZone() }),
        ("testAClockRollbackIsNotAttributedToAnyDay", { TokenAttributionTests().testAClockRollbackIsNotAttributedToAnyDay() }),
    ]),

    ("UnattributedStorageTests", [
        ("testSameDayDeltaGoesIntoTheDayBucket", { UnattributedStorageTests().testSameDayDeltaGoesIntoTheDayBucket() }),
        ("testMidnightDeltaLandsInUnattributedNotInADay", { UnattributedStorageTests().testMidnightDeltaLandsInUnattributedNotInADay() }),
        ("testAttributionResumesAfterMidnight", { UnattributedStorageTests().testAttributionResumesAfterMidnight() }),
        ("testNothingIsLostAcrossTheBoundary", { UnattributedStorageTests().testNothingIsLostAcrossTheBoundary() }),
        ("testAClockRollbackLosesNoTokens", { UnattributedStorageTests().testAClockRollbackLosesNoTokens() }),
    ]),

    ("PointSelectionTests", [
        ("testEmptyChartHasNoSelection", { PointSelectionTests().testEmptyChartHasNoSelection() }),
        ("testSinglePointIsAlwaysSelected", { PointSelectionTests().testSinglePointIsAlwaysSelected() }),
        ("testExactHitHasZeroDistance", { PointSelectionTests().testExactHitHasZeroDistance() }),
        ("testSnapsToTheNearerNeighbour", { PointSelectionTests().testSnapsToTheNearerNeighbour() }),
        ("testBeforeFirstAndAfterLastStillSelect", { PointSelectionTests().testBeforeFirstAndAfterLastStillSelect() }),
        ("testTiesResolveToTheEarlierPoint", { PointSelectionTests().testTiesResolveToTheEarlierPoint() }),
        ("testDenseSamplesSelectPrecisely", { PointSelectionTests().testDenseSamplesSelectPrecisely() }),
        ("testInsideAGapReturnsARealSampleMarkedAsNearest", { PointSelectionTests().testInsideAGapReturnsARealSampleMarkedAsNearest() }),
        ("testUndrawableSamplesAreNotSelectable", { PointSelectionTests().testUndrawableSamplesAreNotSelectable() }),
    ]),

    ("QuotaTooltipTests", [
        ("testRemainingAmountUsesTheSampleOwnLimit", { QuotaTooltipTests().testRemainingAmountUsesTheSampleOwnLimit() }),
        ("testExactHitIsNotMarkedAsNearest", { QuotaTooltipTests().testExactHitIsNotMarkedAsNearest() }),
        ("testGapHitIsMarkedAsNearestWithItsRealTime", { QuotaTooltipTests().testGapHitIsMarkedAsNearestWithItsRealTime() }),
        ("testCarriesThePeriodThePointBelongsTo", { QuotaTooltipTests().testCarriesThePeriodThePointBelongsTo() }),
        ("testNoPeriodWhenTheRuleCannotComputeOne", { QuotaTooltipTests().testNoPeriodWhenTheRuleCannotComputeOne() }),
    ]),

    ("TokenTooltipTests", [
        ("testMissingDayHasNoBar", { TokenTooltipTests().testMissingDayHasNoBar() }),
        ("testGenuineZeroDayIsStillSelectable", { TokenTooltipTests().testGenuineZeroDayIsStillSelectable() }),
        ("testAnyMomentWithinTheDayHitsThatBar", { TokenTooltipTests().testAnyMomentWithinTheDayHitsThatBar() }),
        ("testCrossMonthBarsAreSelectedCorrectly", { TokenTooltipTests().testCrossMonthBarsAreSelectedCorrectly() }),
        ("testZeroRequestsAreOmittedRatherThanShownAsZero", { TokenTooltipTests().testZeroRequestsAreOmittedRatherThanShownAsZero() }),
        ("testUnattributedUsageIsCarried", { TokenTooltipTests().testUnattributedUsageIsCarried() }),
        ("testCalendarDaySpanIsAWholeDay", { TokenTooltipTests().testCalendarDaySpanIsAWholeDay() }),
        ("testNonMidnightPeriodIsNotAWholeDay", { TokenTooltipTests().testNonMidnightPeriodIsNotAWholeDay() }),
        ("testMultiDayPeriodIsNotAWholeDay", { TokenTooltipTests().testMultiDayPeriodIsNotAWholeDay() }),
    ]),

    ("ExactNumberTests", [
        ("testExactKeepsEveryDigitWithGrouping", { ExactNumberTests().testExactKeepsEveryDigitWithGrouping() }),
        ("testExactRoundsFractions", { ExactNumberTests().testExactRoundsFractions() }),
        ("testCompactStillAbbreviates", { ExactNumberTests().testCompactStillAbbreviates() }),
    ]),

    ("InferredBoundaryTests", [
        ("testServerProvidedBoundaryIsNotMarkedInferred", { InferredBoundaryTests().testServerProvidedBoundaryIsNotMarkedInferred() }),
        ("testInferredBoundaryIsMarked", { InferredBoundaryTests().testInferredBoundaryIsMarked() }),
        ("testObservedBoundaryCountsAsKnown", { InferredBoundaryTests().testObservedBoundaryCountsAsKnown() }),
        ("testGapConnectorIsNeverMarkedAsInferredBoundary", { InferredBoundaryTests().testGapConnectorIsNeverMarkedAsInferredBoundary() }),
    ]),

    ("DecodingTests", [
        ("testMissingFieldsFallBackToZero", { DecodingTests().testMissingFieldsFallBackToZero() }),
        ("testNullValuesFallBackToZero", { DecodingTests().testNullValuesFallBackToZero() }),
        ("testMissingWeeklyResetIsMinusOneNotZero", { DecodingTests().testMissingWeeklyResetIsMinusOneNotZero() }),
        ("testDecodesRealResponseShape", { DecodingTests().testDecodesRealResponseShape() }),
        ("testMissingUsageBlockDoesNotFail", { DecodingTests().testMissingUsageBlockDoesNotFail() }),
    ]),

    ("EnvelopeTests", [
        ("testUnwrapsSuccessfulPayload", { EnvelopeTests().testUnwrapsSuccessfulPayload() }),
        ("testSuccessFalseSurfacesServerMessage", { EnvelopeTests().testSuccessFalseSurfacesServerMessage() }),
        ("testGarbageResponseGivesAReadableError", { EnvelopeTests().testGarbageResponseGivesAReadableError() }),
    ]),

    ("FormatTests", [
        ("testMoneyShedsDecimalsAsNumbersGrow", { FormatTests().testMoneyShedsDecimalsAsNumbersGrow() }),
        ("testMoneyThresholds", { FormatTests().testMoneyThresholds() }),
        ("testMoney2AlwaysGroupsAndKeepsTwoDecimals", { FormatTests().testMoney2AlwaysGroupsAndKeepsTwoDecimals() }),
        ("testCountUsesCompactUnitsNotScientificNotation", { FormatTests().testCountUsesCompactUnitsNotScientificNotation() }),
        ("testIntGrouping", { FormatTests().testIntGrouping() }),
        ("testPercentRounds", { FormatTests().testPercentRounds() }),
        ("testDurationKeepsTwoMagnitudes", { FormatTests().testDurationKeepsTwoMagnitudes() }),
        ("testExactMagnitudesDropTheEmptyRemainder", { FormatTests().testExactMagnitudesDropTheEmptyRemainder() }),
        ("testDurationIsLocalised", { FormatTests().testDurationIsLocalised() }),
        ("testResetsIn", { FormatTests().testResetsIn() }),
    ]),

    ("MenuBarSourceTests", [
        ("testAutoPicksTightestExcludingWindow", { MenuBarSourceTests().testAutoPicksTightestExcludingWindow() }),
        ("testWindowIsNormallyIgnoredEvenWhenItIsTheTightest", { MenuBarSourceTests().testWindowIsNormallyIgnoredEvenWhenItIsTheTightest() }),
        ("testCriticalWindowTakesOver", { MenuBarSourceTests().testCriticalWindowTakesOver() }),
        ("testALongCycleIsNotAvoidedEvenThoughItHasAWindow",
         { MenuBarSourceTests().testALongCycleIsNotAvoidedEvenThoughItHasAWindow() }),
        ("testFixedSelectionIsHonoured", { MenuBarSourceTests().testFixedSelectionIsHonoured() }),
        ("testFixedSelectionFallsBackWhenUnlimited", { MenuBarSourceTests().testFixedSelectionFallsBackWhenUnlimited() }),
    ]),

    ("RelaySnapshotMappingTests", [
        ("testBuildsFourGaugesInDisplayOrder", { RelaySnapshotMappingTests().testBuildsFourGaugesInDisplayOrder() }),
        ("testTotalGaugeNeverGetsAWindow", { RelaySnapshotMappingTests().testTotalGaugeNeverGetsAWindow() }),
        ("testEmptyNameFallsBackToPlaceholder", { RelaySnapshotMappingTests().testEmptyNameFallsBackToPlaceholder() }),
    ]),

    ("SamplingPolicyTests", [
        ("testFirstSampleIsAlwaysRecorded", { SamplingPolicyTests().testFirstSampleIsAlwaysRecorded() }),
        ("testChangedValuesAreRecorded", { SamplingPolicyTests().testChangedValuesAreRecorded() }),
        ("testUnchangedWithinAnchorIntervalIsSkipped", { SamplingPolicyTests().testUnchangedWithinAnchorIntervalIsSkipped() }),
        ("testUnchangedPastAnchorIntervalIsRecorded", { SamplingPolicyTests().testUnchangedPastAnchorIntervalIsRecorded() }),
        ("testABucketDisappearingCountsAsAChange", { SamplingPolicyTests().testABucketDisappearingCountsAsAChange() }),
        ("testAChangedLimitAloneIsNotAChange", { SamplingPolicyTests().testAChangedLimitAloneIsNotAChange() }),
    ]),

    ("SamplingLedgerTests", [
        ("testFirstSampleIsAlwaysStored", { SamplingLedgerTests().testFirstSampleIsAlwaysStored() }),
        ("testInitFromStoreSeedsBothBaselines", { SamplingLedgerTests().testInitFromStoreSeedsBothBaselines() }),
        ("testUnstoredSampleAdvancesOnlyTheObservedBaseline", { SamplingLedgerTests().testUnstoredSampleAdvancesOnlyTheObservedBaseline() }),
        ("testIdleHourLeavesFiveAnchors", { SamplingLedgerTests().testIdleHourLeavesFiveAnchors() }),
        ("testIdleHourAccumulatesNoTokens", { SamplingLedgerTests().testIdleHourAccumulatesNoTokens() }),
        ("testChangedValueIsStoredImmediately", { SamplingLedgerTests().testChangedValueIsStoredImmediately() }),
        ("testAnchorClockRestartsFromTheLastStoredSample", { SamplingLedgerTests().testAnchorClockRestartsFromTheLastStoredSample() }),
        ("testTokenDeltaIsNeitherLostNorDoubleCountedAcrossUnstoredRefreshes", { SamplingLedgerTests().testTokenDeltaIsNeitherLostNorDoubleCountedAcrossUnstoredRefreshes() }),
        ("testContinuouslyChangingValuesAreStoredEveryRefresh", { SamplingLedgerTests().testContinuouslyChangingValuesAreStoredEveryRefresh() }),
    ]),

    ("TokenDeltaTests", [
        ("testNoPreviousMeansBaselineOnly", { TokenDeltaTests().testNoPreviousMeansBaselineOnly() }),
        ("testNormalDeltaIsAccumulated", { TokenDeltaTests().testNormalDeltaIsAccumulated() }),
        ("testWideGapStillYieldsAnAmount", { TokenDeltaTests().testWideGapStillYieldsAnAmount() }),
        ("testCounterRegressionProducesNoDelta", { TokenDeltaTests().testCounterRegressionProducesNoDelta() }),
        ("testNoChangeProducesNoDelta", { TokenDeltaTests().testNoChangeProducesNoDelta() }),
        ("testAnOverflowingRequestCountIsNoDelta", { TokenDeltaTests().testAnOverflowingRequestCountIsNoDelta() }),
        ("testAnInfiniteTokenDifferenceIsNoDelta", { TokenDeltaTests().testAnInfiniteTokenDifferenceIsNoDelta() }),
        ("testAClockRollbackStillYieldsAnAmount", { TokenDeltaTests().testAClockRollbackStillYieldsAnAmount() }),
    ]),

    ("KeyTests", [
        ("testAccountKeyIsStableAndDistinct", { KeyTests().testAccountKeyIsStableAndDistinct() }),
        ("testAccountKeyDoesNotContainRawId", { KeyTests().testAccountKeyDoesNotContainRawId() }),
        ("testDayKeyFormat", { KeyTests().testDayKeyFormat() }),
        ("testDayKeyRespectsTimeZone", { KeyTests().testDayKeyRespectsTimeZone() }),
    ]),

    ("AccountIdentityTests", [
        ("testSameFieldsAreTheSameAccount", { AccountIdentityTests().testSameFieldsAreTheSameAccount() }),
        ("testDifferentApiIdIsADifferentAccount", { AccountIdentityTests().testDifferentApiIdIsADifferentAccount() }),
        ("testDifferentBaseURLIsADifferentAccount", { AccountIdentityTests().testDifferentBaseURLIsADifferentAccount() }),
        ("testEmptyFieldsAreNotConfigured", { AccountIdentityTests().testEmptyFieldsAreNotConfigured() }),
        ("testStorageKeyIgnoresBaseURL", { AccountIdentityTests().testStorageKeyIgnoresBaseURL() }),
        ("testStorageKeyDistinguishesApiIds", { AccountIdentityTests().testStorageKeyDistinguishesApiIds() }),
        ("testStorageKeyDoesNotLeakTheRawApiId", { AccountIdentityTests().testStorageKeyDoesNotLeakTheRawApiId() }),
    ]),

    ("AccountArchiveTests", [
        ("testSavedAccountsKeepInsertionOrder", { AccountArchiveTests().testSavedAccountsKeepInsertionOrder() }),
        ("testSavingTheSameAccountAgainUpdatesInPlace", { AccountArchiveTests().testSavingTheSameAccountAgainUpdatesInPlace() }),
        ("testSameApiIdOnAnotherURLIsASeparateEntry", { AccountArchiveTests().testSameApiIdOnAnotherURLIsASeparateEntry() }),
        ("testUnresolvedOrUnconfiguredAccountsAreRejected", { AccountArchiveTests().testUnresolvedOrUnconfiguredAccountsAreRejected() }),
        ("testBlankNicknameIsRejectedAndRenameKeepsTheOldName", { AccountArchiveTests().testBlankNicknameIsRejectedAndRenameKeepsTheOldName() }),
        ("testRenamingAnUnarchivedAccountDoesNothing", { AccountArchiveTests().testRenamingAnUnarchivedAccountDoesNothing() }),
        ("testRemoveTakesOutOnlyThatAccount", { AccountArchiveTests().testRemoveTakesOutOnlyThatAccount() }),
        ("testPropertyListRoundTrips", { AccountArchiveTests().testPropertyListRoundTrips() }),
        ("testCorruptEntriesAreSkippedNotFatal", { AccountArchiveTests().testCorruptEntriesAreSkippedNotFatal() }),
        ("testMissingOrWrongShapedStorageIsAnEmptyList", { AccountArchiveTests().testMissingOrWrongShapedStorageIsAnEmptyList() }),
    ]),

    ("RefreshGateTests", [
        ("testIdleGateIsNotLoading", { RefreshGateTests().testIdleGateIsNotLoading() }),
        ("testBeginMarksTheAccountAsInFlight", { RefreshGateTests().testBeginMarksTheAccountAsInFlight() }),
        ("testSameAccountDoesNotReenter", { RefreshGateTests().testSameAccountDoesNotReenter() }),
        ("testDifferentAccountIsLetThroughWhileAnotherIsInFlight", { RefreshGateTests().testDifferentAccountIsLetThroughWhileAnotherIsInFlight() }),
        ("testStaleFinishDoesNotClearTheNewerInFlightMarker", { RefreshGateTests().testStaleFinishDoesNotClearTheNewerInFlightMarker() }),
        ("testFinishByTheInFlightAccountFreesTheGate", { RefreshGateTests().testFinishByTheInFlightAccountFreesTheGate() }),
        ("testUnconfiguredAccountIsRejected", { RefreshGateTests().testUnconfiguredAccountIsRejected() }),
        ("testAnEarlierRefreshOfTheSameAccountNoLongerCounts", { RefreshGateTests().testAnEarlierRefreshOfTheSameAccountNoLongerCounts() }),
        ("testSwitchingBackAllowsAFreshRefresh", { RefreshGateTests().testSwitchingBackAllowsAFreshRefresh() }),
    ]),

    ("HistoryStoreTests", [
        ("testInsertAndReadBack", { HistoryStoreTests().testInsertAndReadBack() }),
        ("testLastSampleIsTheNewest", { HistoryStoreTests().testLastSampleIsTheNewest() }),
        ("testEmptyStoreHasNoLastSample", { HistoryStoreTests().testEmptyStoreHasNoLastSample() }),
        ("testRangeQueryIsOrderedAndBounded", { HistoryStoreTests().testRangeQueryIsOrderedAndBounded() }),
        ("testTokenDeltaAccumulatesWithinADay", { HistoryStoreTests().testTokenDeltaAccumulatesWithinADay() }),
        ("testReadErrorsAreReportedNotTakenForAnEmptyHistory", { HistoryStoreTests().testReadErrorsAreReportedNotTakenForAnEmptyHistory() }),
        ("testAccountsArePartitioned", { HistoryStoreTests().testAccountsArePartitioned() }),
        ("testPruneRemovesOldSamplesOnly", { HistoryStoreTests().testPruneRemovesOldSamplesOnly() }),
        ("testTransactionCommitsEverythingTogether", { HistoryStoreTests().testTransactionCommitsEverythingTogether() }),
        ("testTransactionRollsBackAPartialWrite", { HistoryStoreTests().testTransactionRollsBackAPartialWrite() }),
        ("testStoreStaysUsableAfterARollback", { HistoryStoreTests().testStoreStaysUsableAfterARollback() }),
        ("testNestedTransactionIsRejected", { HistoryStoreTests().testNestedTransactionIsRejected() }),
        ("testRequestCountsBeyond32BitsRoundTrip", { HistoryStoreTests().testRequestCountsBeyond32BitsRoundTrip() }),
    ]),

    ("FieldValidityTests", [
        ("testNonNumericStringIsRejected", { FieldValidityTests().testNonNumericStringIsRejected() }),
        ("testWronglyTypedLimitsObjectIsRejected", { FieldValidityTests().testWronglyTypedLimitsObjectIsRejected() }),
        ("testWronglyTypedUsageObjectIsRejected", { FieldValidityTests().testWronglyTypedUsageObjectIsRejected() }),
        ("testNestedInvalidFieldKeepsItsOwnName", { FieldValidityTests().testNestedInvalidFieldKeepsItsOwnName() }),
        ("testUnwrapSurfacesTheOffendingFieldName", { FieldValidityTests().testUnwrapSurfacesTheOffendingFieldName() }),
        ("testCompleteResponseIsMarkedComplete", { FieldValidityTests().testCompleteResponseIsMarkedComplete() }),
        ("testMissingRequiredCostMakesUsageIncomplete", { FieldValidityTests().testMissingRequiredCostMakesUsageIncomplete() }),
        ("testNullRequiredCostMakesUsageIncomplete", { FieldValidityTests().testNullRequiredCostMakesUsageIncomplete() }),
        ("testMissingUsageTotalsMakeUsageIncomplete", { FieldValidityTests().testMissingUsageTotalsMakeUsageIncomplete() }),
        ("testNegativeTotalsMakeUsageIncomplete", { FieldValidityTests().testNegativeTotalsMakeUsageIncomplete() }),
        ("testMissingOptionalFieldsStayComplete", { FieldValidityTests().testMissingOptionalFieldsStayComplete() }),
        ("testRealResponseShapeStaysComplete", { FieldValidityTests().testRealResponseShapeStaysComplete() }),
    ]),

    ("IncompleteResponseTests", [
        ("testIncompleteSnapshotIsSkipped", { IncompleteResponseTests().testIncompleteSnapshotIsSkipped() }),
        ("testInvalidResponseLeavesNoZeroSample", { IncompleteResponseTests().testInvalidResponseLeavesNoZeroSample() }),
        ("testInvalidResponseDoesNotCauseATokenSpike", { IncompleteResponseTests().testInvalidResponseDoesNotCauseATokenSpike() }),
        ("testInvalidResponseNeverReachesResetLearning", { IncompleteResponseTests().testInvalidResponseNeverReachesResetLearning() }),
    ]),

    ("HistoryRetentionTests", [
        ("testOldSamplesArePrunedButDailyTotalsAreKept", { HistoryRetentionTests().testOldSamplesArePrunedButDailyTotalsAreKept() }),
        ("testPruningRunsAtMostOncePerDayUntilReset", { HistoryRetentionTests().testPruningRunsAtMostOncePerDayUntilReset() }),
    ]),

    ("HistoryWriterTests", [
        ("testFirstWriteStoresTheSampleWithoutInventingUsage", { HistoryWriterTests().testFirstWriteStoresTheSampleWithoutInventingUsage() }),
        ("testFailureBetweenTheTwoWritesLeavesNoPartialCommit", { HistoryWriterTests().testFailureBetweenTheTwoWritesLeavesNoPartialCommit() }),
        ("testDeltaSurvivesAFailedRefreshAcrossRestart", { HistoryWriterTests().testDeltaSurvivesAFailedRefreshAcrossRestart() }),
        ("testAFailedBaselineReadAbortsTheWriteAndLosesNoTokens", { HistoryWriterTests().testAFailedBaselineReadAbortsTheWriteAndLosesNoTokens() }),
        ("testResetDropsBaselinesSoANewAccountStartsClean", { HistoryWriterTests().testResetDropsBaselinesSoANewAccountStartsClean() }),
    ]),

    ("QuotaSeriesTests", [
        ("testRemainingRatioIsDerivedFromLimit", { QuotaSeriesTests().testRemainingRatioIsDerivedFromLimit() }),
        ("testUnlimitedQuotaProducesNoPoints", { QuotaSeriesTests().testUnlimitedQuotaProducesNoPoints() }),
        ("testContinuousSamplesShareOneSeries", { QuotaSeriesTests().testContinuousSamplesShareOneSeries() }),
        ("testGapStartsNewSeries", { QuotaSeriesTests().testGapStartsNewSeries() }),
        ("testResetStartsNewSeries", { QuotaSeriesTests().testResetStartsNewSeries() }),
        ("testAResetInOneBucketDoesNotBreakAnother", { QuotaSeriesTests().testAResetInOneBucketDoesNotBreakAnother() }),
        ("testOverspendClampsToZero", { QuotaSeriesTests().testOverspendClampsToZero() }),
        ("testASampleWithoutTheBucketIsSkippedRatherThanDrawnAsFull", { QuotaSeriesTests().testASampleWithoutTheBucketIsSkippedRatherThanDrawnAsFull() }),
        ("testADropAcrossAMissingSampleStillBreaksTheCurve", { QuotaSeriesTests().testADropAcrossAMissingSampleStillBreaksTheCurve() }),
        ("testARiseAcrossAMissingSampleStaysOneCurve", { QuotaSeriesTests().testARiseAcrossAMissingSampleStaysOneCurve() }),
        ("testAskingForAnUnknownBucketDrawsNothing", { QuotaSeriesTests().testAskingForAnUnknownBucketDrawsNothing() }),
        ("testEmptyInputProducesNoPoints", { QuotaSeriesTests().testEmptyInputProducesNoPoints() }),
        ("testGapIntervalsAreReported", { QuotaSeriesTests().testGapIntervalsAreReported() }),
        ("testNoGapsWhenContinuous", { QuotaSeriesTests().testNoGapsWhenContinuous() }),
        ("testGapProducesConnector", { QuotaSeriesTests().testGapProducesConnector() }),
        ("testResetConnectorStartsAtFullQuotaOnTheBoundary", { QuotaSeriesTests().testResetConnectorStartsAtFullQuotaOnTheBoundary() }),
        ("testResetProducesNoConnectorWithoutABoundary", { QuotaSeriesTests().testResetProducesNoConnectorWithoutABoundary() }),
        ("testOutOfRangeBoundaryIsRejected", { QuotaSeriesTests().testOutOfRangeBoundaryIsRejected() }),
        ("testContinuousSamplesNeedNoConnectors", { QuotaSeriesTests().testContinuousSamplesNeedNoConnectors() }),
        ("testGapConnectorEndpointsMatchTheSolidSegments", { QuotaSeriesTests().testGapConnectorEndpointsMatchTheSolidSegments() }),
        ("testResetTakesPrecedenceOverGap", { QuotaSeriesTests().testResetTakesPrecedenceOverGap() }),
    ]),

    ("LocalizationTests", [
        ("testEveryKeyIsTranslatedInEveryLanguage", { LocalizationTests().testEveryKeyIsTranslatedInEveryLanguage() }),
        ("testNoTranslationIsEmpty", { LocalizationTests().testNoTranslationIsEmpty() }),
        ("testPlaceholderCountsMatchAcrossLanguages", { LocalizationTests().testPlaceholderCountsMatchAcrossLanguages() }),
        ("testLookupReturnsRequestedLanguage", { LocalizationTests().testLookupReturnsRequestedLanguage() }),
        ("testFormatSubstitutesArguments", { LocalizationTests().testFormatSubstitutesArguments() }),
        ("testOnlyThreeLanguagesAreSupported", { LocalizationTests().testOnlyThreeLanguagesAreSupported() }),
        ("testSimplifiedAndTraditionalChineseAreDistinguished", { LocalizationTests().testSimplifiedAndTraditionalChineseAreDistinguished() }),
        ("testEnglishVariantsAreRecognised", { LocalizationTests().testEnglishVariantsAreRecognised() }),
        ("testUnsupportedLanguageFallsBackToEnglish", { LocalizationTests().testUnsupportedLanguageFallsBackToEnglish() }),
        ("testFirstRecognisedPreferenceWins", { LocalizationTests().testFirstRecognisedPreferenceWins() }),
        ("testEveryLanguageHasADisplayName", { LocalizationTests().testEveryLanguageHasADisplayName() }),
    ]),

    ("CycleStartTests", [
        ("testMomentInsideCurrentCycleReturnsItsStart", { CycleStartTests().testMomentInsideCurrentCycleReturnsItsStart() }),
        ("testExactBoundaryBelongsToTheCycleItStarts", { CycleStartTests().testExactBoundaryBelongsToTheCycleItStarts() }),
        ("testEarlierMomentStepsBackOneCycle", { CycleStartTests().testEarlierMomentStepsBackOneCycle() }),
        ("testMomentThreeCyclesEarlier", { CycleStartTests().testMomentThreeCyclesEarlier() }),
        ("testZeroDurationHasNoCycles", { CycleStartTests().testZeroDurationHasNoCycles() }),
    ]),

    ("TokenSeriesTests", [
        ("testParsesDayKeysIntoDates", { TokenSeriesTests().testParsesDayKeysIntoDates() }),
        ("testMissingDaysAreNotBackfilled", { TokenSeriesTests().testMissingDaysAreNotBackfilled() }),
        ("testMalformedDayKeyIsDropped", { TokenSeriesTests().testMalformedDayKeyIsDropped() }),
    ]),

    ("AlertPolicyTests", [
        ("testLowQuotaFires", { AlertPolicyTests().testLowQuotaFires() }),
        ("testComfortableQuotaDoesNotFire", { AlertPolicyTests().testComfortableQuotaDoesNotFire() }),
        ("testUnlimitedQuotaNeverFires", { AlertPolicyTests().testUnlimitedQuotaNeverFires() }),
        ("testOverPaceFiresAfterWindowHasProgressed", { AlertPolicyTests().testOverPaceFiresAfterWindowHasProgressed() }),
        ("testOverPaceIsSuppressedEarlyInWindow", { AlertPolicyTests().testOverPaceIsSuppressedEarlyInWindow() }),
        ("testOverPaceIsSuppressedWhenPlentyRemains", { AlertPolicyTests().testOverPaceIsSuppressedWhenPlentyRemains() }),
        ("testLowQuotaSupersedesOverPace", { AlertPolicyTests().testLowQuotaSupersedesOverPace() }),
        ("testAlertIsNotRepeatedWithinSameCycle", { AlertPolicyTests().testAlertIsNotRepeatedWithinSameCycle() }),
        ("testNewCycleAllowsAlertAgain", { AlertPolicyTests().testNewCycleAllowsAlertAgain() }),
        ("testWindowlessQuotaDedupesPerDay", { AlertPolicyTests().testWindowlessQuotaDedupesPerDay() }),
        ("testMultipleQuotasAlertIndependently", { AlertPolicyTests().testMultipleQuotasAlertIndependently() }),
    ]),

    ("ReleaseVersionTests", [
        ("testLeadingVIsStrippedForDisplay", { ReleaseVersionTests().testLeadingVIsStrippedForDisplay() }),
        ("testMalformedTagsAreRejected", { ReleaseVersionTests().testMalformedTagsAreRejected() }),
        ("testComponentsCompareAsIntegersNotText", { ReleaseVersionTests().testComponentsCompareAsIntegersNotText() }),
        ("testMissingTrailingComponentsCountAsZero", { ReleaseVersionTests().testMissingTrailingComponentsCountAsZero() }),
        ("testHigherMajorWinsRegardlessOfMinor", { ReleaseVersionTests().testHigherMajorWinsRegardlessOfMinor() }),
        ("testBuildLabelShowsVersionAndRevision", { ReleaseVersionTests().testBuildLabelShowsVersionAndRevision() }),
        ("testBuildLabelWithoutRevisionShowsVersionOnly", { ReleaseVersionTests().testBuildLabelWithoutRevisionShowsVersionOnly() }),
        ("testBuildIdentityNeedsAReadableVersion", { ReleaseVersionTests().testBuildIdentityNeedsAReadableVersion() }),
    ]),
]
