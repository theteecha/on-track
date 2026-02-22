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
}
