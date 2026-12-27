#include "get_unique_values.h"
using namespace Rcpp;
// [[Rcpp::interfaces(r, cpp)]]

// [[Rcpp::export]]
std::vector<int> get_unique_values(const Rcpp::IntegerVector &x, bool na_omit)
{
    std::set<int> s;
    unsigned size = x.size();
    for(unsigned i = 0; i < size; i++) {
        s.insert(x[i]);
    }

    std::vector<int> classes(s.begin(), s.end());

    if (na_omit && !classes.empty() && classes.front() == NA_INTEGER) {
        classes.erase(classes.begin());
    }
    return classes;
}
