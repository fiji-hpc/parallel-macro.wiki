```java
startTime = getTime();

username = "dsv";

experimentDirectory="bruno";
// Input folder
inputFolder = "/home/"+username+"/"+experimentDirectory+"/";
// Output folder
outputFolder = "/home/"+username+"/"+experimentDirectory+"/OUTPUT/";
// Basename
basename = "slp-HisGap_1_t35s";
// First CZI file
rawData = basename+"/slp-HisGap_1_t35s.czi";
// Number of views
views = 9;

// batch mode on
setBatchMode(true);

// Also save the output in a directory by size (total number of nodes):
outputFolder += "output/";
exec("mkdir -p "+outputFolder);
exec("chmod -R 777 "+outputFolder);

for (i=0; i < 9; i++) {
  startViewTime = getTime();
  
  // Open individual view
  viewPath =  inputFolder + rawData;
  print("View path: "+viewPath);
  run("Bio-Formats Macro Extensions");
  Ext.setSeries(i);
  Ext.openImagePlus(viewPath);
  // Rename
  rename(basename +"_E"+ i);
  // Get stack title
  dataset = getTitle();

  // Reset levels
  run("Green");
  setMinAndMax(200, 3000);
  run("Next Slice [>]");
  run("Magenta");
  setMinAndMax(200, 1500);
  Stack.setDisplayMode("composite");
  // Orient stack properly
  run("Rotate 90 Degrees Left");
  run("Flip Horizontally", "stack");
  // Save rotated data
  saveAs("Tiff", outputFolder + dataset +".tif");

  // Remove some noise
  run("Despeckle", "stack");
  // Subtract background to improve MAX projection
  run("Subtract Background...", "rolling=20 stack");
  // Reset new levels
  setMinAndMax(5, 800);
  run("Previous Slice [<]");
  setMinAndMax(5, 2000);
  // Save processed data as new stack
  saveAs("Tiff", outputFolder + dataset +"_sub20.tif");

  // Maximum projection
  run("Z Project...", "projection=[Max Intensity] all");
  // Get title of maximum projection
  max = getTitle();
  // Save maximum projection
  saveAs("Tiff", outputFolder + max);
  // Create and save as AVI movie
  run("RGB Color", "frames");
  run("AVI... ", "compression=None frame=15 save="+ outputFolder + max +".avi");
  // MAX
  close();
  // Sub
  close();
  
  print("View "+(i+1)+" time: "+(getTime() - startViewTime)/1000+" seconds");
}
print("Total execution time: "+(getTime() - startTime)/1000+" seconds for "+size+" nodes.");

// exit batch mode
setBatchMode(false);
```