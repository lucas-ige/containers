This is an Apptainer image to use [OpenCode](https://opencode.ai/) for geoscientific numerical work.

The idea is to make using OpenCode as safe and private as reasonably possible.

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

This script will launch the image and mount your current working directory and (as much as possible) nothing else.

## OpenCode configuration and carry-over of sessions

The `run.bash` script creates a directory named `.opencode_fs` in your current working directory, where OpenCode will store configuration files and other local information.

Before launching the container, `run.bash` copies any relevant OpenCode configuration files from your home directory on the host into `.opencode_fs`, making your user-wide OpenCode configuration available inside the container.

Note that the `.opencode_fs` directory also allows the following:

- OpenCode information carries over from one session to the next: you can close the container and open a new one in the same location and your sessions will be there.

- Want to get rid of local session information? Just delete the entire `.opencode_fs` directory!

For project-specific settings, you can also use an `.opencode` directory inside the current working directory.

## Mounting directories

The script accepts options `--ro` and `--rw` to mount directories of the host system inside your container (same path), in read-only and read-write modes, respectively.

Each of these options accepts one or more comma-separated directories. For example:

```sh
./run.bash --ro /data,/config --rw /plots myimage.sif
```
