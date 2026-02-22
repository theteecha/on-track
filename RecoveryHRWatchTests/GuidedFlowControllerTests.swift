import XCTest
@testable import RecoveryHRWatch

final class GuidedFlowControllerTests: XCTestCase {
    func testStartEnablesRunningFromSingleEntryState() {
        let controller = GuidedFlowController()

        let state = controller.start()

        XCTAssertTrue(state.isRunning)
        XCTAssertEqual(state.currentStep.phase, .settleLying)
        XCTAssertEqual(state.stepIndex, 0)
    }

    func testAdvanceFollowsFixedProtocolOrder() {
        let controller = GuidedFlowController()
        _ = controller.start()

        let expected: [RecoveryPhase] = [
            .captureAverageOne,
            .standAndRise,
            .postPeakDrop,
            .settleStanding,
            .captureAverageFour,
            .complete
        ]

        for phase in expected {
            let state = controller.advance()
            XCTAssertEqual(state.currentStep.phase, phase)
        }

        XCTAssertTrue(controller.currentState().isComplete)
    }

    func testTickReducesCountdownWithoutGoingNegative() {
        let controller = GuidedFlowController()
        _ = controller.start()

        let reduced = controller.tick(seconds: 10)
        XCTAssertEqual(reduced.countdownRemaining, 50)

        let floored = controller.tick(seconds: 1000)
        XCTAssertEqual(floored.countdownRemaining, 0)
    }

    func testRestorePreservesPhaseCountdownAndRunningState() {
        let controller = GuidedFlowController()
        let snapshot = InterruptionSnapshot(
            phase: .postPeakDrop,
            stepIndex: 3,
            totalSteps: 7,
            countdownRemaining: 14,
            wasRunning: true,
            wasComplete: false
        )

        let restored = controller.restore(from: snapshot)

        XCTAssertNotNil(restored)
        XCTAssertEqual(restored?.currentStep.phase, .postPeakDrop)
        XCTAssertEqual(restored?.stepIndex, 3)
        XCTAssertEqual(restored?.countdownRemaining, 14)
        XCTAssertEqual(restored?.totalSteps, 7)
        XCTAssertEqual(restored?.isRunning, true)
        XCTAssertEqual(restored?.isComplete, false)
    }

    func testResetAfterRestoreReturnsToInitialStepAndStopsRunningUntilStart() {
        let controller = GuidedFlowController()
        _ = controller.restore(
            from: InterruptionSnapshot(
                phase: .captureAverageFour,
                stepIndex: 5,
                totalSteps: 7,
                countdownRemaining: 22,
                wasRunning: true,
                wasComplete: false
            )
        )

        let reset = controller.reset()

        XCTAssertEqual(reset.currentStep.phase, .settleLying)
        XCTAssertEqual(reset.countdownRemaining, 60)
        XCTAssertFalse(reset.isRunning)
        XCTAssertFalse(reset.isComplete)
    }
}
