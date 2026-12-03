#include "BinaryFormat.h"
#include "Sound.h"

int countOverloadCallsWhenSavingWithFormatHeader(Sound& sound)
{
    packingOverloadCalls = 0;
    Miro::toJSONString(sound);
    return packingOverloadCalls;
}
