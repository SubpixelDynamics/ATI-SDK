# ATI graphics development files

## ATI 3D Rage Pro SDK 4.1

Private build dependency for applications that load ATI 3D CIF at runtime.
The include directory contains the original ati3dcif.h revision 2.41.
The 4.1 import library, drivers, sample applications and assets are excluded.

## Use with CIFCore

Set CIFSDK to the absolute path of the include directory. From the root
of this checkout in Windows Command Prompt, run

```bat
python ci\verify.py
set "CIFSDK=%CD%\include"
```

Run the application build from the same command prompt. In GitHub Actions,
check out a reviewed commit with a read-only deploy key. Keep the header
out of application release archives.

## Verification

Pushes to main and manual runs check the contents of include, lib and notices
against files.sha256. The workflow does not upload artifacts.

## Source

The header and [license notice](notices/LICENSE.TXT) are byte copies from
the ATI 3D Rage Pro SDK 4.1 distribution. Keep this repository private.

## Earlier CIF interface

The 1997 BRender ATI driver includes revision 2.28 and its import library. Use `include/cif/2.28` with `lib/cif/2.28/win32`. Run `ci/test.cmd` with VC6-SP6 alongside this checkout to link the ATI3DCIF_Init probe. The default include path remains at 2.41.

- [4e319d61ee.zip](https://github.com/foone/BRender-1997/tree/4e319d61ee474cc5536ef52fe254c2d327d5ea98) SHA-256 `8c856f75646156b3ef8e8b9c3e7f7a73b68481b87e7ecf9a0c22cf5c2af6aa43`

## Early ATI CIF headers

[WIPESRC.7z](https://archive.org/details/wipeout-source-code) (SHA-1 df17aaf13e5fad0c659ce05c88e95b950945f3f9) contains the paired 2.6 header and import library in WIPESRC/WIN95/TEMOP/INC and LIB. The 2.11 header is from WIPESRC/WIN95. The [Unreal archive](https://archive.org/details/unreal-src-part1) supplies the unversioned header from v0.82. That label identifies the game build. The v0.83, v0.84a, v0.86x and v0.867 copies match it.

Run ci/test.cmd in a VC6 environment. Only 2.6 has a matching library here.

## ATI OpenGL extensions for Rage 128 and Radeon

[include/opengl/gpg2](include/opengl/gpg2/) contains the original glATI.h and wglATI.h from SourceCode/05 Graphics Display/03 Ginsburg/Include on the [Game Programming Gems 2 disc](https://archive.org/details/game-programming-gems-2-disk-iso). The ISO timestamps are October 2 and September 18, 2000 respectively. The label identifies the source collection. The December 2000 Radeon SDK distribution remains unverified.

[The Radeon DOT3 sample](reference/opengl/gpg2/) preserves Ginsburg's source, VC6 project, resource script and readme from the same chapter. Its two ATI headers live under include/opengl/gpg2. The compiled demo, IDE state, icon, models and textures are excluded.

Run [ci/dot3.cmd](ci/dot3.cmd) with sibling VC6-SP6, OpenGL-SDK and NVIDIA-SDK checkouts for a Win32 compile and link check. It uses OpenGL 1.1, GLU and the GLUT files from NVSDK 5.1. The chapter lacks Extension.h, so the script generates an empty build-only header. It skips Windows resources and does not run the sample.

Include windows.h and GL/gl.h before these headers. The vendor notes distinguish Rage 128 and Radeon support by extension. Query support on the current driver before calling extension functions. The VC6 probe links against opengl32.lib when the sibling OpenGL-SDK checkout is present and always checks types for GL_ARB_multitexture and WGL_ARB_extensions_string. It does not run a graphics context.

GameProgrammingGems2.iso SHA-256 329b43160d326b9251043fdb1fea054723828e6cc8e81fb7108a60512b165ebf

## ATI RAVE SDK for Macintosh

[Headers](include/rave/1998-10/) · [PowerPC libraries](lib/rave/1998-10/mac-ppc/) · [Notes and sample source](reference/rave/1998-10/)

Apple's [Fall 1998 Developer Connection Game Toolkit](https://discmaster.textfiles.com/browse/31920/Disc.iso/SDKs/Third%20Party%20SDKs/ATI%20RAVE%20SDK) includes the ATI RAVE SDK. The folder date follows the October 6, 1998 revision in the README. QuickDraw 3D 1.5.4 is the bundled dependency. ATI's technical note discusses Rage II and Rage Pro. This is a classic Mac OS API.

Use the common RAVE headers with the matching sample subdirectory. Strip Test and Sprite share one ATIRave.h, while BoxTex has a distinct variant. The four MacBinary files preserve the original names, PowerPC code and resource forks. Decode them on a fork-aware filesystem before use. The verifier checks hashes, header CRCs, fork bounds and PEF architecture. No Macintosh build or hardware run has been performed.

The reference tree contains the selected source files and developer documents. Project files, images, sample binaries and resource files are excluded. The staged sources are references and require the original sample layout and Macintosh development tools to build.
