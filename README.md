# CineMatch

A movie recommendation engine written in Odin that explores collaborative filtering and similarity algorithms.


## Running the Project

```bash
odin run .
```

## Current Progress

### 1. User Similarity Using Cosine Similarity

The first component of CineMatch focuses on measuring similarity between users based on their movie ratings.

Each user is represented as a rating vector, where each element corresponds to a movie.

Example:

```text
Lisa Rose    = [2.5, 3.5, 3.0, 3.5, 2.5, 3.0]
Gene Seymour = [3.0, 3.5, 1.5, 5.0, 3.5, 3.0]
```

Missing ratings are represented by `0.0` and excluded from the similarity calculation.

### 2. Cosine Similarity

Cosine similarity measures the angle between two vectors.

Formula:

$$
\text{similarity}(A, B) = \frac{A \cdot B}{\|A\| \times \|B\|}
$$

The implementation only considers movies rated by both users.

### 3. Pairwise User Comparison

The program compares every unique pair of users and calculates their similarity.

For $n$ users, the number of comparisons is:

$$
\frac{n(n-1)}{2}
$$

The current implementation uses nested loops to avoid duplicate comparisons.