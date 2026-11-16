"""Cubic sufficient model for a strict six-word and positive Hermite pencil."""


def build(z3, seed=17):
    solver = z3.SolverFor('QF_NRA')
    solver.set(threads=1, max_memory=2048, timeout=900000, random_seed=seed)
    variables, tags = [], []

    def real(name, positive=False):
        v = z3.Real(name)
        variables.append(v)
        if positive:
            add(v > 0, 'positive')
        return v

    def add(condition, tag):
        solver.add(condition)
        tags.append(tag)

    x = [z3.RealVal(1)] + [real(f'x_{i}', True) for i in range(1, 6)]
    rho = real('rho', True)
    q = [real(f'Q_{i}') for i in range(6)]
    d = [real(f'D_{i}') for i in range(6)]
    order = [0, 5, 1, 4, 2, 3]
    for i, j in zip(order, order[1:]):
        add(x[i] < x[j], 'word_order')
    g0 = [[None for _ in order] for _ in order]
    g1 = [[None for _ in order] for _ in order]
    for a, i in enumerate(order):
        g0[a][a] = d[i]
        g1[a][a] = q[i] - x[i] * d[i]
        for b in range(a + 1, 6):
            j = order[b]
            v = real(f'G0_{a}_{b}')
            g0[a][b] = g0[b][a] = v
            add((x[j] - x[i]) * v == q[i] - q[j], 'divided_difference')
            g1[a][b] = g1[b][a] = q[i] - x[j] * v
    one = z3.RealVal(1)
    B = [[one] + [q[i] for i in order]]
    B += [[q[i]] + g0[a] for a, i in enumerate(order)]

    def factor(matrix, prefix):
        n = len(matrix)
        lower = [[real(f'{prefix}_{i}_{j}', i == j) if j <= i else z3.RealVal(0)
                  for j in range(n)] for i in range(n)]
        for i in range(n):
            for j in range(i + 1):
                add(matrix[i][j] == z3.Sum([lower[i][k] * lower[j][k]
                                          for k in range(j + 1)]), 'cholesky')
        return lower

    lower_B = factor(B, 'LB')
    lower_G1 = factor(g1, 'LH')
    beta = [real(f'beta_{i}') for i in range(6)]
    for i in range(6):
        prev, current, following = x[(i - 1) % 6], x[i], x[(i + 1) % 6]
        add(beta[i] == (prev - current) * (following + rho * current), 'phase_beta')
        add((following - rho * prev + 2 * rho * current) * q[i]
            + beta[i] * d[i] == rho, 'phase_equation')
    assert len(variables) == 88 and len(tags) == len(solver.assertions())
    return solver, dict(variables=variables, tags=tags, states=x, rho=rho,
                        values=q, derivatives=d, order=order, G0=g0, G1=g1,
                        B=B, lower_B=lower_B, lower_G1=lower_G1, beta=beta)
