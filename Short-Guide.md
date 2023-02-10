# Welcome
This short guide has been designed as a series of *worksheets*.

The worksheets will show you how to configure and use both:
* Fiji on the remote cluster (a system of several computers that will process your macros in parallel),
* Fiji on your local computer (a laptop or workstation computer),
* how to develop a parallelized macro or Jython script,
* and (optionally) how it can be made to be reporting its progress.

You want to take exactly one option from the *Remote cluster* section, or none if you are already set up.

You probably want to follow the worksheets in order in the *Local computer* section.

## Ask for help
This is a difficult topic. Parallelization and/or its realization is known to be very hard.
On the email(s) below we offer assistance, which is, however, naturally limited by our own experience and time availability.<br/>
:sos: :email: `vladimir.ulman` at `vsb.cz`

## Leave feedback and wishes, Report issues
Issues are likely to come across :( <br/>
Please [tell us here](https://github.com/fiji-hpc/parallel-macro/issues) or on the email(s) above.

***
# The Short Guide

The HPC Workflow Manager suite consists of a GUI-enabled local Fiji client, and of a Fiji, tailored with the Parallel Macro and OpenMPI Ops, available on the remote side. The guide starts by setting up the server/cluster side first.

## Remote cluster
*Choose exactly one of the options, or none if you're already set up.*

If you have access to a cluster/supercomputer and want to use it:
1. [Comfortably install cluster-side tools](How-to-Setup-the-Remote-Part-Automatically-Using-the-Helper-Script)
1. [Manually install cluster-side tools](How-to-install-Parallel-Macro)
    1. Note: The cluster-side tools are technically the [Parallel Macro](https://github.com/fiji-hpc/parallel-macro)
       and [OpenMPI Ops](https://github.com/fiji-hpc/scijava-parallel-mpi)

Otherwise, obtaining your own testbed:
1. [Download and use your own cluster](Downloading-Your-Own-Cluster-and-Accessing-It)
    1. Note: Gets you a small homemade cluster

1. [Building from scratch your own cluster and configuring it](Building-Your-Own-Cluster-and-Configuring-It)
    1. Note: You will learn and understand everything that's behind the scenes
    1. [Additional Useful Information](Additional-Useful-Information)


## Local computer
*First time here? Please, follow the worksheets in order for the best experience.*

1. [How to install HPC Workflow Manager client](How-to-install-HPC-Workflow-Manager-client)

1. [How to set up the paradigm for Parallel Macro](How-to-set-up-the-paradigm-for-Parallel-Macro)

1. [Using HPC Workflow Manager to start a new macro job](Using-HPC-Workflow-Manager-to-start-a-new-Macro-job)

1. [Monitoring progress, output and error reporting](Monitoring-progress,-output-and-error-reporting)

1. [How to write a parallel macro](How-to-write-a-parallel-Macro)

1. [How to write a parallel macro part 2](How-to-write-a-parallel-macro-part-2)

1. [How to use the progress reporting functions](How-to-use-the-progress-reporting-functions)

1. [Demonstration of a real parallel macro](Demonstration-of-a-real-parallel-macro)

1. [Running OpenMPI Ops though HPC Workflow Manager](Running-openmpi-ops-though-HPC-Workflow-Manager)

## More Information
1. [The official web pages about this HPC Parallel Tools](https://fiji-hpc.github.io/hpc-parallel-tools/)

1. [Cheatsheet and a poster about the tool :clipboard:](images/HPCWfM_2022_Poster.pdf)

1. [Tutorial video :tv:](https://helenos.fi.muni.cz/files/HPC-Workflow-Manager-For-Fiji-2022.webm) from [I2K conference](https://www.i2kconference.org/) 2022 workshop series

1. [Troubleshooting instructions](Troubleshooting-Instructions) :bug: :hammer:

1. [Progress Logs](Progress-Logs) (Details about the file format of the logs.)
