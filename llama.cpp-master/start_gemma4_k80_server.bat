@echo off
setlocal

set ROOT_DIR=%~dp0
set BIN_DIR=%ROOT_DIR%build\bin
if "%LLAMA_CUDA_ROOT%"=="" (
    if exist "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.4\bin" (
        set LLAMA_CUDA_ROOT=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.4
    ) else (
        set LLAMA_CUDA_ROOT=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.7
    )
)
set MODEL_PATH=E:\AI-Server\text-generation-webui-3.15 - db2\user_data\models\gemma-4-26B-A4B-it-F16.gguf

if not exist "%BIN_DIR%\llama-server.exe" (
    echo llama-server.exe was not found:
    echo   "%BIN_DIR%\llama-server.exe"
    echo Build llama.cpp first, then run this script again.
    exit /b 1
)

if not exist "%MODEL_PATH%" (
    echo Model file was not found:
    echo   "%MODEL_PATH%"
    exit /b 1
)

if exist "%LLAMA_CUDA_ROOT%\bin" (
    set PATH=%BIN_DIR%;%LLAMA_CUDA_ROOT%\bin;%PATH%
) else (
    set PATH=%BIN_DIR%;%PATH%
)

if "%LLAMA_HOST%"=="" set LLAMA_HOST=0.0.0.0
if "%LLAMA_PORT%"=="" set LLAMA_PORT=8080
if "%LLAMA_CTX%"=="" set LLAMA_CTX=40960
if "%LLAMA_BATCH%"=="" set LLAMA_BATCH=2048
if "%LLAMA_UBATCH%"=="" set LLAMA_UBATCH=128
if "%LLAMA_GPU_LAYERS%"=="" set LLAMA_GPU_LAYERS=24
if "%LLAMA_SPLIT_MODE%"=="" set LLAMA_SPLIT_MODE=layer
if "%LLAMA_TENSOR_SPLIT%"=="" set LLAMA_TENSOR_SPLIT=1,1,1,1
if "%LLAMA_THREADS%"=="" set LLAMA_THREADS=8
if "%LLAMA_PARALLEL%"=="" set LLAMA_PARALLEL=1
if "%LLAMA_MAX_TOKENS%"=="" set LLAMA_MAX_TOKENS=8192

echo Starting llama.cpp server
echo   Model: "%MODEL_PATH%"
echo   URL:   http://%LLAMA_HOST%:%LLAMA_PORT%
echo   Context: %LLAMA_CTX%
echo   Max output: %LLAMA_MAX_TOKENS%
echo   Slots:   %LLAMA_PARALLEL%
echo   GPU layers: %LLAMA_GPU_LAYERS%
echo.

"%BIN_DIR%\llama-server.exe" ^
    --model "%MODEL_PATH%" ^
    --alias gemma-4-26b-a4b-it-f16 ^
    --host %LLAMA_HOST% ^
    --port %LLAMA_PORT% ^
    --ctx-size %LLAMA_CTX% ^
    --predict %LLAMA_MAX_TOKENS% ^
    --batch-size %LLAMA_BATCH% ^
    --ubatch-size %LLAMA_UBATCH% ^
    --threads %LLAMA_THREADS% ^
    --parallel %LLAMA_PARALLEL% ^
    --gpu-layers %LLAMA_GPU_LAYERS% ^
    --split-mode %LLAMA_SPLIT_MODE% ^
    --tensor-split %LLAMA_TENSOR_SPLIT% ^
    --cache-type-k f16 ^
    --cache-type-v f16 ^
    --no-kv-offload ^
    --flash-attn off ^
    --cont-batching ^
    --jinja
