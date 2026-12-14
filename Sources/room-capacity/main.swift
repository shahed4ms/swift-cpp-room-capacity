import CapacityCore
import Foundation

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data((message + "\n").utf8))
    exit(1)
}

let arguments = Array(CommandLine.arguments.dropFirst())
guard arguments.count == 1 else {
    fail("Usage: room-capacity START_END_FILE")
}

let input: String
do {
    input = try String(contentsOfFile: arguments[0], encoding: .utf8)
} catch {
    fail("Cannot read booking file: \(error.localizedDescription)")
}

var bookings: [Booking] = []
for (index, line) in input.split(omittingEmptySubsequences: false, whereSeparator: \.isNewline).enumerated() {
    let fields = line.split(whereSeparator: \.isWhitespace)
    if fields.isEmpty { continue }
    guard fields.count == 2, let start = Int64(fields[0]),
          let end = Int64(fields[1]), start < end else {
        fail("Line \(index + 1): expected two integer minutes with start < end.")
    }
    bookings.append(Booking(start: start, end: end))
}

let peak = bookings.withUnsafeBufferPointer { peak_rooms($0.baseAddress, $0.count) }
guard peak >= 0 else { fail("Could not calculate room capacity.") }
print("Minimum rooms: \(peak)")
