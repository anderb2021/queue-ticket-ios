import XCTest
@testable import QueueTicket

final class HostedTests: XCTestCase {
    func testEmptyQueueIsNextInLine() {
        XCTAssertEqual(QueueTicket.label(jobsAhead: 0), "Next in line")
    }

    func testTwoJobsAheadMeansThirdPosition() {
        XCTAssertEqual(QueueTicket.label(jobsAhead: 2), "Position 3")
    }
}
