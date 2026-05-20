@echo off
setlocal

set ROOT_DIR=%~dp0
set PYTHON_EXE=py -3.14
set HF_MODEL_DIR=C:\Users\1202\.cache\huggingface\hub\models--google--gemma-4-26B-A4B-it\snapshots\462a98a12e28e2cbcfccaf78fe41e3e50235e6ae
set OUT_DIR=E:\AI-Server\text-generation-webui-3.15 - db2\user_data\models
set OUT_FILE=%OUT_DIR%\gemma-4-26B-A4B-it-F16.gguf
set OUT_TYPE=f16
set TOKENIZER_CONFIG=%HF_MODEL_DIR%\tokenizer_config.json
set TOKENIZER_CONFIG_BAK=%HF_MODEL_DIR%\tokenizer_config.json.llamacpp-bak

if not exist "%HF_MODEL_DIR%\config.json" (
    echo Hugging Face model snapshot was not found:
    echo   "%HF_MODEL_DIR%"
    exit /b 1
)

if not exist "%HF_MODEL_DIR%\model.safetensors.index.json" (
    echo Safetensors index was not found:
    echo   "%HF_MODEL_DIR%\model.safetensors.index.json"
    echo Convert the full snapshot directory, not a single .safetensors shard.
    exit /b 1
)

if not exist "%OUT_DIR%" (
    echo Output directory was not found:
    echo   "%OUT_DIR%"
    exit /b 1
)

echo Converting Hugging Face Safetensors snapshot to GGUF
echo   Source: "%HF_MODEL_DIR%"
echo   Output: "%OUT_FILE%"
echo   Type:   %OUT_TYPE%
echo.
echo If this fails with missing Python modules, run:
echo   %PYTHON_EXE% -m pip install -r requirements.txt
echo.

if not exist "%TOKENIZER_CONFIG_BAK%" copy "%TOKENIZER_CONFIG%" "%TOKENIZER_CONFIG_BAK%" >nul

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$tokPath = '%TOKENIZER_CONFIG%';" ^
    "$tok = Get-Content -LiteralPath $tokPath -Raw | ConvertFrom-Json;" ^
    "if ($tok.extra_special_tokens -is [array]) { $tok.extra_special_tokens = [pscustomobject]@{ video_token = '<|video|>' } };" ^
    "$json = $tok | ConvertTo-Json -Depth 100;" ^
    "[System.IO.File]::WriteAllText($tokPath, $json, [System.Text.UTF8Encoding]::new($false))"

if errorlevel 1 exit /b 1

cd /d "%ROOT_DIR%"
%PYTHON_EXE% "%ROOT_DIR%convert_hf_to_gguf.py" ^
    "%HF_MODEL_DIR%" ^
    --outfile "%OUT_FILE%" ^
    --outtype %OUT_TYPE% ^
    --model-name gemma-4-26B-A4B-it ^
    --verbose

set CONVERT_EXIT=%ERRORLEVEL%

if exist "%TOKENIZER_CONFIG_BAK%" copy /y "%TOKENIZER_CONFIG_BAK%" "%TOKENIZER_CONFIG%" >nul

if not "%CONVERT_EXIT%"=="0" exit /b %CONVERT_EXIT%

echo.
echo Conversion complete:
echo   "%OUT_FILE%"
