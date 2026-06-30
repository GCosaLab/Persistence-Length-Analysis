function [f, l]=LengthAnalysis(varargin)
    skeletons=readtable(varargin{1});
    if(nargin > 1)
        for i=1:(nargin)
            temp=readtable(varargin{i});
            skeletons=[skeletons;temp];
        end
    end

    euclidianLength=skeletons.EuclideanDistance;
    h=histogram(euclidianLength,'Normalization','probability');
    xlabel('Euclidean distance (nm)');
    ylabel('Probability');    
    contourLength=skeletons.BranchLength;
    figure(2);
    l=histogram(contourLength,'Normalization','probability');
    xlabel('Contour length (nm)');
    ylabel('Probability');
    f=euclidianLength
    l=contourLength;
end