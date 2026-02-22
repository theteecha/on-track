import XCTest
@testable import RecoveryHRWatch

final class SessionRecoveryServiceTests: XCTestCase {
    func testCaptureCopiesGuidedStateFieldsNeededForRecovery() {
        let state = GuidedFlowState(
            currentStep: GuidedFlowStep.from(phase: .standAndRise),
            stepIndex: 2,
            totalSteps: 7,
            countdownRemaining: 18,
            isRunning: true,
            isComplete: false
        )
        let service = SessionRecoveryService()

        let snapshot = service.capture(from: state)

        XCTAssertEqual(snapshot.phase, .standAndRise)
        XCTAssertEqual(snapshot.stepIndex, 2)
        XCTAssertEqual(snapshot.totalSteps, 7)
        XCTAssertEqual(snapshot.countdownRemaining, 18)
        XCTAssertTrue(snapshot.wasRunning)
        XCTAssertFalse(snapshot.wasComplete)
    }

    func testAvailabilityAllowsResumeAndRestartForConsistentRunningSnapshot() {
        let service = SessionRecoveryService()
        let snapshot = InterruptionSnapshot(
            phase: .postPeakDrop,
            stepIndex: 3,
            totalSteps: 7,
            countdownRemaining: 12,
            wasRunning: true,
            wasComplete: false
        )

        let availability = service.availability(for: snapshot)

        XCTAssertEqual(availability, .resumeOrRestart)
        XCTAssertEqual(availability.choices, [.resume, .restart])
        XCTAssertEqual(service.preferredChoice(for: snapshot), .resume)
    }

    func testAvailabilityFallsBackToRestartWhenSnapshotCannotResume() {
        let service = SessionRecoveryService()
        let snapshot = InterruptionSnapshot(
            phase: .captureAverageOne,
            stepIndex: 1,
            totalSteps: 7,
            countdownRemaining: 999,
            wasRunning: true,
            wasComplete: false
        )

        let availability = service.availability(for: snapshot)

        XCTAssertEqual(availability, .restartOnly)
        XCTAssertEqual(availability.choices, [.restart])
        XCTAssertEqual(service.preferredChoice(for: snapshot), .restart)
        XCTAssertNil(service.resolveChoice(requested: .resume, snapshot: snapshot))
        XCTAssertEqual(service.resolveChoice(requested: .restart, snapshot: snapshot), .restart)
    }

    func testCompletedSessionIsRestartOnlyNotResumable() {
        let service = SessionRecoveryService()
        let snapshot = InterruptionSnapshot(
            phase: .complete,
            stepIndex: 6,
            totalSteps: 7,
            countdownRemaining: 0,
            wasRunning: false,
            wasComplete: true
        )

        XCTAssertEqual(service.availability(for: snapshot), .restartOnly)
        XCTAssertNil(service.resolveChoice(requested: .resume, snapshot: snapshot))
    }

    func testNilSnapshotHasNoRecoveryChoices() {
        let service = SessionRecoveryService()

        XCTAssertEqual(service.availability(for: nil), .none)
        XCTAssertNil(service.preferredChoice(for: nil))
        XCTAssertNil(service.resolveChoice(requested: .restart, snapshot: nil))
    }
}
