## Introduction
This worksheet will help you install the remote part of the Parallel Macro.

If you are using Linux or Mac you will need to use the terminal to connect to the remote HPC cluster.
If you are using Windows please download, install and use [putty](https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html) to connect to the cluster.

You need to use your username and password, or username and certificate and certificate password, to connect to the cluster. If you are not sure, please contact the administrator of the HPC cluster.

The Salomon supercomputer is used as an example of a remote HPC cluster in this guide.

## Prerequisites on the remote cluster
* One of the following supported schedulers must be available on the cluster:
  * PBS Professional
  * Slurm Workload Manager
  * IBM Spectrum LSF
* Bash or compatible shell.
* SSH must be available.
* OpenMPI must be available and installed with java bindings.

## Download and install Fiji on the remote-cluster
Execute the following commands after connecting to the remote cluster:

Download the official Linux version of Fiji on the remote cluster using `wget`:

`wget https://downloads.imagej.net/fiji/latest/fiji-linux64.zip`

Extract the downloaded archive:

`unzip fiji-linux64.zip`

## Build and install Parallel-Macro on the remote cluster
`git clone https://github.com/fiji-hpc/Ij1MPIWrapper.git`

`cd Ij1MPIWrapper`

Load the Maven and Java modules on your cluster. The names of the modules may be different on your machine.

`module load Maven/3.3.9`

`module load Java/1.8.0_202`

Create the jar file.

`mvn package`

`cd target`

Copy the jar file in the jars directory of Fiji.

`cp ParallelMacro-0.0.1-SNAPSHOT.jar ../../Fiji.app/jars`

`cd ../..`

## How to install scijava-parallel-mpi on the same remote Fiji
`git clone https://github.com/fiji-hpc/scijava-parallel-mpi`

`cd scijava-parallel-mpi`

If you are not using your home directory for the installation, before running the build script change `$HOME` to `..` (two dots, the one-level-up folder).

Execute the build script which will automatically compile and copy the resulting jar file in the jars directory of Fiji.

`./build.sh`

## Parallel Macro page
For updated information you may also check the [[ read me | https://github.com/fiji-hpc/Ij1MPIWrapper/blob/master/README.md]] file on the Parallel Macro project page.

[[ main hub:house: | Short-Guide]] [[ previous :point_left: | Building Your Own Cluster and Configuring It]]  [[ next :point_right: | How to install HPC Workflow Manager client]] 