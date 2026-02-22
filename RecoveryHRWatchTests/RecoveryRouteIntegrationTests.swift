import XCTest
@testable import RecoveryHRWatch

private final class RecoveryTestNotifier: HapticNotifying {
    private(set) var phases: [RecoveryPhase] = []

    func notifyTransition(to phase: RecoveryPhase) {
        phases.append(phase)
    }
}

final class RecoveryRouteIntegrationTests: XCTestCase {
    func testGuidedInterruptionPresentsResumeAndRestartChoicesForResumableSnapshot() {
        let controller = GuidedFlowController()
        _ = controller.start()
        _ = controller.advance()
        _ = controller.tick(seconds: 25)
        let coordinator = AppCoordinator()
        let guidedRoute = GuidedSessionRoute()

        let prompt = guidedRoute.presentRecoveryPrompt(controller: controller, coordinator: coordinator)

        guard case .recovery(let snapshot) = coordinator.route else {
            return XCTFail("Expected coordinator to route to recovery prompt")
        }
        XCTAssertEqual(snapshot.phase, .captureAverageOne)
        XCTAssertEqual(snapshot.countdownRemaining, 95)
        XCTAssertEqual(prompt.title, "Session Interrupted")
        XCTAssertEqual(prompt.availability, .resumeOrRestart)
        XCTAssertEqual(prompt.actions.map(\.choice), [.resume, .restart])
        XCTAssertEqual(prompt.actions.map(\.title), ["Resume", "Restart"])
        XCTAssertEqual(prompt.message, "Resume where you stopped or restart from Step 1.")
    }

    func testApplyResumeRestoresGuidedStateAndRoutesBackToGuidedSession() {
        let controller = GuidedFlowController()
        _ = controller.start()
        _ = controller.advance()
        _ = controller.tick(seconds: 30)
        let guidedRoute = GuidedSessionRoute()
        let coordinator = AppCoordinator()
        let snapshot = guidedRoute.interruptionSnapshot(controller: controller)
        let route = RecoveryRoute()

        let model = route.apply(
            choice: .resume,
            snapshot: snapshot,
            controller: controller,
            coordinator: coordinator
        )

        XCTAssertEqual(coordinator.route, .guidedSession)
        XCTAssertNotNil(model)
        XCTAssertEqual(controller.currentState().currentStep.phase, .captureAverageOne)
        XCTAssertEqual(controller.currentState().countdownRemaining, 90)
        XCTAssertEqual(model?.countdown, "1:30 left")
        XCTAssertEqual(model?.phaseSummary, "Step 2 of 7 - HR 1 Average")
    }

    func testApplyResumeEmitsTransitionFeedbackForRestoredPhase() {
        let controller = GuidedFlowController()
        _ = controller.start()
        _ = controller.advance()
        let coordinator = AppCoordinator()
        let snapshot = GuidedSessionRoute().interruptionSnapshot(controller: controller)
        let notifier = RecoveryTestNotifier()
        let feedback = TransitionFeedbackCoordinator(notifier: notifier)

        let model = RecoveryRoute().apply(
            choice: .resume,
            snapshot: snapshot,
            controller: controller,
            coordinator: coordinator,
            feedback: feedback
        )

        XCTAssertNotNil(model)
        XCTAssertEqual(notifier.phases, [.captureAverageOne])
    }

    func testApplyRestartFallsBackForRestartOnlySnapshotAndResetsSession() {
        let controller = GuidedFlowController()
        _ = controller.start()
        _ = controller.advance()
        _ = controller.tick(seconds: 50)
        let coordinator = AppCoordinator()
        let route = RecoveryRoute()
        let completedSnapshot = InterruptionSnapshot(
            phase: .complete,
            stepIndex: 6,
            totalSteps: 7,
            countdownRemaining: 0,
            wasRunning: false,
            wasComplete: true
        )

        let prompt = route.start(snapshot: completedSnapshot, coordinator: coordinator)
        XCTAssertEqual(prompt.availability, .restartOnly)
        XCTAssertEqual(prompt.actions.map(\.choice), [.restart])
        XCTAssertEqual(prompt.message, "Your last session can't resume safely. Restart from Step 1.")
        XCTAssertNil(
            route.apply(
                choice: .resume,
                snapshot: completedSnapshot,
                controller: controller,
                coordinator: coordinator
            )
        )

        let restartModel = route.apply(
            choice: .restart,
            snapshot: completedSnapshot,
            controller: controller,
            coordinator: coordinator
        )

        XCTAssertEqual(coordinator.route, .guidedSession)
        XCTAssertEqual(controller.currentState().currentStep.phase, .settleLying)
        XCTAssertEqual(controller.currentState().countdownRemaining, 60)
        XCTAssertTrue(controller.currentState().isRunning)
        XCTAssertEqual(restartModel?.title, "Step 1")
    }

    func testApplyRestartEmitsTransitionFeedbackForStepOne() {
        let controller = GuidedFlowController()
        _ = controller.start()
        _ = controller.advance()
        let snapshot = InterruptionSnapshot(
            phase: .complete,
            stepIndex: 6,
            totalSteps: 7,
            countdownRemaining: 0,
            wasRunning: false,
            wasComplete: true
        )
        let notifier = RecoveryTestNotifier()
        let feedback = TransitionFeedbackCoordinator(notifier: notifier)

        _ = RecoveryRoute().apply(
            choice: .restart,
            snapshot: snapshot,
            controller: controller,
            coordinator: AppCoordinator(),
            feedback: feedback
        )

        XCTAssertEqual(notifier.phases, [.settleLying])
    }

    func testRecoveryPromptUsesConciseActionTitlesAndMessageLength() {
        let route = RecoveryRoute()
        let prompt = route.render(
            snapshot: InterruptionSnapshot(
                phase: .captureAverageOne,
                stepIndex: 1,
                totalSteps: 7,
                countdownRemaining: 80,
                wasRunning: true,
                wasComplete: false
            )
        )

        XCTAssertEqual(prompt.actions.map(\.title), ["Resume", "Restart"])
        XCTAssertLessThanOrEqual(prompt.message.count, 48)
    }
}
