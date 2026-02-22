import XCTest
@testable import RecoveryHRWatch

final class DryRunProtocolEngineTests: XCTestCase {
    func testEngineStartsAtSettleLying() {
        let engine = DryRunProtocolEngine()
        XCTAssertEqual(engine.currentPhase, .settleLying)
        XCTAssertFalse(engine.isComplete)
    }

    func testEngineAdvancesThroughExpectedOrder() {
        let engine = DryRunProtocolEngine()
        let expected: [RecoveryPhase] = [
            .captureAverageOne,
            .standAndRise,
            .postPeakDrop,
            .settleStanding,
            .captureAverageFour,
            .complete
        ]

        for phase in expected {
            let snapshot = engine.advance()
            XCTAssertEqual(snapshot.phase, phase)
        }

        XCTAssertTrue(engine.isComplete)
    }

    func testSessionGateAllowsOnlyReadyState() {
        let gate = SessionEntryGateView()

        XCTAssertTrue(gate.canStartSession(permissionState: .ready))
        XCTAssertFalse(gate.canStartSession(permissionState: .denied))
        XCTAssertFalse(gate.canStartSession(permissionState: .restricted))
        XCTAssertFalse(gate.canStartSession(permissionState: .requesting))
        XCTAssertFalse(gate.canStartSession(permissionState: .unknown))
    }

    func testProtocolViewReflectsEngineProgression() {
        let engine = DryRunProtocolEngine()
        let view = DryRunProtocolView(engine: engine)

        let initial = view.render()
        XCTAssertEqual(initial.currentPhase, .settleLying)

        let advanced = view.advance()
        XCTAssertEqual(advanced.currentPhase, .captureAverageOne)
    }
}
