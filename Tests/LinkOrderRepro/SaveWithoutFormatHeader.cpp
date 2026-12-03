#include "Sound.h"

#include <string>

std::string saveWithoutFormatHeader(Sound& sound)
{
    return Miro::toJSONString(sound);
}
