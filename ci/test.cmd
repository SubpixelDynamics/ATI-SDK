@echo off
setlocal
pushd "%~dp0.." || exit /b 1
call "..\VC6-SP6\activate.cmd" || goto fail
if not exist build mkdir build
echo Checking cif/2.28
cl /nologo /LD /ML /O2 /DWIN32  /I"include/cif/2.28" ci\check0.cpp /Fo"build\check0.obj" /Fe"build\check0.dll" "lib/cif/2.28/win32/ati3dcif.lib" /link /machine:I386 || goto fail
cl /nologo /LD /ML /O2 /DWIN32 /Iinclude\cif\2.6 ci\cif-early.cpp /Fobuild\early.obj /Febuild\early.dll lib\cif\2.6\win32\ati3dcif.lib /link /machine:I386 || goto fail
for %%V in (2.11 unreal-0.82) do (
    cl /nologo /ML /c /DWIN32 /Iinclude\cif\%%V /Fobuild\%%V.obj ci\cif-early.cpp || goto fail
)
cl /nologo /c /ML /O2 /DWIN32 /Iinclude\opengl\gpg2 ci\ati-gl.cpp /Fobuild\ati-gl.obj || goto fail
if exist "..\OpenGL-SDK\lib\opengl\1.1\win32\opengl32.lib" (
    link /nologo /dll /machine:I386 /out:build\ati-gl.dll build\ati-gl.obj "..\OpenGL-SDK\lib\opengl\1.1\win32\opengl32.lib" || goto fail
)
popd
exit /b 0
:fail
popd
exit /b 1
