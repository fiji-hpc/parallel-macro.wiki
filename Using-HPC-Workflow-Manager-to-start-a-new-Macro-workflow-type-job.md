# Using HPC Workflow Manager to start a new Macro workflow type job
## Open the HPC Workflow Manager window
Select “Plugins > Multiview Reconstruction > HPC Workflow Manager”.

[[images/OpenHpcWorkflowManager.png]]
 
To create a new job right-click anywhere in the “HPC Workflow Manager” window and click on the “Create a new job” item.

[[images/ShortGuideFigure8.png]]

## Create a new job
A new window will open called “Create job”. 

[[images/NewJob.png]]

Perform the following steps:
* Select the “Macro Execution” radio button from the “Workflow Type” section.
* Select the third radio button in the “Input data location” section.
* Either type the path or browse for the file manually (by pressing the “Select” button next to the text field).
If you have not written a parallel Fiji macro script already, you can copy the directory of the [[this example | https://github.com/MKrumnikl/Ij1MPIWrapper/tree/master/src/main/resources/ExampleScripts/HelloWorld]] anywhere on your computer and select the "user.ijm" script.
* In the “Node Configuration” section, select the number of nodes, number of cores per node by pressing the up and down arrows in the numeric input field.
* Finally, enter the PBS queue or SLURM partition name depending on which scheduler is used in your cluster.
The following is an example of Salomon of a job using 5 nodes and 24 cores per node running on the "qexp" queue of PBS Professional.
In case the SLURM Workload Manager is used, you need to replace the default text of the “PBS queue or SLURM partition” with the desired SLURM partition. A frequent choice is “batch”.

[[images/ShortGuideFigure9.png]]

Press the "Create" button. This will close the "Create Job" window. A new job will appear on the list of jobs.

[[images/createButton.png]]
## Upload job files

Right-click on the job and click on the "Upload data" menu item.

[[images/uploadData.png]]

Once the files are uploaded the "Upload" column will display the value "Done" for the job.

[[images/uploaded.png]]

## Start job

Right-click on the job and click on the "Start job" menu item.

[[images/StartJob.png]]

Wait for the job will be queued, run, and finally finish, you can see the state/status in the "Status" column.

[[images/Status.png]]

## Download the results
One the job has finished running downloading the results will be enabled. Right-click on the job and click on the "Download result" menu item.

[[images/DownloadResult.png]]

If a job is downloaded the column "Download" will have the value "Done".

[[images/Downloaded.png]]

See the results by opening the job's subdirectory. Right-click the job and click on the "Open job subdirectory" menu button.

[[images/JobSubdirectory.png]]