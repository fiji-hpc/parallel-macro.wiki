# A short guide for Parallel-Macro
## How to install Parallel-Macro
First, install the plugins in the two Fiji installations needed. Follow the instructions in Parallel-Macro projects [[read me file | https://github.com/MKrumnikl/Ij1MPIWrapper/blob/master/README.md ]].
## How to set up the paradigm for Parallel-Macro
### How to open Paradigm Profiles Manager
First, open the “Paradigm Profiles Manager” from the menu of Fiji by selecting “Plugins > Scijava parallel > Paradigm Profiles Manager”.

[[images/OpenParadigmProfileManager.png]]

### How to create a new paradigm profile
Then fill-out a name for example “cluster” in the text field of the “New profile” section.

[[images/ShortGuideFigure1.png]]

Select the type of the paradigm by selecting “HPCWorkflowJobManager” from the selection box in the middle of the “New profile” section.

[[images/ShortGuideFigure2.png]]

Select the option “WorkflowParadigm over ssh” this will use SSH to communicate with the remote cluster. The other option uses the [[HEAppE middleware | https://code.it4i.cz/ADAS/HEAppE/Middleware/-/wikis/home]] which can be used if it is installed and configured separately from HPC Workflow Manager and Parallel-Macro.

[[images/ShortGuideFigure3.png]]

Press the “Create” button found in the “New profile” subsection.

[[images/ShortGuideFigure4.png]]
 
A new window will open.
Fill-out the connection details.

[[images/SshSettings.png]]

The username and the key file (public certificate) and/or password are the ones of the system that you are connecting to. In the example of the picture, they are the credentials to connect to the Salomon supercomputer.
In the HPC setting section it is important to note the following:
* You can use any Fiji installation in the remote machine that you would normally have access to if you connected using SSH normally.
* The remote command is the executable of Fiji in the directory specified previously.
* The working directory is local, you need to create one before.
* The remote working directory is on the cluster. Enter a path that you have all the rights. It will be created automatically if you have access.
Once the information is correct press ok. The settings will be saved.

### How to use the new paradigm profile
Select the paradigm profile from the combo box in the “All profiles” section.

[[images/ShortGuideFigure5.png]]
 
Press the Select button.

[[images/ShortGuideFigure6.png]]

If correctly selected the name and type entered will be displayed in the “Selected profile” section.

[[images/ShortGuideFigure7.png]]
 
Now the “Paradigm Profile Manager” window can be closed.

If no changes to the settings are needed in the future you only need to create a paradigm profile once. The paradigm profile will be saved for future use.

## Using HPC Workflow Manager to start a new Macro workflow type job
### Open the HPC Workflow Manager window
Select “Plugins > Multiview Reconstruction > HPC Workflow Manager”.

[[images/OpenHpcWorkflowManager.png]]
 
To create a new job right-click anywhere in the “HPC Workflow Manager” window and click on the “Create a new job” item.

[[images/ShortGuideFigure8.png]]

### Create a new job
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
### Upload job files

Right-click on the job and click on the "Upload data" menu item.

[[images/uploadData.png]]

Once the files are uploaded the "Upload" column will display the value "Done" for the job.

[[images/uploaded.png]]

### Start job

Right-click on the job and click on the "Start job" menu item.

[[images/StartJob.png]]

Wait for the job will be queued, run, and finally finish, you can see the state/status in the "Status" column.

[[images/Status.png]]

### Download the results
One the job has finished running downloading the results will be enabled. Right-click on the job and click on the "Download result" menu item.

[[images/DownloadResult.png]]

If a job is downloaded the column "Download" will have the value "Done".

[[images/Downloaded.png]]

See the results by opening the job's subdirectory. Right-click the job and click on the "Open job subdirectory" menu button.

[[images/JobSubdirectory.png]]

## Next steps
For the next steps in using Parallel-Macro through HPC Workflow Manager, it is suggested to read [[ this article | https://imagej.net/HPC_Workflow_Manager]] in Fiji's wiki. It explains step by step how to write a simple parallel macro script.

