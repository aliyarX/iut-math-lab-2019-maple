# ==============================================================================
# Lab 10: Matrix Traversal, Custom Row Operations, Gauss-Jordan Elimination &
#         Tridiagonal Matrices
# Source: worksheets/lab10-matrix-operations-gauss-jordan-tridiagonal.mw
#         (Maple 17.0)
# Course: Maple Programming Lab — Dr. Amir Hashemi (IUT)
# ==============================================================================

restart;
with(LinearAlgebra):

# ------------------------------------------------------------------------------
# Exercise 1: First nonzero row index in each column (top-to-bottom scan)
# ------------------------------------------------------------------------------
f1 := proc(A)
    local rd, cd, L, i, j;
    rd := RowDimension(A);
    cd := ColumnDimension(A);
    L := NULL;
    for i from 1 to cd do
        for j from 1 to rd do
            if A[j, i] <> 0 then
                L := L, j;
                break;
            fi;
        od;
    od;
    return([L]);
end:

A := Matrix(3, 3, [[0, 1, 0], [0, 0, 1], [1, 1, 0]]);
f1(A);

# ------------------------------------------------------------------------------
# Exercise 2: Last nonzero row index in each column (bottom-to-top scan)
# ------------------------------------------------------------------------------
f2 := proc(A)
    local rd, cd, L, i, j;
    rd := RowDimension(A);
    cd := ColumnDimension(A);
    L := NULL;
    for i from 1 to cd do
        for j from rd to 1 by -1 do
            if A[j, i] <> 0 then
                L := L, j;
                break;
            fi;
        od;
    od;
    return([L]);
end:

A := Matrix(3, 3, [[0, 1, 0], [0, 0, 1], [1, 1, 0]]);
f2(A);

# ------------------------------------------------------------------------------
# Exercise 3: Custom elementary row addition (Row j <- Row j + k * Row i)
# ------------------------------------------------------------------------------
f3 := proc(A, i, j, k)
    local cd, B, m;
    cd := ColumnDimension(A);
    B := copy(A);
    for m from 1 to cd do
        B[j, m] := k * B[i, m] + B[j, m];
    od;
    return(B);
end:

A := Matrix(3, 3, [[0, 1, 0], [0, 0, 1], [1, 1, 0]]);
f3(A, 1, 3, 2);

# ------------------------------------------------------------------------------
# Exercise 4: Custom elementary row swap (Row i <-> Row j)
# ------------------------------------------------------------------------------
f4 := proc(A, i, j)
    local cd, B, m;
    cd := ColumnDimension(A);
    B := copy(A);
    for m from 1 to cd do
        B[i, m] := A[j, m];
        B[j, m] := A[i, m];
    od;
    return(B);
end:

A := Matrix(3, 3, [[0, 1, 0], [0, 0, 1], [1, 1, 0]]);
f4(A, 1, 2);
f4(A, 1, 1);

# ------------------------------------------------------------------------------
# Exercise 5: Flatten square matrix into an (rd*cd) x 1 column matrix
# ------------------------------------------------------------------------------
f5 := proc(A)
    local rd, cd, r, B, str, i, j;
    rd := RowDimension(A);
    cd := ColumnDimension(A);
    r := rd * cd;
    B := Matrix(r, 1, 0);
    str := 1;
    for i from 1 to cd do
        for j from 1 to rd do
            B[str, 1] := A[i, j];
            str := str + 1;
        od;
    od;
    return(B);
end:

A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [7, 8, 9]]);
f5(A);

# ------------------------------------------------------------------------------
# Exercise 6: Index of the last (bottom-most) nonzero row
# ------------------------------------------------------------------------------
f6 := proc(A)
    local rd, cd, i, j;
    rd := RowDimension(A);
    cd := ColumnDimension(A);
    for i from rd to 1 by -1 do
        for j from 1 to cd do
            if A[i, j] <> 0 then
                return(i);
            fi;
        od;
    od;
    return(0);
end:

A := Matrix(3, 3, [[1, 2, 3], [4, 5, 6], [0, 0, 0]]);
f6(A);

# ------------------------------------------------------------------------------
# Exercise 7: Full Gauss-Jordan elimination (forward + backward pass)
# ------------------------------------------------------------------------------
f7 := proc(A)
    local B, m, n, i, j, k;
    B := copy(A);
    m, n := op(1, B);
    for i from 1 to n do
        for j from i + 1 to m do
            if B[i, i] = 0 then
                k := i;
                while B[k, i] = 0 and k < m do
                    k := k + 1;
                end do;
                RowOperation(B, [i, k], inplace = true);
            end if;
            if B[i, i] <> 0 then
                B := RowOperation(B, [j, i], -B[j, i] / B[i, i]);
            end if;
        end do;
    end do;
    for i from n by -1 to 1 do
        if B[i, i] <> 1 then
            B := RowOperation(B, i, 1 / B[i, i]);
        end if;
        for j from i - 1 by -1 to 1 do
            if B[i, i] <> 0 then
                B := RowOperation(B, [j, i], -B[j, i] / B[i, i]);
            end if;
        end do;
    end do;
    return B;
end proc:

# ------------------------------------------------------------------------------
# Exercise 8: Symmetric n x n tridiagonal matrix of 1s
# ------------------------------------------------------------------------------
f8 := proc(n)
    local rd, cd, B, i, j;
    B := Matrix(n, n, 0);
    for i from 1 to n do
        B[i, i] := 1;
    od;
    for j from 1 to n - 1 do
        B[j, j + 1] := 1;
        B[j + 1, j] := 1;
    od;
    return(B);
end:

f8(5);
