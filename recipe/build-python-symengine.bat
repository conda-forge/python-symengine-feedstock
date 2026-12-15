set "CMAKE_GENERATOR="
set "CMAKE_GENERATOR_PLATFORM="
set "CMAKE_GENERATOR_TOOLSET="
:: Build in %SRC_DIR% instead of %TEMP%: TEMP is an 8.3 short path on CI
:: (VSSADM~1) and CMake 4 then fails to match the generated .pyx in cython_transpile
%PYTHON% -m pip install . -vv --no-deps --no-build-isolation --disable-pip-version-check -Ccmake.define.SymEngine_DIR=%LIBRARY_PREFIX% -Cbuild-dir=build
if errorlevel 1 exit 1
