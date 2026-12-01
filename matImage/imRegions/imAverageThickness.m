function res = imAverageThickness(img, varargin)
%IMAVERAGETHICKNESS  One-line description here, please.
%
%   TH = imAverageThickness(IMG)
%   TH = imAverageThickness(LBL)
%   Computes the average thickness of the region within the binary image
%   IMG, or of each region within the label map LBL. The average thickness
%   is obtained by first computing the skeleton of the region(s), and then
%   to measure for each pixel of the skeleton the distance to the closest
%   background point in the original image.
%
%   Example
%   % compute and display average thickness of several regions
%     img = imread('coins.png');
%     lbl = bwlabel(imFillHoles(img > 127));
%     th = imAverageThickness(lbl);
%     res = imLabelToValue(lbl, th, 0);
%     imshow(res, [max(th)/2 max(th)]); colormap('parula')
%
%   See also
%     imSkeleton, imDistanceMap, imInscribedCircle
 
% ------
% Author: David Legland
% e-mail: david.legland@inrae.fr
% INRAE - BIA Research Unit - BIBS Platform (Nantes)
% Created: 2026-12-01,    using Matlab 26.2.0.3386108 (R2026b)
% Copyright 2026 INRAE.


%% Process input arguments

% check if labels are specified
labels = [];
if ~isempty(varargin) && size(varargin{1}, 2) == 1
    labels = varargin{1};
end


%% Initializations

% extract the set of labels, without the background
if isempty(labels)
    labels = imFindLabels(img);
end
nLabels = length(labels);

% allocate memory for result
res = zeros(nLabels, 1);


%% Compute average thickness of each region

for iLabel = 1:nLabels
    % compute distance map
    distMap = imDistanceMap(img==labels(iLabel));

    % compute region skeleton
    skel = imSkeleton(img==labels(iLabel));

    % average thickness of current region
    res(iLabel) = mean(distMap(skel));
end
