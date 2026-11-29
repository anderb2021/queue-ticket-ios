import SwiftUI

enum QueueTicket {
    static func label(jobsAhead: Int) -> String {
        jobsAhead == 0 ? "Next in line" : "Position " + String(jobsAhead + 1)
    }
}

@main
struct QueueTicketApp: App {
    @State private var jobsAhead = 0
    var body: some Scene {
        WindowGroup {
            VStack {
                Text(QueueTicket.label(jobsAhead: jobsAhead))
                Stepper("Jobs ahead: " + String(jobsAhead), value: $jobsAhead, in: 0...99)
            }.padding()
        }
    }
}
