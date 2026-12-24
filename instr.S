#define	VVX_INSTR_BITS(x,m,n)	((x >> m) & ((2 << n) - 1))

#define	INS_C_NOP	0x0001
#define	INS_C_ADDI(rs,imm)	(VVX_INSTR_BITS(imm,5,1) << 12) | (rs << 7) | (VVX_INSTR_BITS(imm,0,4) << 2) | (0b01 << 0)
#define	INS_C_LI(rs,imm)	(0b010 << 13) | (VVX_INSTR_BITS(imm,5,1) << 12) | (rs << 7) | (VVX_INSTR_BITS(imm,0,4) << 2) | (0b01 << 0)
#define	INS_C_J(x)	(0b101 << 13) | 0b01 << 0 | (VVX_INSTR_BITS(x,5,1) << 2) | (VVX_INSTR_BITS(x,1,3) << 3) | (VVX_INSTR_BITS(x,7,1) << 6) | (VVX_INSTR_BITS(x,6,1) << 7) | (VVX_INSTR_BITS(x,10,1) << 8) | (VVX_INSTR_BITS(x,8,2) << 9) | (BITS(x,4,1) << 11) | (BITS(x,11,1) << 12)
#define	INS_C_ANDI(rs, imm)	(0b100 << 13) | (VVX_INSTR_BITS(imm,5,1) << 12) | (0b10 << 10) | (rs << 7) | (VVX_INSTR_BITS(imm,0,4) << 2) | (0b01 << 0)
#define	INS_C_SUB(r1, r2)	(0b100 << 13) | (0 << 12) | (0b11 << 10) | (r1 << 7) | (0b00 << 5) | (r2 << 2) | (0b01 << 0)
#define	INS_C_XOR(r1, r2)	(INS_C_SUB(r1, r2)) | (0b01 << 5)
#define	INS_C_OR(r1, r2)	(INS_C_SUB(r1, r2)) | (0b10 << 5)
#define	INS_C_AND(r1, r2)	(INS_C_SUB(r1, r2)) | (0b11 << 5)
