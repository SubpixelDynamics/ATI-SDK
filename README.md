# ATI 3D Rage Pro SDK 4.1

Private build dependency for applications that load ATI 3D CIF at runtime.
The include directory contains the original ati3dcif.h revision 2.41.
The import library, drivers, sample applications and assets are excluded.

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

Pushes to main and manual runs check the contents of include and notices
against files.sha256. The workflow does not upload artifacts.

## Source

The header and [license notice](notices/LICENSE.TXT) are byte copies from
the ATI 3D Rage Pro SDK 4.1 distribution. Keep this repository private.
