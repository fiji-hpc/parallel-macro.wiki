//a typical serial pipeline

//the path is valid for my local computer
INFOLDER = "/home/ulman/Downloads/posterExampleData/Fluo-C2DL-Huh7/01/"
OUTFOLDER = "/home/ulman/Downloads/posterExampleData/Fluo-C2DL-Huh7/01_Fiji/"


//the main workhorse loop
for (i = 0; i < 30; ++i) {
	segmentHuhData(i);
}


// ========= no change in the functionality in the rest of the macro =========
function segmentHuhData(i) { 
	print("worker #1 is working on part: "+i);
	load(i);

	setAutoThreshold("Default dark");
	setOption("BlackBackground", false);
	run("Convert to Mask");
	run("Invert LUT");
	run("Erode");
	run("Erode");
	run("Erode");
	run("Erode");
	run("Erode");
	
	save(i);
	close();
}



function load(i) {
	open(INFOLDER+"t"+padding(i,3)+".tif");
}


function save(i) { 
	saveAs("Tiff", OUTFOLDER+"seg"+padding(i,3)+".tif");
}


function padding(i, width) { 
	asStr = "000000000000000"+i;
	l = lengthOf(asStr);
	asStr = substring(asStr,l-width,l);
	return asStr;
}

