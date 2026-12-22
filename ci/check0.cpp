#include <windows.h>
#include <ati3dcif.h>
extern "C" __declspec(dllexport) void *probe0() { return (void *)&ATI3DCIF_Init; }
