# RPi Pico builder docker image

A somewhat opinionated docker image for building RPi Pico projects using the C/C++ SDK.

## Features

* Includes RPi Pico C/C++ SDK
* Includes pre-build `picotool`
* Includes required dependencies to build RPi Pico projects
* Contains a custom build script that will automatically build your project when the container is run:
    * Will create a build directory and run `cmake` in it -- The build directory is called `build` by default but can be changed with the `-b` / `--build-dir` command line argument
    * Will run `make` to build the project
    * Will copy the generated `.uf2` file to the project directory and name it will a combination of the project name and a version number derived from git tags or the current date/time
    * Will generate a `sha1sum` file for the generated `.uf2` file

## Usage

The basic idea is to run the docker image with your project directory mounted as a volume at `/project`. The build script will automatically run inside the container. No state is saved in the container, so you can use `--rm` to automatically remove the container when it exits.

### Standard usage on GNU/Linux or MacOS with bash/dash/zsh/etc

```bash
docker run -it --rm -v "$(pwd):/project" -t rpi-pico-builder
```

### Standard usage on Windows with Command Prompt

```cmd
docker run -it --rm -v %cd%:/project -t rpi-pico-builder
```

### Standard usage on Windows with PowerShell

```powershell
docker run -it --rm -v ${PWD}:/project -t rpi-pico-builder
```

### Advanced usage - Specify a different project directory

The build script accepts a `-p` / `--project-dir` argument to specify a different project directory within the mounted volume.

This can be useful if the source code you want to build is in a subdirectory but you want to mount the parent directory (e.g. to access other files in the parent directory, or because your git repository is based in the parent directory).

For example, assuming your project is in a subdirectory called `source` within the current directory, you can add `--project-dir source` to the end of the `docker run` command, like so:

```bash
docker run -it --rm -v "$(pwd):/project" -t rpi-pico-builder --project-dir source
```

### Advanced usage - Copy `pico_sdk_import.cmake` from Pico SDK

The `-c` / `--copy-sdk-import-file` command line argument can be used to copy the `pico_sdk_import.cmake` file from the SDK into your project directory, for example:

```bash
docker run -it --rm -v "$(pwd):/project" -t rpi-pico-builder --copy-sdk-import-file
```

## TODO

* [ ] See if image size can be reduced
* [x] Handle situations where the project is in a subdirectory of the mounted volume (e.g. the user wants to mount one directory, possibly because its where their git repository is based, but then their actual project is in a subdirectory of that)
* [ ] Add CI to build and push image to Docker Hub
* [ ] Add CI to build and test demo project

## License

This project is licensed under the Apache License, version 2.0 (See [LICENSE.txt](./LICENSE.txt) or <http://apache.org/licenses/LICENSE-2.0>).
