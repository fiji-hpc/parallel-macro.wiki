In this page you will find a list of common problems and their solutions.


## How to find the default queue or partition of a scheduler
<details>
<summary>Click to expand or collapse this solution.</summary>

The first step is to connect to the cluster using a terminal.

Then follow the appropriate steps bellow according to the automatically detected or user selected scheduler.

### Slurm Workload Manager
Run the command:
`sinfo --all`
You will get results similar to the following:

```
PARTITION AVAIL TIMELIMIT NODES STATE NODELIST
batch*       up  infinite     1  idle c01n01
```

The suffix `*` identifies the default partition. Copy this name, without the asterisk (`batch` in this case), to the Slurm Workload Manger partition text field of *New job* dialog.

### OpenPBS or Altair PBS Professional
Run the command `qmgr -c "print server" | grep 'default_queue'`

You will get result similar to the following:
```
set server default_queue = qexp
```
Copy the name on the right hand side of the equals sign, (`qexp` in this case). 

### IBM Spectrum LSF
Run the command `bqueues -l`

In the results you will find some lines similar to the following snippet that contain the phrase "This is one of the default queues":
```
...
-------------------------------------------------------------------------------

QUEUE: normal
  -- For normal low priority jobs, running only if hosts are lightly loaded.  This is one of the default queues.
...
```
Copy the name on the right hand side of the `QUEUE:` text, (`normal` in this case). 

### For all types of schedulers
Paste the name you copied to the queue or partition text field of the *New job* dialog of HPC Workflow Manager.
</details>

## Advanced Settings
<details>
<summary>Click to expand or collapse this solution.</summary>

In the "SSH Settings" window of your desired SSH paradigm profile:
* Set the "Advanced settings" checkbox.
* The "SSH Advanced Settings" window will open.
* Select the "Job Scheduler" that is present in the remote cluster.
* Type the "Remote ImageJ command" which is the name of the executable of Fiji (unless it has been renamed). The name is most likely `ImageJ-linux64`.
* Lastly you must specify the "Open MPI module name", you must find out a valid module name for your cluster. One way to do this is login to the cluster using a terminal and attempt to list all available modules using the command `module avail`  and attempt to locate Open MPI. Another is to locate the documentation of the remote cluster you are using, this is very important information it it must be listed there.

![SSH Advanced Settings](images/AdvancedSettings.png)

</details>

[main hub :house:](Short-Guide) [parent worksheet :point_up:](How-to-set-up-the-paradigm-for-Parallel-Macro)