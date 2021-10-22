In this page you will find a list of common problems and their solutions.

## How to find a Scheduler's Default Queue or Partition

The first step regardless of the scheduler is to connect to the cluster using a terminal.

Then follow the appropriate guide bellow according to the automatically detected or user selected scheduler.

### Slurm Workload Manager
Run the command:
`sinfo --all`
You will get results similar to the following:

```
PARTITION AVAIL TIMELIMIT NODES STATE NODELIST
batch*       up  infinite     1  idle c01n01
```

The suffix `*` identifies the default partition. Copy this name, without the asterisk (`batch` in this case), to the Slurm Workload Manger partition text field of New job dialog.

<!-- //## OpenPBS or Altair PBS Proffessional -->

<!-- ### IBM Spectrum LSF -->