#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <injector/injector.hpp>

void ApplyAudioFixes()
{
    injector::WriteMemory<uint8_t>(0x0040904b, 0x75, true);
    injector::WriteMemory<uint8_t>(0x0040904c, 0x43, true);
    uint8_t bytes[] = { 0x8B, 0x44, 0x24, 0x10 };
    injector::WriteMemoryRaw(0x00409090, bytes, sizeof(bytes), true);
    injector::WriteMemory<uint8_t>(0x0040b59c, 0x75, true);
    injector::WriteMemory<uint8_t>(0x0040b59d, 0x41, true);
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID lpReserved)
{
    if (reason == DLL_PROCESS_ATTACH)
    {
        ApplyAudioFixes();
    }
    return TRUE;
}
