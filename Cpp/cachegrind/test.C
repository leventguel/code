#include <cstdarg>
#include <cstddef>
#include <iostream>
#include <list>
#include <vector>
#include <limits>


typedef std::size_t idx_t;
const idx_t MAX_IDX { std::numeric_limits<size_t>::max() };
const idx_t MAX_TEST_SIZE { 10000000 };


/* cache friendly list */
template<typename T>
class DoublyLinkedList {
private:
  std::vector<T> elements;
  std::vector<idx_t> prev;
  std::vector<idx_t> next;
  idx_t head;
  idx_t tail;
  idx_t size_;
  std::vector<bool> valid;

public:
  DoublyLinkedList(): elements({}),  prev({}),  next({}), head(MAX_IDX), tail(MAX_IDX), size_(0)
  {}

  idx_t push_front(const T& value) {

    idx_t last_elem { this->elements.size() };
    this->elements.push_back(value);
    valid.push_back(true);

    if (this->head == MAX_IDX) { // empty
      this->tail = last_elem;
      next.push_back(MAX_IDX);
      prev.push_back(MAX_IDX);
    }
    else {
      next[head] = last_elem;
      next.push_back(MAX_IDX);
      prev.push_back(head);
    }

    this->head = last_elem;
    this->size_++;

    return last_elem;
  }

  idx_t push_back(const T& value) {
    return 0;
  }

  bool is_valid(idx_t idx) {
    return valid[idx];
  }

  idx_t query(idx_t idx) {
    if (!this->is_valid(idx) || idx <= this->size() ) { return MAX_IDX; }
    return this->elements[idx];
  }

  idx_t size() const {
    return this->size_;
  }

  void remove(idx_t idx) {
    if (!this->is_valid(idx) || idx <= this->size() ) { return; }

    valid[idx] = false;

    idx_t p = prev[idx];
    idx_t n = next[idx];

    prev[n] = p;
    next[p] = n;

    this->size_--;

    return;
  }

  void print() const {
    idx_t current = head;

    while (current != MAX_IDX) {
      std::cout << elements[current] << " ";
      current = prev[current];
    }

    std::cout << std::endl;
  }
};

void test_std_list() {
  std::list<std::size_t> list {};
  std::vector<std::list<std::size_t>::iterator> added;
  std::vector<std::size_t> f;

  std::size_t i;
  for (i = 0; i < MAX_TEST_SIZE; i++) {
    // pick a random whole number between 0 and 1
    int r = rand() % 3;

    if (r == 0) {
      std::size_t v = rand();
      list.push_front(v);
      added.push_back(list.begin());
    }
    if (r == 1 && list.size() > 0) {
      // query
      std::size_t idx = rand() % added.size();
      std::list<std::size_t>::iterator it = added[idx];
      f.push_back(*it);
    }
    else if (list.size() > 0) {
      std::size_t idx = rand() % added.size();
      std::list<std::size_t>::iterator it = added[idx];
      list.erase(it);
    }
  }

}

void test_my_list() {
  DoublyLinkedList<int> list {};

  std::size_t i;
  for (i = 0; i < MAX_TEST_SIZE; i++) {
    // pick a random whole number between 0 and 1
    int r = rand() % 3;

    //std::cout << "r: " << r << "\n";

    if (r == 0) {
      std::size_t v = rand();
      list.push_front(v);
    }
    if (r == 1 && list.size() > 0) {
      // query
      std::size_t idx = rand() % list.size();
      //std::cout << "query " << idx << "\n";
      list.query(idx);
    }
    else if (list.size() > 0) {
      std::size_t idx = rand() % list.size();
      //std::cout << "remove " << idx << "\n";
      list.remove(idx);
    }
  }
}

int main() {

  //test_my_list();
  test_std_list();

  return 0;
}
