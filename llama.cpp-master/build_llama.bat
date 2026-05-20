@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64
set PATH=C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x64;%PATH%
set NVCC_APPEND_FLAGS=-allow-unsupported-compiler
set CUDAHOSTCXXFLAGS=-allow-unsupported-compiler
set CUDA_NVCC_FLAGS=-allow-unsupported-compiler
set NVCC_FLAGS=-allow-unsupported-compiler
C:\Users\1202\AppData\Roaming\Python\Python314\Scripts\cmake.exe -G Ninja -B build -DGGML_CUDA=ON -DCMAKE_CUDA_FLAGS="-allow-unsupported-compiler" -DCMAKE_C_COMPILER="C:/Program Files (x86)/Microsoft Visual Studio/2022/BuildTools/VC/Tools/MSVC/14.44.35207/bin/Hostx64/x64/cl.exe" -DCMAKE_CXX_COMPILER="C:/Program Files (x86)/Microsoft Visual Studio/2022/BuildTools/VC/Tools/MSVC/14.44.35207/bin/Hostx64/x64/cl.exe" -DCMAKE_CUDA_COMPILER="C:/Program Files/NVIDIA GPU Computing Toolkit/CUDA/v11.7/bin/nvcc.exe"