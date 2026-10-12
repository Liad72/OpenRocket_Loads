function angasmooth = FindAngularAcceleration(ORSimu)

% Removing rows with NaN
Import = rmmissing(ORSimu);

sz = size(Import);


anga = zeros(sz(1,1),1);

% Forward diff
for i = 1:(sz(1,1)- 1)
    anga(i) = (Import.("Pitch rate (rad/s)")(i + 1) -...
    Import.("Pitch rate (rad/s)")(i)) / ...
    (Import.("# Time (s)")(i + 1) - ... 
    Import.("# Time (s)")(i));
end

% Smooth data
% angasmooth = smoothdata(anga);
angasmooth = anga;

end