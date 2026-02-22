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

    func testGuidedCompletionTransitionsToResultsRoute() {
        let route = GuidedSessionRoute()
        let coordinator = AppCoordinator()
        let fixture = MetricFixtureCatalog.validSession()
        let output = SessionMetricEngine().compute(samples: fixture.samples, context: fixture.context)
        let completedAt = Date(timeIntervalSince1970: 100_000)

        let results = route.completeSession(
            output: output,
            completedAt: completedAt,
            coordinator: coordinator
        )

        XCTAssertEqual(results.statusText, "Complete")
        XCTAssertEqual(results.metricRows.map(\.label), ["HR 1", "HR 2", "HR 3", "HR 4"])
        guard case .results(let payload) = coordinator.route else {
            XCTFail("Expected coordinator to route to results after completion")
            return
        }
        XCTAssertEqual(payload.timestamp, completedAt)
    }

    func testGuidedRouteCanHandoffInterruptedSessionToRecoveryPrompt() {
        let route = GuidedSessionRoute()
        let controller = GuidedFlowController()
        let coordinator = AppCoordinator()

        _ = controller.start()
        _ = controller.advance()
        _ = controller.tick(seconds: 15)

        let prompt = route.presentRecoveryPrompt(controller: controller, coordinator: coordinator)

        XCTAssertEqual(prompt.availability, .resumeOrRestart)
        XCTAssertEqual(prompt.actions.map(\.choice), [.resume, .restart])
        guard case .recovery(let snapshot) = coordinator.route else {
            XCTFail("Expected recovery route after interruption handoff")
            return
        }
        XCTAssertEqual(snapshot.phase, .captureAverageOne)
        XCTAssertEqual(snapshot.countdownRemaining, 105)
    }

    func testFirstRunExplanationCanContinueIntoGuidedRouteStart() {
        let home = HomeView()
        let firstRunStore = InMemoryFirstRunExperienceStore()
        let coordinator = AppCoordinator()
        let route = GuidedSessionRoute()
        let controller = GuidedFlowController()
        let notifier = CapturingHapticNotifier()
        let feedback = TransitionFeedbackCoordinator(notifier: notifier)

        let startResult = home.startTapped(using: coordinator, firstRunStore: firstRunStore)
        guard case .showedFirstRunExplanation = startResult else {
            return XCTFail("Expected first-run explanation before guided start")
        }

        FirstRunExplanationRoute().continueToGuidedSession(coordinator: coordinator, firstRunStore: firstRunStore)
        let guidedModel = route.startIfAllowed(permissionState: .ready, controller: controller, feedback: feedback)

        XCTAssertTrue(firstRunStore.hasSeenFirstRunExplanation())
        XCTAssertEqual(coordinator.route, .guidedSession)
        XCTAssertNotNil(guidedModel)
        XCTAssertEqual(guidedModel?.countdown, "1:00 left")
        XCTAssertEqual(notifier.phases, [.settleLying])
    }
}
