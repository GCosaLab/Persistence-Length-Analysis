//PretreatImages for length analysis

//This section contains information on .tif file name
filename="NT3-633-5nm-smooth";
path="C:\\Users\\islas\\OneDrive\\Escritorio\\PL Analysis\\R3x\\"; //This is the directory where you store your data
initialPic=1; //This is the number of your first image in your file name, say 6-21, this is 21
finalPic=1; //This is the number of the final image to analyze

//This is the main code

for(n=initialPic;n<=finalPic;n++) {
	print(path);
	open(path + filename + "_" + n  + ".tif");
	print(path + filename + "_" + n + ".tif");
	run("8-bit");
	setAutoThreshold("Default");
	run("Threshold...");
	setThreshold(135, 255);
	run("Convert to Mask");
	run("Skeletonize (2D/3D)");
	saveAs("Tiff", path + "Analysis/"+filename+"-"+n+"_skeleton.tif");
	run("Analyze Skeleton (2D/3D)", "prune=none show display");
	selectWindow("Tagged skeleton");
	saveAs("tiff", path + "Analysis/"+filename+"-"+n+"_skeletonTagged.tif");
	selectWindow("Branch information");
	saveAs("Results", path + "Analysis/"+filename+"-"+n+"_BranchInfo.csv");
	run("Close All");
}



