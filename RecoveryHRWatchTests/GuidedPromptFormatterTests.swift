import XCTest
@testable import RecoveryHRWatch

private final class MockHapticNotifier: HapticNotifying {
    private(set) var received: [RecoveryPhase] = []

    func notifyTransition(to phase: RecoveryPhase) {
        received.append(phase)
    }
}

final class GuidedPromptFormatterTests: XCTestCase {
    func testFormatterProducesReadableCountdownLabel() {
        XCTAssertEqual(GuidedPromptFormatter.countdownLabel(seconds: 65), "1:05 left")
        XCTAssertEqual(GuidedPromptFormatter.countdownLabel(seconds: 9), "0:09 left")
    }

    func testFormatterUsesStepInstructionAndTitle() {
        let step = GuidedFlowStep.from(phase: .captureAverageOne)
        XCTAssertEqual(GuidedPromptFormatter.title(for: step), "Step 2")
        XCTAssertTrue(GuidedPromptFormatter.instruction(for: step).contains("HR 1"))
        XCTAssertEqual(
            GuidedPromptFormatter.phaseSummary(for: step, index: 1, total: 7),
            "Step 2 of 7 - HR 1 Average"
        )
    }

    func testTransitionFeedbackNotifiesOnPhaseChangeOnly() {
        let mock = MockHapticNotifier()
        let coordinator = TransitionFeedbackCoordinator(notifier: mock)

        coordinator.handleTransition(to: .settleLying)
        coordinator.handleTransition(to: .settleLying)
        coordinator.handleTransition(to: .captureAverageOne)

        XCTAssertEqual(mock.received, [.settleLying, .captureAverageOne])
    }
}
