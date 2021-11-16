## How to open Paradigm Profiles Configurator
First, open the `Paradigm Profiles Configurator` from the menu of Fiji by selecting `Plugins` > `HPC-ParallelTools` > `Paradigm Profiles Configurator`.

![Open Paradigm Profile Manager](images/OpenParadigmProfileManager.png)

## How to create a new paradigm profile
Then fill-out a name for example “cluster” in the text field of the “Create new profile” section.

![Profile Name](images/ShortGuideFigure1.png)

Select the type of the paradigm by selecting “HPCWorkflowJobManager” from the selection box in the middle of the “Create new profile” section.

![Select Paradigm Type](images/ShortGuideFigure2.png)

Select the option “SSH” this will use SSH to communicate with the remote cluster. The other option uses the [HEAppE middleware ](https://code.it4i.cz/ADAS/HEAppE/Middleware/-/wikis/home) which can be used if it is installed and configured separately from HPC Workflow Manager and Parallel Macro.

![Select Paradigm Manager](images/ShortGuideFigure3.png)

Press the “Create” button found in the “Create new profile” subsection.

![Press the Create Button](images/ShortGuideFigure4.png)

A new window will open.
Fill-out the connection details.

![SSH Settings](images/SshSettings.png)

| Settings | Value | Action |
| --- | --- | --- |
| **Host name** | Salomon.it4i.cz | *copy-paste* |
| **Port number** | 22 | *copy-paste* |
| **Username** | dd-20-36-01 | *replace dd-20-36-01 with your username* |
| **Authentication method** | Key file | *select* |
| **Key file password** | 123pass | *replace with your password* |
| **Password** | | *do nothing* |
| **Remote directory with Fiji** | /scratch/work/project/dd-20-36/Fiji.app | *copy-paste* |
| **Remote ImageJ command** | ImageJ-linux64 | *copy-paste* |
| **Working directory** | C:\Documents\WD | *create a directory in you local machine and browse to it* |
| **Remote working directory** | /home/training/dd-20-36-01/WD | *replace dd-20-36-01 with your username* |

The username and the key file (public certificate) and/or password are the ones of the system that you are connecting to. In the example of the picture, they are the credentials to connect to the Salomon supercomputer.
In the HPC setting section it is important to note the following:

* You can use any Fiji installation in the remote machine that you would normally have access to if you connected using SSH normally.
* The remote command is the executable of Fiji in the directory specified previously.
* The working directory is local, you need to create one as it is not automatically created.
* The remote working directory is on the cluster. Enter a path that you have all the rights. It will be created automatically if you have access.
Once the information is correct press ok. The settings will be saved.

## How to use the new paradigm profile
Select the paradigm profile you created from the combo box in the “Choose an existing profile” section.

![Choose Existing Profile](images/ShortGuideFigure5.png)

Press the Select button.

![Select Existing Profile](images/ShortGuideFigure6.png)

If correctly selected, the name and type entered will be displayed in the “Currently selected profile” section.

![The Profile is Now Selected](images/ShortGuideFigure7.png)

Now the “Paradigm Profiles Configurator” window can be closed by pressing the OK button.

If no changes to the settings are needed in the future you only need to create a paradigm profile once. The paradigm profile will be saved for future use.

Try clicking `Plugins` > `HPC-ParallelTools` > `HPC Workflow Manager`. If the connection is successful a new window titled "HPC Workflow Manager" should appear.

[video version :tv:](videos/2_How_To_Set_Up_The_Paradigm_For_Parallel_Macro.mp4)

[main hub:house:](Short-Guide) [previous :point_left:](How-to-install-HPC-Workflow-Manager-client) [next :point_right:](Using-HPC-Workflow-Manager-to-start-a-new-Macro-job)
