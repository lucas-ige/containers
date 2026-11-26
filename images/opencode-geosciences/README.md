This is an Apptainer image to use [OpenCode](https://opencode.ai/) for geoscientific numerical work.

The idea is to make using OpenCode as safe and as private as reasonably possible.

# Build the image

To build the image:

```sh
./build.bash
```

This will create the image file named `opencode-geosciences.sif`.

# Use the image

## Basic usage

To use the image:

```sh
cd /where/you/want/to/work
/path/to/run.bash /path/to/opencode-geosciences.sif
```

where [run.bash](./run.bash) is the one located in this directory.

This script will launch the image and mount your current working directory and (hopefully) nothing else.

## OpenCode configuration and carry-over of sessions

The `run.bash` script creates a directory named `.opencode_fs` in your current working directory, where OpenCode will store configuration files and other local information.

Before running the container, the run script will copy any relevant OpenCode configuration file it can find in your home directory on the host to this `.opencode_fs`. This will make your own user-wide OpenCode configuration available in the container.

In addition to this user-wide configuration, you can also use an `.opencode` directory inside the current working directory to store your project-specific configuration.

Thanks to this `.opencode_fs` directory has two advantages:

 - OpenCode information carries over from one session to the next (you can close the container and open a new one in the same location and your sessions will be there).

 - Want to get rid of local session information? Just delete the entire `.opencode_fs` directory!

## Mounting directories

The script accepts options `--ro` and `--rw` to mount directories of the host system inside your container, in read-only and read-write modes, respectively.

In each case, you can specify one or more directories as a comma-separated list. For example:

```sh
./run.bash --ro /data,/config --rw /plots myimage.sif
```
