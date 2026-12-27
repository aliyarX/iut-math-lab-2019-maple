# ==============================================================================
# Lab 08: 2D Forest-Fire Cellular Automaton, Arrays & Animated Plots
# Source: worksheets/lab08-forest-fire-cellular-automaton.mw (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;

# ------------------------------------------------------------------------------
# Exercise 1: Random forest grid initialization (0 = empty, 1 = tree)
# ------------------------------------------------------------------------------
init := proc(n::posint, p::numeric)
    local T, i, j, rando;
    T := Array(1 .. n, 1 .. n, 0);
    for i from 1 to n do
        for j from 1 to n do
            rando := (rand(1 .. 100))() / 100;
            if rando <= p then
                T[i, j] := 1;
            else
                T[i, j] := 0;
            end if;
        end do;
    end do;
    return T;
end proc:

# ------------------------------------------------------------------------------
# Exercise 2: Von Neumann neighbor fire check via zero-padded border array
# ------------------------------------------------------------------------------
firecheck := proc(T, r, c)
    local n, Texpand, i, j;
    n := sqrt(ArrayNumElems(T));
    Texpand := Array(1 .. n + 2, 1 .. n + 2, 0);
    for i from 2 to n + 1 do
        for j from 2 to n + 1 do
            Texpand[i, j] := T[i - 1, j - 1];
        end do;
    end do;
    if Texpand[r + 2, c + 1] = 3 or
       Texpand[r, c + 1] = 3 or
       Texpand[r + 1, c + 2] = 3 or
       Texpand[r + 1, c] = 3 then
        return true;
    else
        return false;
    end if;
end proc:

# ------------------------------------------------------------------------------
# Exercise 3: Full array display and sample 10x10 forest
# ------------------------------------------------------------------------------
interface(rtablesize = infinity);
A := init(10, 0.6);

# ------------------------------------------------------------------------------
# Exercise 4: Ignite cell (r, c) on a copy of T (3 = burning)
# ------------------------------------------------------------------------------
putfire := proc(T, r, c)
    local B;
    B := copy(T);
    B[r, c] := 3;
    return B;
end proc:

A;
putfire(A, 3, 5);

# ------------------------------------------------------------------------------
# Exercise 5: Synchronous cellular automaton update step
#             (1 -> 3 if adjacent to fire, 3 -> 2 ash, 2 -> 0 empty)
# ------------------------------------------------------------------------------
newconfig := proc(T)
    local B, n, i, j;
    B := copy(T);
    n := sqrt(ArrayNumElems(T));
    for i from 1 to n do
        for j from 1 to n do
            if firecheck(T, i, j) and B[i, j] = 1 then
                B[i, j] := 3;
            end if;
            if T[i, j] = 3 then
                B[i, j] := 2;
            end if;
            if T[i, j] = 2 then
                B[i, j] := 0;
            end if;
        end do;
    end do;
    return B;
end proc:

# ------------------------------------------------------------------------------
# Exercise 6: Single-cell rectangle primitive and 2x2 legend test
# ------------------------------------------------------------------------------
with(plots):
with(geometry):
with(plottools):

des := proc(l::posint, c::posint, col)
    rectangle([l, c], [l + 1, c + 1], color = col);
end proc:

display([des(1, 1, red), des(2, 1, green), des(1, 2, grey), des(2, 2, white)],
        axes = none);

# ------------------------------------------------------------------------------
# Exercise 7: Render full forest Array as colored tile grid
# ------------------------------------------------------------------------------
Display := proc(T::Array)
    local i, j, n, S;
    S := NULL;
    n := sqrt(ArrayNumElems(T));
    for i from 1 to n do
        for j from 1 to n do
            if T[i, j] = 0 then
                S := S, des(i, j, white);
            elif T[i, j] = 1 then
                S := S, des(i, j, green);
            elif T[i, j] = 2 then
                S := S, des(i, j, grey);
            else
                S := S, des(i, j, red);
            end if;
        end do;
    end do;
    display([S], scaling = constrained, axes = none);
end proc:

A;
Display(A);
A := putfire(A, 5, 5);
Display(A);

# ------------------------------------------------------------------------------
# Exercise 8: Multi-step forest-fire animation
# ------------------------------------------------------------------------------
animation := proc(n::posint, nb::posint, p::numeric)
    local anime, config, i;
    anime := NULL;
    config := init(n, p);
    anime := anime, Display(config);
    config := putfire(config, floor((n + 1)/2), floor((n + 1)/2));
    anime := anime, Display(config);
    for i from 1 to nb do
        config := newconfig(config);
        anime := anime, Display(config);
    end do;
    display([anime], insequence = true, scaling = constrained);
end proc:

animation(15, 40, 0.65);
