function y = prctile_local(x, p, dim)
%PRCTILE_LOCAL Base-MATLAB replacement for the Statistics Toolbox prctile.
%   Y = PRCTILE_LOCAL(X, P, DIM) returns the P-th percentile of X along
%   dimension DIM, using the same algorithm as prctile: values are placed
%   at positions 100*(i-0.5)/n and linearly interpolated; percentiles
%   outside that grid are clamped to the min/max. P must be a scalar.
%   No NaN handling (the SVAR bootstrap arrays contain no NaNs).

if nargin < 3, dim = 1; end
xs  = sort(x, dim);
n   = size(x, dim);
pos = 100 * ((1:n) - 0.5) / n;

if p <= pos(1)
    y = slice_dim(xs, 1, dim);
elseif p >= pos(end)
    y = slice_dim(xs, n, dim);
else
    k = find(pos <= p, 1, 'last');
    w = (p - pos(k)) / (pos(k+1) - pos(k));
    y = (1 - w) * slice_dim(xs, k, dim) + w * slice_dim(xs, k+1, dim);
end
end

function y = slice_dim(x, k, dim)
idx      = repmat({':'}, 1, ndims(x));
idx{dim} = k;
y        = x(idx{:});
end
