#pragma once

#include <Miro/Reflect.h>

#include <vector>

// Stands in for a format's packing overload: it counts its calls and then
// does what Miro does anyway.
inline int packingOverloadCalls = 0;

namespace Miro
{

inline void reflectValue(Reflector& ref, std::vector<float>& values)
{
    ++packingOverloadCalls;
    Detail::reflectValue(ref, values);
}

} // namespace Miro
