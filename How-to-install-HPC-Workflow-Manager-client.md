>:warning: If after starting the HPC Workflow Manager you get error messages that include `javafx` terms, it's likely that you have Fiji without JavaFX. This was occasionally encountered on either macOS or Linux installations due to some license friction. In such case, you  simply need to download and install [Oracle JDK 8](https://www.oracle.com/java/technologies/downloads/#java8) which includes JavaFX by default or to download and install a compatible JDK distribution along with its distribution of JavaFX, and then use ["No JRE" Fiji](https://downloads.imagej.net/fiji/latest/fiji-nojre.zip) with it.

HPC Workflow Manager client is available to install through its update site.

## Instructions
* [Download](https://imagej.net/Fiji/Downloads), install and launch Fiji,
* go to `Help  `› `Update...`  › `Manage update sites`,
  * if there are updates listed in the "ImageJ Updater" window press `Apply changes`,
  * restart Fiji,
  * go to `Help  `› `Update...`  › `Manage update sites`,
* tick `HPC-ParallelTools`,
* close the window,
* click `Apply changes`, and
* restart Fiji.

If the plugin has been installed successfully the option `Plugins` > `HPC-ParallelTools` should be available.

[video version :tv:](videos/1_How_To_Install_Hpc_Workflow_Manager_Client.mp4)

[main hub:house:](Short-Guide) [previous :point_left:](How-to-install-Parallel-Macro)  [next :point_right:](How-to-set-up-the-paradigm-for-Parallel-Macro)

