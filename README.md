# RPi Pico builder docker image

A somewhat opinionated docker image for building RPi Pico projects using the C/C++ SDK.

## Features

TODO: ......

## Usage

TODO: ......

### GNU/Linux or MacOS with bash/dash/zsh/etc

```bash
docker run -it --rm -v "$(pwd):/project" -t rpi-pico-builder
```

### Windows with Command Prompt

```cmd
docker run -it --rm -v %cd%:/project -t rpi-pico-builder
```

### Windows with PowerShell

```powershell
docker run -it --rm -v ${PWD}:/project -t rpi-pico-builder
```

## TODO

* [ ] See if image size can be reduced
* [ ] Handle situations where the project is in a subdirectory of the mounted volume (e.g. the user wants to mount one directory, possibly because its where their git repository is based, but then their actual project is in a subdirectory of that)
* [ ] Add CI to build and push image to Docker Hub
* [ ] Add CI to build and test demo project

## License

This project is licensed under the Apache License, version 2.0 (See [LICENSE.txt](./LICENSE.txt) or <http://apache.org/licenses/LICENSE-2.0>).
