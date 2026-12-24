#define	VVX_INSTR_BITS(x,m,n)	((x >> m) & ((2 << n) - 1))

#define	INS_C_NOP	0x0001
#define	INS_C_J(x)	(0b101 << 13) | 0b01 << 0 | (BITS(x,5,1) << 2) | (BITS(x,1,3) << 3) | (BITS(x,7,1) << 6) | (BITS(x,6,1) << 7) | (BITS(x
,10,1) << 8) | (BITS(x,8,2) << 9) | (BITS(x,4,1) << 11) | (BITS(x,11,1) << 12)
