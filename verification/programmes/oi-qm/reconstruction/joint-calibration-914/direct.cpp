// F1-A2. Exhaust the effective preparations using the physical recurrence.
// No branch of the trajectory calculation depends on a service test.
#include <array>
#include <climits>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

namespace {
using Count = std::uint64_t;
constexpr Count domain = 1953125;
constexpr Count attempts = 48828125;
constexpr Count bytes = (domain + 7) / 8;
static_assert(CHAR_BIT == 8 && sizeof(int) >= 4);
static_assert(bytes == 244141 && attempts == 25 * domain);

Count active_index = 0;
int active_row = -1;

void check(bool ok, const char* reason) {
    if (!ok) throw std::runtime_error(reason);
}

void increment(Count& n, Count limit = domain) {
    check(n < limit, "counter exceeded bound");
    ++n;
}

bool field(int a) { return static_cast<unsigned>(a) < 5; }

int residue(int a) {
    const int r = a % 5;
    return r < 0 ? r + 5 : r;
}

int g(int a) {
    const int u = residue(a);
    return u * u * u % 5;
}

using Tuple = std::array<int, 9>;  // p q u v w z C d D
using Stock = std::array<int, 12>;

Count encode(const Tuple& t) {
    Count i = 0;
    for (int a : t) {
        check(field(a), "tuple outside field");
        i = 5 * i + a;
    }
    check(i < domain, "index outside domain");
    return i;
}

Tuple decode(Count i) {
    Tuple t{};
    for (int j = 8; j >= 0; --j) {
        t[j] = static_cast<int>(i % 5);
        i /= 5;
    }
    check(i == 0, "excess base-five digit");
    return t;
}

// Each inverse step uses g(g(a)) = a. Three even-slice tail
// coordinates are fixed here, before introducing either label.
Stock lift(const Tuple& t) {
    const auto [p, q, u, v, w, z, C, d, D] = t;
    constexpr int ad1 = 0, ad3 = 0, ad5 = 0;
    const int aR = residue(g(w + z) - C);
    const int bH = residue(g(p + aR) - w);
    const int bF = residue(g(aR + q + ad1) - z);
    const int d2_1 = residue(g(d + ad1) - z);
    const int bd2 = residue(g(ad1 + ad3) - d2_1);
    const int d3_2 = residue(g(D + d2_1) - d);
    const int d4_1 = residue(g(d3_2 + ad3) - d2_1);
    const int bd4 = residue(g(ad3 + ad5) - d4_1);
    return {u, p, bH, aR, bF, q, v, ad1, bd2, ad3, bd4, ad5};
}

enum Site { S, h1, h2, H, R, F, f1, f2, d1, d2, d3, d4, d5, Y, sites };
constexpr int neighbors[sites][3] = {
    {h1, f1, -1}, {S, h2, -1}, {h1, H, -1}, {h2, R, -1},
    {H, F, -1}, {R, f2, d1}, {S, f2, -1}, {f1, F, -1},
    {F, d2, -1}, {d1, d3, -1}, {d2, d4, -1}, {d3, d5, -1},
    {d4, Y, -1}, {d5, -1, -1}
};

void admit_graph() {
    static_assert(sites == 14);
    constexpr int edges[14][2] = {
        {S,h1}, {h1,h2}, {h2,H}, {H,R}, {R,F},
        {S,f1}, {f1,f2}, {f2,F},
        {F,d1}, {d1,d2}, {d2,d3}, {d3,d4}, {d4,d5}, {d5,Y}
    };
    int expected[sites][sites]{};
    for (const auto& e : edges) {
        ++expected[e[0]][e[1]];
        ++expected[e[1]][e[0]];
    }
    for (int i = 0; i < sites; ++i) {
        int seen[sites]{};
        check(neighbors[i][0] >= 0, "empty adjacency row");
        for (int j : neighbors[i]) {
            check(j >= -1 && j < sites && i != j, "invalid neighbor");
            if (j >= 0) ++seen[j];
        }
        for (int j = 0; j < sites; ++j)
            check(seen[j] == expected[i][j] && seen[j] <= 1, "wrong graph");
    }
}

using Slice = std::array<int, sites>;
struct History {
    Slice at[9];  // slot 0 holds tick -1
    Slice& tick(int t) { return at[t + 1]; }
    const Slice& tick(int t) const { return at[t + 1]; }
    int pair(int site, int t) const {
        return 5 * tick(t)[site] + tick(t - 1)[site];
    }
};
using Batch = std::array<History, 25>;  // row 5*x+y

void start(History& a, const Stock& s, int x, int y) {
    //              S  h1    h2    H     R     F     f1    f2    d1    d2    d3    d4     d5     Y
    a.tick(-1) = { 0, s[0], 0,    s[2], 0,    s[4], s[6], 0,    0,    s[8], 0,    s[10], 0,     y };
    a.tick(0)  = { x, 0,    s[1], 0,    s[3], 0,    0,    s[5], s[7], 0,    s[9], 0,     s[11], 0 };
    const Slice& b = a.tick(-1);
    const Slice& c = a.tick(0);
    const Stock back{b[h1], c[h2], b[H], c[R], b[F], c[f2], b[f1],
                     c[d1], b[d2], c[d3], b[d4], c[d5]};
    check(back == s && c[S] == x && b[Y] == y, "initial coordinates");
    check((b[S] | b[h2] | b[R] | b[f2] | b[d1] | b[d3] | b[d5] |
           c[h1] | c[H] | c[F] | c[f1] | c[d2] | c[d4] | c[Y]) == 0,
          "opposite sector");
}

void evolve(History& a) {
    unsigned recorded = 1;  // tick 0
    for (int t = 0; t < 7; ++t) {
        const Slice& previous = a.tick(t - 1);
        const Slice& current = a.tick(t);
        Slice& next = a.tick(t + 1);
        for (int i = 0; i < sites; ++i) {
            const int* n = neighbors[i];
            unsigned sum = current[n[0]];
            if (n[1] >= 0) sum += current[n[1]];
            if (n[2] >= 0) sum += current[n[2]];
            // 0 <= sum <= 12 and 1 <= sum^3 + 5 - lag <= 1733.
            next[i] = (sum * sum * sum + 5u - previous[i]) % 5u;
            check(field(next[i]), "noncanonical update");
        }
        recorded |= 1u << (t + 1);
    }
    check(recorded == 255u, "incomplete history");
}

Tuple extract(const History& a) {
    return {a.tick(0)[h2], a.tick(0)[f2], a.tick(-1)[h1], a.tick(-1)[f1],
            a.tick(1)[H], a.tick(1)[F], a.tick(2)[R], a.tick(2)[d1], a.tick(3)[d2]};
}

void physical(Batch& batch, const Tuple& t, const Stock& s, Count& runs) {
    for (int a : s) check(field(a), "stock outside field");
    unsigned mask = 0;
    for (int x = 0; x < 5; ++x) {
        for (int y = 0; y < 5; ++y) {
            active_row = 5 * x + y;
            History& a = batch[active_row];
            start(a, s, x, y);
            evolve(a);
            check(extract(a) == t, "physical extraction");
            const int row = 5 * a.tick(0)[S] + a.tick(-1)[Y];
            check(row == active_row && !(mask & (1u << row)), "input repeated or misplaced");
            mask |= 1u << row;
            increment(runs, attempts);
        }
    }
    active_row = -1;
    check(mask == (1u << 25) - 1, "incomplete label support");
}

// A decoder stores the first row for each pair, plus one for the empty
// sentinel. Any disagreement invalidates that cut on the pooled support.
struct Decoder {
    std::array<int, 25> first{};
    int left = -1, right = -1, shared = -1;
    bool exact() const { return left == -1; }
    void observe(int key, int row, bool target_y) {
        check(key >= 0 && key < 25, "pair outside alphabet");
        const int old = first[key] - 1;
        if (old < 0) {
            first[key] = row + 1;
        } else if (exact() && (target_y ? old % 5 != row % 5 : old / 5 != row / 5)) {
            left = old;
            right = row;
            shared = key;
        }
    }
};

struct Prefix {
    int tick = -1, site = -1, ref = -1, row = -1;
    bool ignorant() const { return tick < 0; }
    void compare(const Batch& b, int i, int anchor, int t, int at) {
        if (b[i].pair(at, t) != b[anchor].pair(at, t) && ignorant()) {
            tick = t;
            site = at;
            ref = anchor;
            row = i;
        }
    }
};

struct Services {
    Prefix before_x, before_y;
    Decoder archive[8], f3, f7;
    bool p, h, u, j;
};

Services readout(const Batch& batch) {
    Services r{};
    for (int i = 0; i < 25; ++i) {
        const History& a = batch[i];
        // Compare complete pairs at both recipients to a single reference
        // history per conditional class, keeping the other label fixed.
        for (int t = 0; t <= 6; ++t) {
            if (t <= 2) {
                r.before_x.compare(batch, i, i % 5, t, H);
                r.before_x.compare(batch, i, i % 5, t, F);
            }
            r.before_y.compare(batch, i, i - i % 5, t, H);
            r.before_y.compare(batch, i, i - i % 5, t, F);
        }
        for (int t = 3; t <= 7; ++t) r.archive[t].observe(a.pair(H, t), i, false);
        r.f3.observe(a.pair(F, 3), i, false);
        r.f7.observe(a.pair(F, 7), i, true);
    }
    r.p = r.before_x.ignorant() && r.archive[3].exact() && r.f3.exact();
    r.h = r.p && r.archive[4].exact() && r.archive[5].exact()
              && r.archive[6].exact() && r.archive[7].exact();
    r.u = r.p && r.before_y.ignorant() && r.f7.exact();
    r.j = r.h && r.u;
    return r;
}

// These diagnostics have no role in the four direct decisions.
struct Diagnostics {
    std::array<bool, 5> stage{};
    int A = -1, exceptional_x = -1, changed = 0;
};

Diagnostics diagnose(const Batch& batch, const Services& r, int D) {
    Diagnostics out{};
    out.stage[0] = true;
    out.stage[1] = r.u;
    if (r.u) {
        out.A = residue(batch[0].tick(6)[f2] + batch[0].tick(6)[R]);
        unsigned images = 0;
        for (int x = 0; x < 5; ++x) {
            const int e = batch[5*x].tick(4)[d1];
            const int B = batch[5*x].tick(5)[F];
            images |= 1u << e;
            if (e == out.A) out.exceptional_x = x;
            if (B != D) ++out.changed;
            for (int y = 0; y < 5; ++y) {
                active_row = 5*x + y;
                const History& a = batch[active_row];
                check(a.tick(5)[F] == B, "U with F5 dependent on y");
                check(a.tick(4)[d1] == e, "U with e dependent on y");
                check(residue(a.tick(6)[f2] + a.tick(6)[R]) == out.A, "U with varying A");
                check(e == out.A || B == D, "U with F5 different from D off exception");
            }
        }
        active_row = -1;
        check(images == 31u && field(out.exceptional_x), "U with nonbijective e");
        check(out.changed <= 1, "U with multiple changes");
        out.stage[2] = out.changed == 1;
    }
    out.stage[3] = out.stage[2] && r.archive[4].exact() && r.archive[5].exact();
    out.stage[4] = out.stage[3] && r.archive[6].exact() && r.archive[7].exact();
    check(out.stage[4] == r.j, "stage 4 and J differ");
    return out;
}

std::ofstream writer(const std::string& name) {
    std::ofstream out;
    out.exceptions(std::ios::badbit | std::ios::failbit);
    out.open(name, std::ios::binary | std::ios::trunc);
    out << std::boolalpha;
    return out;
}

template<class Values>
void array_json(std::ostream& out, const Values& values) {
    out << '[';
    bool comma = false;
    for (auto value : values) {
        if (comma) out << ',';
        out << value;
        comma = true;
    }
    out << ']';
}

void pair_json(std::ostream& out, int key) {
    out << '[' << key / 5 << ',' << key % 5 << ']';
}

void clash_json(std::ostream& out, const Decoder& d, bool target_y) {
    check(!d.exact() && d.right >= 0, "missing collision");
    check(target_y ? d.left % 5 != d.right % 5 : d.left / 5 != d.right / 5,
          "collision labels equal");
    out << "{\"xy\":[";
    pair_json(out, d.left);
    out << ',';
    pair_json(out, d.right);
    out << "],\"pair\":";
    pair_json(out, d.shared);
    out << '}';
}

void leak_json(std::ostream& out, const Batch& b, const Prefix& p) {
    out << "{\"site\":\"" << (p.site == H ? "H" : "F") << "\",\"tick\":" << p.tick
        << ",\"xy\":[";
    pair_json(out, p.ref);
    out << ',';
    pair_json(out, p.row);
    out << "],\"pairs\":[";
    pair_json(out, b[p.ref].pair(p.site, p.tick));
    out << ',';
    pair_json(out, b[p.row].pair(p.site, p.tick));
    out << "]}";
}

void controls() {
    Count runs = 0;
    Batch b{};
    const Tuple zero{};
    const Stock blank{};
    check(lift(zero) == blank, "zero lift");
    physical(b, zero, blank, runs);
    const Services u = readout(b);
    const Diagnostics du = diagnose(b, u, zero[8]);
    check(u.p && u.u && !u.h && !u.j && du.stage[1] && !du.stage[2], "U witness duties");
    for (int t = 3; t <= 6; ++t) check(u.archive[t].exact(), "U archive through 6");
    check(!u.archive[7].exact(), "U must lose archive at 7");
    for (int i = 0; i < 25; ++i) {
        active_row = i;
        const int x = i / 5, y = i % 5, t = g(x);
        const History& a = b[i];
        check(a.tick(1)[h1] == t && a.tick(1)[f1] == t && a.tick(1)[Y] == residue(-y),
              "U tick 1");
        check(a.tick(2)[h2] == x && a.tick(2)[f2] == x && a.tick(2)[S] == residue(2*x),
              "U tick 2");
        check(a.tick(3)[h1] == t && a.tick(3)[f1] == t && a.tick(3)[H] == t &&
              a.tick(3)[F] == t, "U tick 3");
        check(a.tick(4)[S] == x && a.tick(4)[h2] == residue(2*x) &&
              a.tick(4)[f2] == residue(2*x) && a.tick(4)[R] == residue(3*x) &&
              a.tick(4)[d1] == x && a.tick(4)[d3] == residue(-g(y)), "U tick 4");
        check(a.tick(5)[h1] == t && a.tick(5)[f1] == t && a.tick(5)[H] == residue(-t) &&
              a.tick(5)[F] == 0 && a.tick(5)[d2] == g(x - g(y)), "U tick 5");
        check(a.tick(6)[h2] == residue(-2*x) && a.tick(6)[f2] == residue(-x) &&
              a.tick(6)[R] == x && a.tick(6)[d1] == residue(-g(y)) &&
              a.pair(H, 6) == residue(-t), "U tick 6");
        check(a.tick(7)[H] == 0 && a.tick(7)[F] == residue(-y), "U tick 7");
    }

    active_row = -1;
    const Tuple retained{1,0,4,0,1,0,2,2,0};
    const Stock fixed{4,1,4,4,4,0,0,0,2,0,3,0};
    active_index = encode(retained);
    check(lift(retained) == fixed, "H lift");
    physical(b, retained, fixed, runs);
    const Services h = readout(b);
    check(h.p && h.h && !h.u && !h.j && h.before_y.ignorant() && !h.f7.exact(),
          "H witness duties");
    unsigned f5_images = 0;
    for (int i = 0; i < 25; ++i) {
        active_row = i;
        const int x = i / 5, t = g(x - 1), r = residue(g(x + 1) + 1);
        const History& a = b[i];
        check(a.tick(1)[d2] == 3 && a.tick(1)[d4] == 2 && a.tick(2)[d3] == 0,
              "H delay");
        check(a.tick(3)[H] == residue(-t) && a.tick(3)[F] == t &&
              a.tick(5)[H] == residue(4 + 3*g(r)) && a.tick(5)[F] == r &&
              a.tick(7)[H] == r, "H codes");
        f5_images |= 1u << a.tick(5)[F];
    }
    check(f5_images == 31u && runs == 50, "physical controls coverage");
    check(b[h.f7.left].pair(F, 7) == h.f7.shared && b[h.f7.right].pair(F, 7) == h.f7.shared,
          "H actuator collision");

    active_row = -1;
    // Synthetic histories exercise only local observation and its pooling.
    Batch good{};
    for (int i = 0; i < 25; ++i) {
        good[i].tick(3)[H] = good[i].tick(5)[H] = good[i].tick(7)[H] = i / 5;
        good[i].tick(3)[F] = i / 5;
        good[i].tick(7)[F] = i % 5;
    }
    const Services lag = readout(good);
    check(lag.j && lag.archive[4].exact() && lag.archive[6].exact(), "lag-only record");
    Batch collision = good;
    for (int x = 0; x < 5; ++x) {
        unsigned image = 0;
        for (int y = 0; y < 5; ++y) {
            const int value = residue(x + y);
            collision[5*x+y].tick(7)[F] = value;
            image |= 1u << value;
        }
        check(image == 31u, "conditional synthetic read");
    }
    const Services pooled = readout(collision);
    check(pooled.h && pooled.before_y.ignorant() && !pooled.f7.exact() &&
          !pooled.u && !pooled.j, "synthetic pooled collision");
    Batch leak = good;
    for (int i = 0; i < 25; ++i) {
        leak[i].tick(2)[F] = i / 5;
        leak[i].tick(6)[H] = i % 5;
    }
    const Services bad = readout(leak);
    for (int t = 3; t <= 7; ++t) check(bad.archive[t].exact(), "synthetic archive");
    check(bad.f3.exact() && bad.f7.exact() && bad.before_x.tick == 2 &&
          bad.before_x.site == F && bad.before_y.tick == 6 && bad.before_y.site == H &&
          !bad.p && !bad.u && !bad.j, "prefix leaks");

    auto out = writer("direct-controls.json");
    out << "{\"passed\":true,\"physical_trajectories\":" << runs
        << ",\"zero_stock\":{\"P\":true,\"H\":false,\"U\":true,\"J\":false,"
           "\"codes_checked\":true,\"F7\":\"-y\",\"archive_through_6\":true,\"stages\":";
    array_json(out, du.stage);
    out << ",\"H7_collision\":";
    clash_json(out, u.archive[7], false);
    out << "},\"retention_stock\":{\"P\":true,\"H\":true,\"U\":false,\"J\":false,"
           "\"codes_checked\":true,\"F5_distinct\":5,\"effective\":";
    array_json(out, retained);
    out << ",\"F7_collision\":";
    clash_json(out, h.f7, true);
    out << "},\"synthetic\":{\"lag_only_4_and_6\":true,\"exact_given_x\":true,"
           "\"pooled_F7_collision\":";
    clash_json(out, pooled.f7, true);
    out << ",\"leak_x\":";
    leak_json(out, leak, bad.before_x);
    out << ",\"leak_y\":";
    leak_json(out, leak, bad.before_y);
    out << "}}\n";
    out.close();
}

void decoder_json(std::ostream& out, const Decoder& d, bool target_y) {
    check(d.exact(), "ambiguous witness decoder");
    out << '[';
    bool comma = false;
    for (int key = 0; key < 25; ++key) {
        const int row = d.first[key] - 1;
        if (row < 0) continue;
        if (comma) out << ',';
        out << '[' << key / 5 << ',' << key % 5 << ',' << (target_y ? row % 5 : row / 5) << ']';
        comma = true;
    }
    out << ']';
}

void views_json(std::ostream& out, const History& a, int site) {
    out << '[';
    for (int t = 0; t <= 7; ++t) {
        if (t) out << ',';
        pair_json(out, a.pair(site, t));
    }
    out << ']';
}

void witness(const Tuple& t, const Stock& stock, const Batch& batch,
             const Services& r, const Diagnostics& d) {
    check(r.j && d.stage[4] && d.changed == 1, "invalid witness");
    auto out = writer("witness.json");
    out << "{\"index\":" << encode(t) << ",\"effective\":";
    array_json(out, t);
    out << ",\"stock\":";
    array_json(out, stock);
    out << ",\"A\":" << d.A << ",\"D\":" << t[8] << ",\"exceptional_x\":" << d.exceptional_x
        << ",\"ignorance_x_0_to_2\":" << r.before_x.ignorant()
        << ",\"ignorance_y_0_to_6\":" << r.before_y.ignorant()
        << ",\"slice_order\":[\"S\",\"h1\",\"h2\",\"H\",\"R\",\"F\",\"f1\",\"f2\","
           "\"d1\",\"d2\",\"d3\",\"d4\",\"d5\",\"Y\"],\"attempts\":[";
    for (int i = 0; i < 25; ++i) {
        const History& a = batch[i];
        if (i) out << ',';
        out << "{\"x\":" << i / 5 << ",\"y\":" << i % 5 << ",\"a\":";
        array_json(out, a.tick(0));
        out << ",\"b\":";
        array_json(out, a.tick(-1));
        out << ",\"e\":" << a.tick(4)[d1] << ",\"eta\":" << a.tick(4)[d3] << ",\"H\":";
        views_json(out, a, H);
        out << ",\"F\":";
        views_json(out, a, F);
        out << '}';
    }
    out << "],\"decoders\":{";
    for (int tick = 3; tick <= 7; ++tick) {
        out << "\"H" << tick << "\":";
        decoder_json(out, r.archive[tick], false);
        out << ',';
    }
    out << "\"F3\":";
    decoder_json(out, r.f3, false);
    out << ",\"F7\":";
    decoder_json(out, r.f7, true);
    out << "}}\n";
    out.close();
}

struct Membership {
    std::vector<unsigned char> bits = std::vector<unsigned char>(bytes, 0);
    Count count = 0;
    void mark(Count i, bool present) {
        if (present) {
            const unsigned bit = 1u << (i % 8);
            unsigned char& block = bits[i / 8];
            check((block & bit) == 0, "duplicate membership");
            block |= bit;
            increment(count);
        }
    }
    void save(const std::string& name) const {
        check(bits.size() == bytes && (bits.back() >> (domain % 8)) == 0, "bitmap padding");
        auto out = writer(name + ".bin");
        out.write(reinterpret_cast<const char*>(bits.data()), bits.size());
        out.close();
    }
};

void production() {
    Membership p, h, u, j;
    std::array<Membership, 5> stages;
    Count tuples = 0, trajectories = 0, checked_u = 0;
    std::array<Count, 5> at_exception{}, changed_at_exception{};
    Count first_hit = domain;
    Batch batch{};
    for (Count index = 0; index < domain; ++index) {
        active_index = index;
        const Tuple t = decode(index);
        check(index == tuples && encode(t) == index, "tuple order or round trip");
        const Stock stock = lift(t);
        physical(batch, t, stock, trajectories);
        const Services r = readout(batch);
        p.mark(index, r.p);
        h.mark(index, r.h);
        u.mark(index, r.u);
        j.mark(index, r.j);
        check(r.p && r.before_y.ignorant(), "physical first arrival or prefix contradiction");
        const Diagnostics d = diagnose(batch, r, t[8]);
        for (int k = 0; k <= 4; ++k) stages[k].mark(index, d.stage[k]);
        if (r.u) {
            increment(checked_u);
            increment(at_exception[d.exceptional_x]);
            if (d.changed) increment(changed_at_exception[d.exceptional_x]);
        }
        if (r.j && first_hit == domain) {
            first_hit = index;
            witness(t, stock, batch, r, d);
        }
        increment(tuples);
    }
    check(tuples == domain && trajectories == attempts && stages[0].count == domain,
          "physical coverage");
    check((j.count == 0) == (first_hit == domain), "first witness presence");
    check(checked_u == u.count && stages[1].bits == u.bits, "U diagnostics coverage");
    check(stages[4].bits == j.bits, "stage 4 bitmap differs from J");

    std::array<Count, 5> counts{};
    std::array<Count, 4> drops{};
    int empty = -1;
    for (int k = 0; k <= 4; ++k) {
        counts[k] = stages[k].count;
        if (k > 0) {
            check(counts[k-1] >= counts[k], "stage sizes increase");
            drops[k-1] = counts[k-1] - counts[k];
        }
        if (empty < 0 && counts[k] == 0) empty = k;
        stages[k].save("stage" + std::to_string(k));
    }
    p.save("P");
    h.save("H");
    u.save("U");
    j.save("J");
    auto out = writer("direct.json");
    out << "{\"P\":" << p.count << ",\"H\":" << h.count << ",\"U\":" << u.count
        << ",\"J\":" << j.count << ",\"tuples\":" << tuples << ",\"trajectories\":" << trajectories
        << ",\"stages\":";
    array_json(out, counts);
    out << ",\"drops\":";
    array_json(out, drops);
    out << ",\"first_empty_stage\":";
    if (empty < 0) out << "null";
    else out << empty;
    out << ",\"first_J_index\":";
    if (first_hit == domain) out << "null";
    else out << first_hit;
    out << ",\"complete_pair_masks\":" << tuples << ",\"extractions\":" << trajectories
        << ",\"stage4_equals_J\":true,\"release_checked\":" << checked_u
        << ",\"U_by_x_where_e_equals_A\":";
    array_json(out, at_exception);
    out << ",\"U_by_x_where_F5_differs_from_D\":";
    array_json(out, changed_at_exception);
    out << "}\n";
    out.close();
}
}  // namespace

int main(int argc, char** argv) {
    try {
        check(argc == 2, "expected controls or production");
        admit_graph();
        const std::string mode(argv[1]);
        if (mode == "controls") controls();
        else if (mode == "production") production();
        else throw std::runtime_error("invalid mode");
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "direct failure, index " << active_index << ", row " << active_row
                  << ", " << e.what() << '\n';
        return 1;
    }
}
