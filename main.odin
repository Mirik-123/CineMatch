#+feature dynamic-literals

package main
import "core:fmt"
import "core:math"


User :: struct {
    name: string,
    ratings: []f64,
}

main :: proc() {
    users := [dynamic]User{
        {"Lisa Rose",        []f64{2.5, 3.5, 3.0, 3.5, 2.5, 3.0}},
        {"Gene Seymour",     []f64{3.0, 3.5, 1.5, 5.0, 3.5, 3.0}},
        {"Michael Phillips", []f64{2.5, 3.0, 0.0, 3.5, 0.0, 4.0}},
        {"Claudia Puig",     []f64{0.0, 3.5, 3.0, 4.0, 2.5, 4.5}},
        {"Mick LaSalle",     []f64{3.0, 4.0, 2.6, 3.0, 2.0, 3.0}},
        {"Jack Matthews",    []f64{3.0, 4.0, 0.0, 2.2, 3.5, 3.0}},
        {"Toby",             []f64{0.0, 4.5, 0.0, 4.0, 1.0, 0.0}},
    }

    new_user := User{
        "New User",
        []f64{2.0, 3.5, 2.0, 3.7, 3.0, 4.5},
    }
    append(&users, new_user)

    // Compare every user with every other user.
    for i in 0..<len(users) {
        for j in (i + 1)..<len(users) {
            similarity := cosine_similarity(
                users[i].ratings,
                users[j].ratings,
            )

            fmt.printf(
                "%s <-> %s:\t %.2f\n",
                users[i].name,
                users[j].name,
                similarity,
            )
        }
    }
}

cosine_similarity :: proc(a, b: []f64) -> f64 {
    dot: f64 = 0
    mag_a: f64 = 0
    mag_b: f64 = 0
    count := 0

    if len(a) != len(b) {
        return 0
    }

    for i in 0..<len(a) {
        // Zero means the movie hasn't been rated.
        if a[i] == 0 || b[i] == 0 {
            continue
        }

        dot += a[i] * b[i]
        mag_a += a[i] * a[i]
        mag_b += b[i] * b[i]
        count += 1
    }

    if count == 0 || mag_a == 0 || mag_b == 0 {
        return 0
    }

    return dot / (math.sqrt(mag_a) * math.sqrt(mag_b))
}