### Reminder
* Start Fiji.
* Start the Parallel Macro Client. (`Plugins` > `Macros` > `Parallel Macro Client`).
* Create a new directory on your local machine called "progress".
* Create an empty Macro script called "progress.ijm" inside the empty directory you created.
* Create a new job with __one (1) compute node__ selecting the Macro script. (Right-click inside the table of the "HPC Workflow Manager" window and click the "Create a new job" context menu item. Select the Macro script. Press the "Create" button.)

### The Macro code
Let's assume that we have recorded a macro that consists of three very slow image operations.

``` java
imageOperation1();
imageOperation2();
imageOperation3(); 
```

In order to guaranty that the "image operations" take a long time in any system we are going to use the `wait();` function. Create `imageOperation1`, `imageOperation2` and `imageOperation3` like this:

``` java
function imageOperation1() {
  wait(5000); // wait 5 seconds
}
```

Often image operations need to be performed on a set of images. Let's assume we need to apply these image operations to 120 images.

``` java
images = 120;
for (i = 0; i < images; i++) {
  imageOperation1();
  imageOperation2();
  imageOperation3();
}
```

`120 images * 3 operations * 5 seconds/operation = 1800 seconds = 30 minutes`

As you can see Macro scripts can take a lot of time to finish.

We need a way to report progress. 

Fortunately, Parallel Macro makes this possible.

Add `parInit();` in the beginning of the Macro and `parFinalize();` at the very end of the Macro.

Now we will split the operations into tasks. The user determines the split as desired.

First we need to set descriptions to the tasks.

Add the following lines after `parInit();` to define the three tasks:

``` java
parAddTask("First op");
parAddTask("Second op");
parAddTask("Third op");
```

You must report all the tasks before you start changing their progress. To do this you need to add `parReportTasks()` after all desired tasks have been added and before you change the progress of any task.

Add calls to `parReportProgress();` for each task to change the progress.
Tasks have an auto-incremented id starting from zero (0).

The Macro should now look like this:

``` java
function imageOperation1() {
  wait(5000); // wait 5 seconds
}

function imageOperation2() {
  wait(5000); // wait 5 seconds
}

function imageOperation3() {
  wait(5000); // wait 5 seconds
}

parInit();
  parAddTask("First op");
  parAddTask("Second op");
  parAddTask("Third op");
  parReportTasks();
  
  images = 120;
  for (i = 0; i < images; i++) {
    imageOperation1();
    parReportProgress(0, (i+1)/images * 100);
    imageOperation2();
    parReportProgress(1, (i+1)/images * 100);
    imageOperation3();
    parReportProgress(2, (i+1)/images * 100);
  }
parFinalize();
```

To make the program more easily readable store the id of the tasks into variables like this:

``` java
task1 = parAddTask("First op");
task2 = parAddTask("Second op");
task3 = parAddTask("Third op");
parReportProgress(task1, (i+1)/images * 100);
parReportProgress(task2, (i+1)/images * 100);
parReportProgress(task3, (i+1)/images * 100);
```

Because in Macro numbers are always of double type and the progress is integer you may want to set the progress to 100 once it is done to prevent setting the progress to 99 which can be confusing as it is not possible to tell if it was a rounding error or the task finished successfully.

``` java
function imageOperation1() {
  wait(5000); // wait 5 seconds
}

function imageOperation2() {
  wait(5000); // wait 5 seconds
}

function imageOperation3() {
  wait(5000); // wait 5 seconds
}

parInit();
  task1 = parAddTask("First op");
  task2 = parAddTask("Second op");
  task3 = parAddTask("Third op");
  parReportTasks();
  
  images = 120;
  for (i = 0; i < images; i++) {
    imageOperation1();
    parReportProgress(task1, (i+1)/images * 100);
    imageOperation2();
    parReportProgress(task2, (i+1)/images * 100);
    imageOperation3();
    parReportProgress(task3, (i+1)/images * 100);
  }
  parReportProgress(task1, 100);
  parReportProgress(task2, 100);
  parReportProgress(task3, 100);
parFinalize();
```

### Reminder
* Save the final Macro, or copy-paste the last code snippet and save the Macro.
* Upload the data before starting the job. (Right-click the row of the job you created in the "HPC Workflow Manager" window and click the "Upload data" context menu item.)
* Start the job.

[[ give feedback :triangular_flag_on_post: | https://docs.google.com/forms/d/e/1FAIpQLSeGkOO1cV5uEpUn58U-E56tkAGyH0I2uJrm7vNKeUjgh_CVZQ/viewform?usp=sf_link ]]

[[ video version :tv: | videos/6_How_To_Use_The_Progress_Reporting_Functions.mp4 ]]

[[ main hub:house: | Short-Guide]] [[ previous :point_left: | How-to-write-a-parallel-Macro]] [[ next :point_right: | Demonstration-of-a-real-parallel-macro]] 