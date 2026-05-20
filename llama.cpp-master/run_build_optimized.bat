@echo off
setlocal

set CUDA_VERSION=%~1
if "%CUDA_VERSION%"=="" set CUDA_VERSION=11.7

set CUDA_ROOT=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v%CUDA_VERSION%
set CUDA_NVCC=%CUDA_ROOT%\bin\nvcc.exe

if not exist "%CUDA_NVCC%" (
    echo CUDA Toolkit v%CUDA_VERSION% was not found:
    echo   "%CUDA_NVCC%"
    echo.
    echo This K80 server has a 475.14 driver that reports CUDA 11.7 support.
    echo Install CUDA Toolkit 11.7, then run this script again.
    echo To test another installed toolkit explicitly, run:
    echo   %~nx0 11.7
    exit /b 1
)

call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64
set CUDA_PATH=%CUDA_ROOT%
set PATH=%CUDA_ROOT%\bin;C:\Program Files (x86)\Windows Kits\10\bin\10.0.26100.0\x64;%PATH%

set CMAKE_EXE=C:\Users\1202\AppData\Roaming\Python\Python314\Scripts\cmake.exe

:: Clean up previous build directory
if exist build rmdir /s /q build

:: Configure with optimized CUDA architecture for Tesla K80 (sm_37)
:: Disable newer CUDA paths that are not useful on Kepler-era K80 hardware.
"%CMAKE_EXE%" -G Ninja -B build ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DGGML_CUDA=ON ^
    -DGGML_NATIVE=OFF ^
    -DGGML_CUDA_FA=OFF ^
    -DGGML_CUDA_GRAPHS=OFF ^
    -DGGML_CUDA_NO_VMM=ON ^
    -DGGML_CUDA_NCCL=OFF ^
    -DCMAKE_CUDA_ARCHITECTURES=37 ^
    -DCMAKE_CUDA_FLAGS="-allow-unsupported-compiler -D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH" ^
    -DCMAKE_C_COMPILER="C:/Program Files (x86)/Microsoft Visual Studio/2022/BuildTools/VC/Tools/MSVC/14.44.35207/bin/Hostx64/x64/cl.exe" ^
    -DCMAKE_CXX_COMPILER="C:/Program Files (x86)/Microsoft Visual Studio/2022/BuildTools/VC/Tools/MSVC/14.44.35207/bin/Hostx64/x64/cl.exe" ^
    -DCMAKE_CUDA_COMPILER="%CUDA_NVCC%" ^
    -DCMAKE_C_FLAGS="-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH" ^
    -DCMAKE_CXX_FLAGS="-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"

if errorlevel 1 exit /b 1

:: Build
"%CMAKE_EXE%" --build build --config Release -j 2
