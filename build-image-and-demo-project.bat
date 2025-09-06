@echo off

set DOCKER_IMAGE_NAME="rpi-pico-builder"

:: Change to the directory of the script
cd /d %~dp0

docker build -t %DOCKER_IMAGE_NAME% .

cd demo-project
docker run -it --rm -v %cd%:/project -t %DOCKER_IMAGE_NAME%
cd ..
