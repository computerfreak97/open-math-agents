// Positive renewal quadrature for a dyadic upper budget on the first-power defects.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

struct Band { int first; int last; int cost; };

int main(int argc, char **argv) {
    if (argc != 3) return 1;
    const int n = std::atoi(argv[1]), depth = std::atoi(argv[2]);
    if (n < 50 || n > 50000 || depth < 2 || depth > 14) return 1;
    const int unit = 1 << (depth - 1), width = unit + 1;
    constexpr std::int64_t scale = 10000000000LL;
    std::vector<Band> bands;
    for (int h = 2; h <= n; ++h) {
        int shell = n / h;
        int cost = shell > depth ? 0 : 1 << (depth - shell);
        if (!bands.empty() && bands.back().cost == cost) bands.back().last = h;
        else bands.push_back({h,h,cost});
    }
    std::vector<std::int64_t> prefix(static_cast<std::size_t>(n+1)*width);
    std::vector<std::int64_t> sums(width);
    for (int m = 1; m <= n; ++m) {
        auto here = prefix.data() + static_cast<std::size_t>(m)*width;
        auto prev = here - width;
        if (m <= n/(depth+1)) {
            for (int k=0;k<=unit;++k) here[k] = prev[k] + scale;
            continue;
        }
        std::fill(sums.begin(),sums.end(),0);
        for (auto band : bands) {
            if (band.first > m) break;
            int end = std::min(m,band.last);
            auto top = prefix.data() + static_cast<std::size_t>(m+1-band.first)*width;
            auto bottom = prefix.data() + static_cast<std::size_t>(m-end)*width;
            for (int k=band.cost;k<=unit;++k)
                sums[k] += top[k-band.cost]-bottom[k-band.cost];
        }
        for (int k=0;k<=unit;++k) here[k] = prev[k] + sums[k]/(m-1);
    }
    auto final_row = prefix.data() + static_cast<std::size_t>(n)*width;
    for (int k=0;k<=unit;++k)
        std::cout << final_row[k]-final_row[k-width] << '\n';
}
