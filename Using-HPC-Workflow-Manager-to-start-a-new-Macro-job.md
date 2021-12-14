## Open the HPC Workflow Manager window
Select `Plugins` > `HPC-ParallelTools` > `HPC Workflow Manager`

![Open HPC Workflow Manager](images/OpenHpcWorkflowManager.png)

## Create a new job
To create a new job right-click anywhere in the “HPC Workflow Manager” window and click on the “Create a new job” item.

![Create New Job Context Menu Item](images/ShortGuideFigure8.png)

A new window will open called “Create job”. 

The following is an example of a job running on Salomon using 3 nodes and 24 cores per node running on the default queue or partition of the scheduler.
The screenshots of the example show the desired configuration for all supported schedulers.

![New Job PBS](images/NewJobPBS.png)

![New Job LSF](images/NewJobLSF.png)

![New Job Slurm](images/NewJobSlurm.png)

Perform the following steps:
* Select the “Macro” radio button from the “Job Type” section.
* Select the third radio button in the “Input data location” section.
* Either type the path or browse for the file manually (by pressing the “Select” button next to the text field).
If you have not written a parallel Fiji macro script already, you can copy the directory of [this example]( https://github.com/fiji-hpc/parallel-macro/blob/master/src/main/resources/ExampleScripts/HelloWorld) anywhere on your computer and select the "user.ijm" script.
* In the “Node Configuration” section, select the number of nodes, number of cores per node by pressing the up and down arrows in the numeric input field.
* HPC Workflow Manager automatically fills in the most common default name of the PBS queue, LSF queue or Slurm partition depending on which scheduler is used in your cluster. Change it only if you want to use a different queue or partition than the default `qexp` or `batch`.

>:warning: The scheduler's default queue or partition name may be different in your cluster. In this case you may be able to find the name of the default queue or partition in your cluster's documentation. Alternatively, you can login to the cluster using a terminal and follow these [troubleshooting instructions](Troubleshooting-Instructions#how-to-find-a-schedulers-default-queue-or-partition) to find the name.


Press the "Create" button.

![Create Button](images/createButton.png)

This will close the "Create Job" window. A new job will appear on the list of jobs.

> :information_source: You can click the "Preview Remote Command" button to [see an approximation](images/PreviewRemoteCommand.png) of the command that will be executed in the remote cluster based on your input in the "Create job" dialog. After the job has been created, the remote command can be previewed by clicking the "Preview Remote Command" button in the [last tab of the job's dashboard](images/RemoteJobInfo.png).

## Upload job files

Right-click on the job and click on the "Upload data" menu item.

![Upload Data](images/uploadData.png)

Once the files are uploaded the "Upload" column will display the value "Done" for the job.

![Uploaded](images/uploaded.png)

## Start job

Right-click on the job and click on the "Start job" menu item.

![Start Job](images/StartJob.png)

Wait for the job to be queued, run, and finally finish, you can see the state/status in the "Status" column.

![status](images/Status.png)

## Download the results
One the job has finished running downloading the results will be enabled. Right-click on the job and click on the "Download result" menu item.

![Download Result](images/DownloadResult.png)

If a job is downloaded the column "Download" will have the value "Done".

![Downloaded](images/Downloaded.png)

See the results by opening the job's subdirectory. Right-click the job and click on the "Open job subdirectory" menu button.

![Job Subdirectory](images/JobSubdirectory.png)

[video version :tv: ](videos/3_Using_Hpc_Workflow_Manager_To_Start_A_New_Macro_Job.mp4 )

[main hub:house:](Short-Guide) [previous :point_left:](How-to-set-up-the-paradigm-for-Parallel-Macro ) [next :point_right:](Monitoring-progress,-output-and-error-reporting)