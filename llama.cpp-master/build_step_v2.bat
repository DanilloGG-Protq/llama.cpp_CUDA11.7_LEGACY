@echo off  
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64  
if exist build rd /s /q build  
mkdir build  
python -m cmake -S . -B build -G Ninja -DGGML_CUDA=ON -DCMAKE_CUDA_COMPILER="C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.7\bin\nvcc.exe" -DCMAKE_CUDA_FLAGS="-allow-unsupported-compiler" 
