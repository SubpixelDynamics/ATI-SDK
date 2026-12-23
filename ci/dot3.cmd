@echo off
setlocal
pushd "%~dp0.." || exit /b 1
call "..\VC6-SP6\activate.cmd" || goto fail
set "SRC=reference\opengl\gpg2"
set "GL=..\OpenGL-SDK\lib\opengl\1.1\win32"
set "GLH=..\NVIDIA-SDK\include\nvsdk\5.1\common\glh"
set "GLUT=..\NVIDIA-SDK\lib\nvsdk\5.1\win32\release\opengl"
if not exist build\dot3 mkdir build\dot3
rem Missing from the chapter. No declarations needed for this build.
type nul > build\dot3\Extension.h || goto fail
cl /nologo /GX /O2 /DWIN32 /DNDEBUG /Ibuild\dot3 /Iinclude\opengl\gpg2 /I%SRC%\Include /I%SRC%\POFViewer /I%GLH% /I%GLH%\GL ^
 %SRC%\RadeonDot3Bump3DLight\BumpObject.cpp %SRC%\src\character.cpp %SRC%\src\GLErr.cpp %SRC%\src\GLTexture.cpp ^
 %SRC%\POFViewer\pof.cpp %SRC%\POFViewer\pofObject.cpp %SRC%\POFViewer\pofRead.cpp %SRC%\RadeonDot3Bump3DLight\RadeonDot3Bump3DLight.cpp ^
 /Fobuild\dot3\ /Febuild\dot3\dot3.exe %GL%\opengl32.lib %GL%\glu32.lib %GLUT%\glut32.lib user32.lib gdi32.lib ^
 /link /nodefaultlib:glut32.lib /nodefaultlib:opengl32.lib /nodefaultlib:glu32.lib || goto fail
popd
exit /b 0
:fail
popd
exit /b 1
