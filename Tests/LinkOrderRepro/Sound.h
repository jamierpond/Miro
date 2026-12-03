#pragma once

#include <Miro/Reflect.h>

#include <vector>

// The type being saved. It includes no format header.
struct Sound
{
    MIRO_REFLECT(samples)

    std::vector<float> samples {1.0f, 2.0f};
};
