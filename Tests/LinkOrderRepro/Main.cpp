#include "Sound.h"

#include <cstdio>
#include <string>

std::string saveWithoutFormatHeader(Sound& sound);
int countOverloadCallsWhenSavingWithFormatHeader(Sound& sound);

int main()
{
    auto sound = Sound {};
    saveWithoutFormatHeader(sound);

    std::printf(
        "the file that includes BinaryFormat.h reached the overload %d time(s)\n",
        countOverloadCallsWhenSavingWithFormatHeader(sound));
}
