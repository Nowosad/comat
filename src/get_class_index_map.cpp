#include "get_class_index_map.h"
#include <Rcpp.h>

std::map<int, unsigned> get_class_index_map(const std::vector<int> &classes)
{
    if (classes.empty()) {
        Rcpp::stop("Each layer needs at least one class. Supply `classes` for layers with only missing values.");
    }

    std::map<int, unsigned> class_index;
    for (unsigned i = 0; i < classes.size(); i++) {
        class_index.insert(std::make_pair(classes[i], i));
    }
    if (class_index.size() != classes.size()) {
        Rcpp::stop("Class values must be unique within each layer.");
    }
    return class_index;
}
