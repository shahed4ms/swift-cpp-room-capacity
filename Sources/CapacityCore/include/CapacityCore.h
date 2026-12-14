#ifndef CAPACITY_CORE_H
#define CAPACITY_CORE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    int64_t start;
    int64_t end;
} Booking;

// Returns -1 for invalid input or an allocation failure.
int64_t peak_rooms(const Booking *bookings, size_t count);

#ifdef __cplusplus
}
#endif
#endif
