@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64
set PATH=C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x64;%PATH%
C:\Users\1202\AppData\Roaming\Python\Python314\Scripts\cmake.exe -G "Visual Studio 17 2022" -A x64 -B build_vs -DGGML_CUDA=ON