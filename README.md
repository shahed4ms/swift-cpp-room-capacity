# Room Capacity Planner

Calculate the minimum number of interchangeable rooms needed for a set of bookings. Each line contains a start and end in integer minutes using a common time origin.

Swift handles the command line and input validation. A C++17 sweep-line algorithm computes peak occupancy through a small C-compatible interface. Bookings use half-open intervals, so an arrival can reuse a room when another booking ends. The algorithm takes O(n log n) time and O(n) storage.

## Run

Requires Swift 5.9 or later and a C++17 toolchain.

```sh
swift run room-capacity examples/bookings.txt
```

The synthetic example contains three bookings and prints `Minimum rooms: 2`.

## Tests

```sh
sh tests/smoke.sh
```

The smoke tests cover overlapping bookings, simultaneous checkout and check-in, empty input, and rejection of a reversed interval.

## Limitations

The planner counts rooms without assigning individual bookings. It assumes identical rooms and no cleanup gap between reservations.

## Résumé bullet

Built a Swift CLI backed by a C++17 sweep-line algorithm that computes room capacity from booking intervals, with integration checks for overlaps, shared endpoints, empty input, and invalid intervals.
