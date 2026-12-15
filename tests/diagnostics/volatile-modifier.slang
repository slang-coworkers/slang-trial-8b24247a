//DIAGNOSTIC_TEST:SIMPLE(diag=diag):
// `volatile` is a GLSL memory qualifier with no semantics in the Slang
// language. Using it in Slang code must produce clean user-facing
// diagnostics, never an internal compiler error (slang #10614, ICE #10306).

// A type position; this used to crash with ICE 99999:
// "unexpected condition encountered in Slang compiler:
//  unknown type modifier in semantic checking".
typedef volatile int VInt;
//diag: ^^^^^^^^ modifier not allowed on type
//diag: ^^^^^^^^ modifier 'volatile' is not allowed on types.

// A declaration position; this used to be silently accepted and ignored.
static volatile int g;
//diag:^^^^^^^^ modifier not allowed
//diag:^^^^^^^^ modifier 'volatile' is not allowed here.

// A `let` type position; this used to crash with the same ICE.
[shader("vertex")]
float4 main() : SV_Position
{
    let x : volatile int = 1;
//diag:     ^^^^^^^^ modifier not allowed on type
//diag:     ^^^^^^^^ modifier 'volatile' is not allowed on types.
    return float4(float(x), 0, 0, 1);
}
