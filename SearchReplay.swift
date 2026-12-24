// Run with: swift SearchReplay.swift
// A deterministic check for a search screen. No network, clocks or sleeps.
// Three searches start before any reply arrives. The user repeats the first
// query, so comparing strings alone cannot distinguish an old reply from a new one.

struct Request: Equatable {
    let id: Int
    let query: String
}

enum State: Equatable {
    case loading, results(Int), failed
}

struct Search {
    let current: Request
    let accepts: (Request, Request) -> Bool
    var state = State.loading

    mutating func receive(_ request: Request, _ reply: State) {
        guard accepts(request, current) else { return }
        state = reply
    }
}

let requests = ["tea", "toast", "tea"].enumerated().map {
    Request(id: $0.offset, query: $0.element)
}

// The oracle depends on which events have happened, independent of the
// production guard. Check every prefix so a transient stale update fails too.
func evaluate(_ accepts: @escaping (Request, Request) -> Bool) -> Int {
    var failures = 0
    for first in 0..<3 {
        for second in 0..<3 where first != second {
            let order = [first, second, 3 - first - second]
            for mask in 0..<8 {
                let replies: [State] = (0..<3).map {
                    (mask & (1 << $0)) == 0 ? .results($0) : .failed
                }
                var search = Search(current: requests[2], accepts: accepts)
                var seen = Set<Int>()
                for index in order {
                    seen.insert(index)
                    let incoming = requests[index]
                    search.receive(incoming, replies[index])
                    let expected: State = seen.contains(2) ? replies[2] : .loading
                    if search.state != expected {
                        failures += 1
                        break
                    }
                }
            }
        }
    }
    return failures
}

// Two deliberately flawed policies act as controls for the evaluation.
let unguarded = evaluate { _, _ in true }
let queryOnly = evaluate { $0.query == $1.query }
let byID = evaluate { $0.id == $1.id }
print("Failing schedules out of 48 per policy")
print("No guard: \(unguarded), query: \(queryOnly), request ID: \(byID)")
precondition(unguarded > 0 && queryOnly > 0 && byID == 0)
