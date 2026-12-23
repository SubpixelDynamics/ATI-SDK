#include <windows.h>
#include <GL/gl.h>
#include <glATI.h>
#include <wglATI.h>

extern "C" __declspec(dllexport) BOOL probeExtensions() {
    PFNGLACTIVETEXTUREARBPROC texture =
        (PFNGLACTIVETEXTUREARBPROC)wglGetProcAddress("glActiveTextureARB");
    PFNWGLGETEXTENSIONSSTRINGARBPROC extensions =
        (PFNWGLGETEXTENSIONSSTRINGARBPROC)wglGetProcAddress("wglGetExtensionsStringARB");
    return texture != NULL && extensions != NULL;
}
