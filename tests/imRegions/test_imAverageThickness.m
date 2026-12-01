function tests = test_imAverageThickness
% Test suite for the file imAverageThickness.
%
%   Test suite for the file imAverageThickness
%
%   Example
%   test_imAverageThickness
%
%   See also
%     imAverageThickness

% ------
% Author: David Legland
% e-mail: david.legland@inrae.fr
% Created: 2026-12-01,    using Matlab 26.2.0.3386108 (R2026b)
% Copyright 2026 INRAE - BIA-BIBS.

tests = functiontests(localfunctions);

function test_singleRegion(testCase) %#ok<*DEFNU>
% Test call of function without argument.

img = imFillHoles(imread('circles.png'));
res = imAverageThickness(img);
value = 15;
assertEqual(testCase, value, res, 'AbsTol', 2.5);


function test_labels(testCase) %#ok<*DEFNU>
% Test call of function without argument.

img = imread('coins.png');
lbl = bwlabel(imFillHoles(img > 127));

res = imAverageThickness(lbl);

assertEqual(testCase, length(res), 10);

assertEqual(testCase, 21.0, min(res), 'AbsTol', 1.5);
assertEqual(testCase, 26.0, max(res), 'AbsTol', 1.5);
