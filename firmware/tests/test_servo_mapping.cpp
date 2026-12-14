#include "../robot_arm/servo_mapping.h"
#include "../robot_arm/trajectory_data.h"
#include <cassert>
#include <iostream>

template <size_t N>
void verify(const int16_t (&table)[N][4]) {
    for (size_t i=0; i<N; ++i)
        for (unsigned j=0; j<4; ++j) {
            uint16_t pulse = 0;
            assert(angleToPulse(j, readAngle(table,i,j), pulse));
            assert(pulse >= 90 && pulse <= 600);
        }
}

int main() {
    uint16_t pulse;
    assert(angleToPulse(0,9000,pulse) && pulse==100);
    assert(angleToPulse(0,-9000,pulse) && pulse==590);
    assert(angleToPulse(1,0,pulse) && pulse==355);
    assert(angleToPulse(3,18000,pulse) && pulse==580);
    assert(!angleToPulse(3,-1,pulse));
    assert(!angleToPulse(1,9001,pulse));
    assert(!angleToPulse(4,0,pulse));
    static_assert(pointCount(trajectory1)==51,"Segment 1 count");
    static_assert(pointCount(trajectory2)==31,"Segment 2 count");
    static_assert(pointCount(trajectory3)==31,"Segment 3 count");
    assert(readAngle(trajectory3,11,3)==12865);
    verify(trajectory1); verify(trajectory2); verify(trajectory3);
    std::cout << "Servo mapping passed: 113 points, 452 joint commands.\n";
}
