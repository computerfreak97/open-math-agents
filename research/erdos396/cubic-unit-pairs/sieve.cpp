#include <array>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <gmpxx.h>
#include <iostream>
#include <limits>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;

struct LocalTest {
  int p;
  vector<int> inv;
  vector<array<int, 6>> orbit;
  vector<vector<uint8_t>> allowed, compatible;
  vector<uint8_t> residues;

  LocalTest(int prime, int n2, int n3, int denominator)
      : p(prime), inv(p), orbit(p), allowed(p, vector<uint8_t>(p)),
        compatible(p) {
    auto mod = [this](int n) { return (n % p + p) % p; };
    inv[1] = 1;
    for (int n = 2; n < p; ++n)
      inv[n] = p - (p / n) * inv[p % n] % p;
    vector<vector<bool>> split(p, vector<bool>(p));
    for (int u = 0; u < p; ++u)
      for (int v = 0; v < p; ++v)
        split[mod(-u * u - u * v - v * v)][mod(-u * v % p * (u + v))] = true;
    int inv3 = inv[3], inv27 = inv[27 % p];
    for (int u = 2; u < p; ++u) {
      orbit[u] = {u,
                  mod(1 - u),
                  inv[u],
                  inv[mod(1 - u)],
                  mod((u - 1) * inv[u]),
                  mod(u * inv[mod(u - 1)])};
      for (int t = 2; t < p; ++t) {
        int y = mod(1 - u), r = mod(-u - y * t), s = mod(u * t - 1);
        int B = mod(-r - s), C = r * s % p,
            step = mod(-u * y % p * t % p * (1 - t));
        int linear = mod(C - B * B % p * inv3);
        int constant = mod(2 * B * B % p * B % p * inv27 - B * C % p * inv3);
        int q2 = mod(n2 * inv[denominator % p] % p * step - constant);
        int q3 = mod(n3 * inv[denominator % p] % p * step - constant);
        if (split[linear][q2] && split[linear][q3]) {
          allowed[u][t] = 1;
          compatible[u].push_back(t);
        }
      }
    }
  }
};

bool prime(int p) {
  if (p < 2)
    return false;
  for (int i = 2; i * i <= p; ++i)
    if (p % i == 0)
      return false;
  return true;
}

int main(int argc, char **argv) {
  bool atlas = argc == 4 && string(argv[3]) == "--atlas";
  if (argc != 6 && !atlas) {
    cerr << "usage: sieve table largest_support_prime n2 n3 denominator, or "
            "--atlas\n";
    return 1;
  }
  int cutoff = stoi(argv[2]);
  vector<array<int, 3>> shapes;
  if (atlas) {
    if (cutoff < 19)
      return 1;
    for (int last = 3; last <= 18; ++last)
      for (int first = 1; first < last; ++first)
        for (int middle = first + 1; middle < last; ++middle)
          if (gcd(last, gcd(first, middle)) == 1 &&
              pair(first, middle) <= pair(last - middle, last - first))
            shapes.push_back({middle, last, first});
  } else {
    shapes.push_back({stoi(argv[3]), stoi(argv[4]), stoi(argv[5])});
  }
  auto [n2, n3, den] = shapes.front();
  vector<LocalTest> tests;
  for (int p = max(cutoff + 1, 5); p <= 223; ++p)
    if (prime(p) && den % p != 0)
      tests.emplace_back(p, n2, n3, den);
  if (tests.size() < 4)
    return 1;
  ifstream input(argv[1]);
  if (!input)
    return 1;
  string line;
  vector<pair<string, string>> values;
  while (getline(input, line)) {
    if (line.empty() || line[0] == '#')
      continue;
    string a, b, c, token;
    istringstream stream(line);
    if (!(stream >> token >> a >> token >> b >> token >> c))
      return 2;
    mpz_class num(a), other(b), denom(c);
    if (num + other != denom || num <= 0 || other < num)
      return 2;
    values.emplace_back(a, c);
    for (auto &test : tests) {
      int p = test.p, x = mpz_fdiv_ui(num.get_mpz_t(), p) *
                          test.inv[mpz_fdiv_ui(denom.get_mpz_t(), p)] % p;
      if (x < 2)
        return 3;
      test.residues.push_back(x);
    }
  }
  using Index = int32_t;
  const size_t n = values.size();
  if (!n || n * 6 > numeric_limits<Index>::max())
    return 4;
  vector<Index> heads(size_t(tests[0].p) * tests[1].p * tests[2].p * tests[3].p,
                      -1),
      next(6 * n);
  auto bucket = [&](int a, int b, int c, int d) {
    return ((size_t(a) * tests[1].p + b) * tests[2].p + c) * tests[3].p + d;
  };
  for (size_t j = 0; j < n; ++j)
    for (int v = 0; v < 6; ++v) {
      auto res = [&](int k) { return tests[k].orbit[tests[k].residues[j]][v]; };
      size_t key = bucket(res(0), res(1), res(2), res(3)), id = j * 6 + v;
      next[id] = heads[key];
      heads[key] = id;
    }
  for (auto shape : shapes) {
    n2 = shape[0];
    n3 = shape[1];
    den = shape[2];
    if (shape != shapes.front()) {
      for (auto &test : tests) {
        LocalTest replacement(test.p, n2, n3, den);
        test.allowed.swap(replacement.allowed);
        test.compatible.swap(replacement.compatible);
      }
    }
    cout << "shape 0 " << den << " " << n2 << " " << n3 << "\n";
    uint64_t active = 0, joined = 0, survivors = 0;
    for (size_t i = 0; i < n; ++i) {
      bool viable = true;
      for (auto &test : tests)
        if (test.compatible[test.residues[i]].empty()) {
          viable = false;
          break;
        }
      if (!viable)
        continue;
      ++active;
      for (auto a : tests[0].compatible[tests[0].residues[i]])
        for (auto b : tests[1].compatible[tests[1].residues[i]])
          for (auto c : tests[2].compatible[tests[2].residues[i]])
            for (auto d : tests[3].compatible[tests[3].residues[i]])
              for (Index idx = heads[bucket(a, b, c, d)]; idx >= 0;
                   idx = next[idx]) {
                ++joined;
                size_t j = idx / 6;
                int v = idx % 6;
                bool passes = true;
                for (size_t k = 4; k < tests.size(); ++k) {
                  auto &test = tests[k];
                  if (!test.allowed[test.residues[i]]
                                   [test.orbit[test.residues[j]][v]]) {
                    passes = false;
                    break;
                  }
                }
                if (passes) {
                  ++survivors;
                  cout << "survivor " << values[i].first << "/"
                       << values[i].second << " " << values[j].first << "/"
                       << values[j].second << " symmetry " << v << "\n";
                }
              }
    }
    cout << "support " << cutoff << " offsets 0 1 " << n2 << "/" << den << " "
         << n3 << "/" << den << " input " << n << " candidate_slots "
         << 6 * n * n << " active_first " << active << " four_prime_join "
         << joined << " survivors " << survivors << " sieve_primes "
         << tests.size() << "\n";
    cout.flush();
  }
}
