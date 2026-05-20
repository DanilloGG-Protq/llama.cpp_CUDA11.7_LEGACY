@echo off
if exist build_patched rmdir /s /q build_patched

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64
set PATH=%CD%\msvc_hijack;%CD%\nvcc_wrapper;%PATH%;C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x64;%PATH%

C:\Users\1202\AppData\Roaming\Python\Python314\Scripts\cmake.exe -G Ninja -B build_patched -DGGML_CUDA=ON -DCMAKE_CXX_FLAGS="-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH" -DCMAKE_CUDA_FLAGS="-allow-unsupported-compiler -D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"

ninja -C build_patched