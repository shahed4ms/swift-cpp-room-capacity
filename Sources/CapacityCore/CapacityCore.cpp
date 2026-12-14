#include "CapacityCore.h"

#include <algorithm>
#include <utility>
#include <vector>

int64_t peak_rooms(const Booking *bookings, size_t count) {
    if (!bookings && count != 0) return -1;

    try {
        std::vector<std::pair<int64_t, int>> events;
        if (count > events.max_size() / 2) return -1;
        events.reserve(count * 2);

        for (size_t i = 0; i < count; ++i) {
            if (bookings[i].start >= bookings[i].end) return -1;
            events.emplace_back(bookings[i].start, 1);
            events.emplace_back(bookings[i].end, -1);
        }

        // At equal times, process endings before starts so rooms can be reused.
        std::sort(events.begin(), events.end());
        int64_t active = 0;
        int64_t peak = 0;
        for (const auto &event : events) {
            active += event.second;
            peak = std::max(peak, active);
        }
        return peak;
    } catch (...) {
        return -1;
    }
}
