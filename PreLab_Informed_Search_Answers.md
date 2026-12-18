# Pre-Lab: Informed Search — Answers

> Draft answers. The pre-lab asks for answers "in your own words", so read them, make sure
> you understand them, and rewrite them in your own style before you submit.

---

## Part 1 · Lecture questions

**1. What is a heuristic? Two examples for path finding.**
A heuristic h(n) is a function that *estimates* how far a state is from the nearest goal. It is
designed for one specific problem, and it must be cheap to compute.
The lecture's path-finding examples: **Manhattan distance** (|dx| + |dy|) and
**Euclidean distance** (straight-line distance).

**2. Shape of the explored region.**
- **UCS:** circles (concentric contours) that grow equally in every direction from the start, because UCS ignores where the goal is.
- **Greedy:** a narrow beam that heads straight for the goal. It can run into dead ends and follow a bad path.
- **A\*:** an ellipse/oval stretched from the start toward the goal. It explores much less than UCS and still finds the optimal path.

**3. Why stop when the goal is *removed*, not when it is *added*?**
When the goal is first added, a cheaper path to it may still be waiting in the frontier
(for example, S→G is added with cost 12 while S→B→D→G, which costs 6, has not been found yet).
Only when G is popped is its f value the smallest in the frontier. That guarantees no cheaper
path exists.

**4. Admissible heuristic: definition and why A\* needs it.**
h is admissible if it never overestimates: 0 ≤ h(n) ≤ h\*(n) for every n, where h\* is the true
cheapest cost to the goal. A\* needs this because an overestimate can make the node on the optimal
path look worse than it is. A\* could then pop a suboptimal goal first and return it.

**5. What goes wrong with A\* graph search, and what fixes it?**
With an explored (closed) set, A\* may expand a node first through a *more expensive* path, mark it
explored, and then skip the cheaper path to it when it arrives later. The result can be
suboptimal even with an admissible heuristic. **Consistency** fixes this:
h(n) ≤ c(n, n′) + h(n′) on every edge. Then f never decreases along a path, so each node is first
expanded through its cheapest path.

---

## Part 3 · Manual exercise

### Exercise 1 · Greedy best-first (f = h)

| Step | Expand (f) | Frontier after this step, lowest f first | Explored |
|---|---|---|---|
| 0 | — | S (5) | — |
| 1 | S (5) | G (0), B (2), A (4) | S |
| 2 | G (0) → **goal popped, stop** | B (2), A (4) | S |

Path **S → G**, cost **12**, nodes expanded **1** (S only).

### Exercise 2 · A\* (f = g + h)

| Step | Expand (f) | Frontier after this step, lowest f first | Explored |
|---|---|---|---|
| 0 | — | S (0+5=5) | — |
| 1 | S (5) | A (1+4=5), B (4+2=6), G (12+0=12) | S |
| 2 | A (5) | B (4+2=6), C (3+4=7), D (7+1=8), G (12+0=12) | S, A |
| 3 | B (6) | D (5+1=6), C (3+4=7), D (7+1=8), G (12+0=12) | S, A, B |
| 4 | D (6) | G (6+0=6), C (3+4=7), D (7+1=8), G (12+0=12) | S, A, B, D |
| 5 | G (6) → **goal popped, stop** | C (7), D (8), G (12) | S, A, B, D |

Path **S → B → D → G**, cost **6**, nodes expanded **4** (S, A, B, D).

Notes:
- In step 3, D appears twice (f=6 via B, f=8 via A). We keep both copies and the cheaper one is popped first.
- In step 4, G appears twice (f=6 and f=12). G is added in step 1, but we only stop when it is **popped** in step 5.

### Exercise 3 · Comparison

| Algorithm | Kind | Frontier ordered by | Path returned | Cost | Nodes expanded |
|---|---|---|---|---|---|
| DFS | Uninformed | Newest first (stack) | S → A → D → G | 8 | 5 |
| BFS | Uninformed | Oldest first (queue) | S → G | 12 | 3 |
| UCS | Uninformed | g | S → B → D → G | 6 | 6 |
| Greedy | Informed | h | S → G | 12 | 1 |
| A\* | Informed | g + h | S → B → D → G | 6 | 4 |

- **Which found the cheapest path?** UCS and A\* (cost 6).
- **Which of those expanded the fewest nodes?** A\*: 4 nodes, compared with 6 for UCS.
- **Which nodes did A\* never expand, and why?** **C** and **E** (and also the second copy of D and the cost-12 copy of G).
  f(C) = 3 + 4 = 7 is already larger than the optimal cost 6. With an admissible h, any path
  through C costs at least 7, so A\* never needed to look at C. E is only reachable through C,
  and both lead to a dead end. UCS expanded C and E because it only looks at g and does not know they lead nowhere.

### Exercise 4 · Is this heuristic safe?

**1. Admissibility (h ≤ h\*)**

| Node | h | h\* | h ≤ h\*? |
|---|---|---|---|
| S | 5 | 6 (S→B→D→G) | ✓ |
| A | 4 | 7 (A→D→G) | ✓ |
| B | 2 | 2 (B→D→G) | ✓ |
| C | 4 | unreachable (∞) | ✓ |
| D | 1 | 1 | ✓ |
| E | 3 | unreachable (∞) | ✓ |
| G | 0 | 0 | ✓ |

Every node satisfies h ≤ h\*, so **h is admissible**.

**2. Consistency (h(n) ≤ c + h(n′))**

| Edge | Check | Result |
|---|---|---|
| S → A | 5 ≤ 1 + 4 = 5 | ✓ (tight) |
| A → D | 4 ≤ 6 + 1 = 7 | ✓ |
| B → D | 2 ≤ 1 + 1 = 2 | ✓ (tight) |

All three edges are consistent.

### Exercise 5 · Heuristic for Pacman

- **Without walls:** |6 − 1| + |4 − 1| = 5 + 3 = **8**. This is the Manhattan distance.
- **Why the real cost can't be smaller:** every move changes x or y by exactly 1, so you need at least
  5 horizontal moves and 3 vertical moves no matter what. Walls only take moves *away*, so they can force
  detours but can never create a shortcut. The real cost is ≥ 8, which makes Manhattan distance an
  **admissible** heuristic (it never overestimates). It is also consistent, because one step changes it by at most 1.
- (The third bullet in the PDF is empty, so it may have been cut off. Ask your instructor which overestimate example Part 4 Q2 refers to.)

---

## Part 4 · Writing

**1. What does A\* know that UCS doesn't, and what does it use that greedy ignores?**
A\* has an estimate h(n) of the remaining distance to the goal, so it prefers nodes that are heading the
right way. UCS has no idea where the goal is. Greedy only looks at h(n). A\* also pays attention to
g(n), the cost already paid to reach the node, so it doesn't follow a path that looks close but was
expensive to get to (like greedy's S→G for cost 12).

**2. Why does overestimating break A\*, but underestimating doesn't?**
If h overestimates a node on the optimal path, that node's f looks larger than the true cost. A\* can
then pop a worse goal first and stop, so the cheaper path is never explored. If h underestimates,
the f of every node on the optimal path is ≤ the optimal cost, so those nodes are always popped before
any more expensive goal. The search may do extra work, but the answer is still optimal.

**3. If h(n) = 0 everywhere, what does A\* become?**
It becomes **Uniform Cost Search**. f(n) = g(n) + 0 = g(n), so the frontier is ordered by path cost
alone, which is exactly UCS. (h = 0 is trivially admissible, so it is still optimal, just slower.)

**4. Heuristic for visiting all four corners (relaxed problem).**
Relax the problem by removing the walls. With no walls, the cheapest way to visit the remaining
corners is to go to the nearest unvisited corner (Manhattan distance), then the next nearest from there, and so on. The
heuristic is the sum of these Manhattan distances. A simpler safe version is the Manhattan distance to the *farthest*
unvisited corner. It never overestimates because removing walls can only make paths shorter
(every real path is still a legal path in the relaxed problem). And Pacman must reach every remaining
corner, so he must at least cover the relaxed cost.
*(Careful: the greedy "nearest corner, then next nearest" sum can overestimate the relaxed optimum in
some cases. The "farthest corner" version, or the exact minimum over all corner orders using Manhattan
distances, is guaranteed admissible.)*

**5. Muddiest point.** *(Your own answer. Write which idea is least clear to you, for example
"why consistency is needed for graph search but admissibility is enough for tree search".)*
