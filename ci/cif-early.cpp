#include <windows.h>
#include <ati3dcif.h>
extern "C" __declspec(dllexport) void *p0() { return (void *)&ATI3DCIF_ContextCreate; }
extern "C" __declspec(dllexport) void *p1() { return (void *)&ATI3DCIF_ContextDestroy; }
extern "C" __declspec(dllexport) void *p2() { return (void *)&ATI3DCIF_ContextSetState; }
extern "C" __declspec(dllexport) void *p3() { return (void *)&ATI3DCIF_GetInfo; }
extern "C" __declspec(dllexport) void *p4() { return (void *)&ATI3DCIF_Init; }
extern "C" __declspec(dllexport) void *p5() { return (void *)&ATI3DCIF_RenderBegin; }
extern "C" __declspec(dllexport) void *p6() { return (void *)&ATI3DCIF_RenderEnd; }
extern "C" __declspec(dllexport) void *p7() { return (void *)&ATI3DCIF_RenderPrimList; }
extern "C" __declspec(dllexport) void *p8() { return (void *)&ATI3DCIF_RenderPrimStrip; }
extern "C" __declspec(dllexport) void *p9() { return (void *)&ATI3DCIF_RenderSwitch; }
extern "C" __declspec(dllexport) void *p10() { return (void *)&ATI3DCIF_Term; }
extern "C" __declspec(dllexport) void *p11() { return (void *)&ATI3DCIF_TextureReg; }
extern "C" __declspec(dllexport) void *p12() { return (void *)&ATI3DCIF_TextureUnreg; }
