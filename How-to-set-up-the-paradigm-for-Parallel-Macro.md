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

![SSH Settings](images/SshSettings.png)

Fill-out the connection details according to the instructions in the table bellow.

> :information_source: If you are using the virtual cluster based on the ["Building your own cluster and configuring it"](Building-Your-Own-Cluster-and-Configuring-It) worksheet, then adapt the values from [this table](Additional-Useful-Information#ssh-paradigm-manager-settings).
>
> If you are participating in a workshop organized by IT4Innovations adapt the values from [this table](Workshop#ssh-paradigm-manager-settings).


| Settings                       | Example Value                           | Your Action                                                  |
| ------------------------------ | --------------------------------------- | ------------------------------------------------------------ |
| **Host name**                  | Salomon.it4i.cz                         | *Replace "Salomon.it4i.cz" with the host name of the remote cluster you are connecting to.* |
| **Port number**                | 22                                      | *Replace the port number with the one of your remote cluster, usualy it is port number 22.* |
| **Username**                   | dd-20-36-01                             | *Replace "dd-20-36-01" with your username for the remote cluster.* |
| **Authentication method**      | Key file                                | *Select "Key file" radio button.*                            |
| **Key File**                   | C:\Documents\id_rsa-dd-20-36-01         | *Select the remote cluster's certificate location in your local computer.* |
| **Key file password**          | 123pass                                 | *Replace with your password.*                                |
| **Password**                   | -                                       | *Do nothing.*                                                |
| **Remote directory with Fiji** | /scratch/work/project/dd-20-36/Fiji.app | *You can use any Fiji installation in the remote machine that you would normally have all of the access  rights to if you connected using SSH normally. One suggestion would be a new directory within your remote cluster home directory. Enter the path to the remote Fiji of your choice. The specified remote working directory will be created automatically on the cluster.* |
| **Remote working directory**   | /home/training/dd-20-36-01/WD           | *Replace dd-20-36-01 with your username.*                    |
| **Working directory**          | C:\Documents\WD                         | *The working directory is local, you need to create one as it is not automatically created. Create a directory in you local machine and browse to it*. |

In the example, the settings for a connection to IT4Innovations Salomon supercomputer are given by the user.

Once the information is correct press the "OK" button. The settings will be saved.

## How to use the new paradigm profile
Select the paradigm profile you created from the combo box in the “Choose an existing profile” section.

![Choose Existing Profile](images/ShortGuideFigure5.png)

Press the "Select" button.

![Select Existing Profile](images/ShortGuideFigure6.png)

If correctly selected, the name and type entered will be displayed in the “Currently selected profile” section.

![The Profile is Now Selected](images/ShortGuideFigure7.png)

Now the “Paradigm Profiles Configurator” window can be closed by pressing the "OK" button.

If no changes to the settings are needed in the future you only need to create a paradigm profile once. The paradigm profile will be saved for future use.

Try clicking `Plugins` > `HPC-ParallelTools` > `HPC Workflow Manager`. If the connection is successful a new window titled "HPC Workflow Manager" should appear.

> :warning: If the scheduler or Open MPI module is not automatically detected successfully you can specify them manually in the [advanced settings](Troubleshooting-Instructions#Advanced-Settings).

[video version :tv:](videos/2_How_To_Set_Up_The_Paradigm_For_Parallel_Macro.mp4)

[main hub :house:](Short-Guide) [previous :point_left:](How-to-install-HPC-Workflow-Manager-client) [next :point_right:](Using-HPC-Workflow-Manager-to-start-a-new-Macro-job)
