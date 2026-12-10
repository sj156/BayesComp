# Simplified slice NUTS (Hoffman and Gelman, 2014, Algorithm 2).
# Adapted from the STA5001 Section 10 reproducibility code.
nuts_leapfrog <- function(state, step, target) {
  half <- state$p - step * state$g / 2
  q <- state$q + step * half
  next_target <- target(q)
  list(q = q, p = half - step * next_target$g / 2, U = next_target$U, g = next_target$g)
}
nuts_turns <- function(left, right) {
  chord <- right$q - left$q
  sum(chord * left$p) < 0 || sum(chord * right$p) < 0
}
nuts_merge <- function(old, new) {
  # This is uniform over all eligible leaves, including the initial state.
  total <- old$n + new$n
  choose_new <- new$n > 0L && (old$n == 0L || stats::runif(1) < new$n / total)
  list(n = total, proposal = if (choose_new) new$proposal else old$proposal)
}
nuts_grow <- function(state, direction, height, step, ceiling, target) {
  if (height == 0L) {
    next_state <- nuts_leapfrog(state, direction * step, target)
    energy <- next_state$U + sum(next_state$p^2) / 2
    unsafe <- !is.finite(energy) || energy >= ceiling + 1000
    return(list(left = next_state, right = next_state,
                n = as.integer(!unsafe && energy <= ceiling), proposal = next_state,
                stop = if (unsafe) "energy" else "", work = 1L))
  }
  first <- nuts_grow(state, direction, height - 1L, step, ceiling, target)
  if (nzchar(first$stop)) return(first)
  edge <- if (direction < 0L) first$left else first$right
  second <- nuts_grow(edge, direction, height - 1L, step, ceiling, target)
  work <- first$work + second$work
  if (nzchar(second$stop)) {
    second$work <- work
    return(second)
  }
  left <- if (direction < 0L) second$left else first$left
  right <- if (direction < 0L) first$right else second$right
  pick <- nuts_merge(first, second)
  list(left = left, right = right, n = pick$n, proposal = pick$proposal,
       stop = if (nuts_turns(left, right)) "subtree" else "", work = work)
}
nuts_update_state <- function(state, step, cap, target) {
  state$p <- stats::rnorm(length(state$q))
  ceiling <- state$U + sum(state$p^2) / 2 + stats::rexp(1)
  left <- right <- state
  pick <- list(n = 1L, proposal = state)
  work <- 0L
  reason <- "cap"
  for (height in seq.int(0L, cap - 1L)) {
    direction <- if (stats::runif(1) < 0.5) -1L else 1L
    edge <- if (direction < 0L) left else right
    branch <- nuts_grow(edge, direction, height, step, ceiling, target)
    work <- work + branch$work
    if (nzchar(branch$stop)) {
      reason <- branch$stop
      break
    }
    if (direction < 0L) left <- branch$left else right <- branch$right
    pick <- nuts_merge(pick, branch)
    if (nuts_turns(left, right)) {
      reason <- "outer"
      break
    }
  }
  list(state = pick$proposal, work = work, reason = reason)
}

slice_nuts_step <- function(position, potential, step_size, max_depth = 7L) {
  stopifnot(is.numeric(position), length(position) > 0, all(is.finite(position)),
            is.function(potential), length(step_size) == 1L, is.finite(step_size),
            step_size > 0, length(max_depth) == 1L, is.finite(max_depth),
            max_depth >= 1, max_depth == floor(max_depth))
  initial <- potential(position)
  stopifnot(is.list(initial), length(initial$U) == 1L, is.finite(initial$U),
            is.numeric(initial$g), length(initial$g) == length(position),
            all(is.finite(initial$g)))
  state <- c(list(q = as.numeric(position)), initial)
  update <- nuts_update_state(state, step_size, as.integer(max_depth), potential)
  list(position = update$state$q, steps = update$work, stop = update$reason)
}

finite_chain_precision <- function(transition, stationary, h, n) {
  stopifnot(is.matrix(transition), is.numeric(transition),
            nrow(transition) == ncol(transition), nrow(transition) > 0L,
            length(stationary) == nrow(transition), length(h) == length(stationary),
            is.numeric(stationary), is.numeric(h), all(is.finite(transition)),
            all(transition >= 0), max(abs(rowSums(transition) - 1)) < 1e-10,
            all(is.finite(stationary)), all(stationary > 0),
            abs(sum(stationary) - 1) < 1e-10,
            max(abs(drop(stationary %*% transition) - stationary)) < 1e-10,
            all(is.finite(h)), length(n) == 1L, is.finite(n), n > 0, n == floor(n))
  centered <- h - sum(stationary * h)
  marginal <- sum(stationary * centered^2)
  projection <- matrix(stationary, nrow(transition), ncol(transition), byrow = TRUE)
  solution <- solve(diag(nrow(transition)) - transition + projection, centered)
  long_run <- 2 * sum(stationary * centered * solution) - marginal
  # Tiny negative values can arise through cancellation with periodic kernels.
  if (abs(long_run) <= 100 * .Machine$double.eps * marginal) long_run <- 0
  c(mean = sum(stationary * h), variance = marginal, long_run_variance = long_run,
    mcse = sqrt(long_run / n), ess = if (marginal == 0) NA_real_ else n * marginal / long_run)
}
