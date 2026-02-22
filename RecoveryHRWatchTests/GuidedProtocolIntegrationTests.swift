import XCTest
@testable import RecoveryHRWatch

private final class CapturingHapticNotifier: HapticNotifying {
    private(set) var phases: [RecoveryPhase] = []

    func notifyTransition(to phase: RecoveryPhase) {
        phases.append(phase)
    }
}

final class GuidedProtocolIntegrationTests: XCTestCase {
    func testHomeStartRoutesToGuidedSession() {
        let coordinator = AppCoordinator()
        let home = HomeView()

        home.startTapped(using: coordinator)

        XCTAssertEqual(coordinator.route, .guidedSession)
    }

    func testGuidedRouteBlocksWhenPermissionNotReady() {
        let route = GuidedSessionRoute()
        let controller = GuidedFlowController()
        let feedback = TransitionFeedbackCoordinator(notifier: CapturingHapticNotifier())

        let result = route.startIfAllowed(permissionState: .denied, controller: controller, feedback: feedback)

        XCTAssertNil(result)
    }

    func testGuidedRouteStartsAndEmitsTransitionFeedback() {
        let route = GuidedSessionRoute()
        let controller = GuidedFlowController()
        let notifier = CapturingHapticNotifier()
        let feedback = TransitionFeedbackCoordinator(notifier: notifier)

        let started = route.startIfAllowed(permissionState: .ready, controller: controller, feedback: feedback)
        XCTAssertNotNil(started)
        XCTAssertEqual(notifier.phases.first, .settleLying)

        let view = GuidedSessionView(controller: controller)
        _ = view.advance()
        feedback.handleTransition(to: controller.currentState().currentStep.phase)

        XCTAssertEqual(notifier.phases, [.settleLying, .captureAverageOne])
    }

    func testGuidedFlowKeepsCountdownAndOrderDeterministic() {
        let controller = GuidedFlowController()
        _ = controller.start()

        let state1 = controller.currentState()
        XCTAssertEqual(state1.currentStep.phase, .settleLying)

        _ = controller.advance()
        let state2 = controller.currentState()
        XCTAssertEqual(state2.currentStep.phase, .captureAverageOne)
        XCTAssertEqual(state2.countdownRemaining, GuidedFlowStep.from(phase: .captureAverageOne).durationSeconds)
    }
}
