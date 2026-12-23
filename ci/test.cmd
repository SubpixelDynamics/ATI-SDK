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
popd
exit /b 0
:fail
popd
exit /b 1
