/* This is not an original source file, the following has been figured out */

#define begin	{
#define end	}
#define AND	&&
#define OR	||
#define LSH	<<
#define RSH	>>
#define MOD	%
#define XOR	^

#define Sign(x) 		((x) > 0 ? 1 : ((x) == 0 ? 0 : -1))
#define Max(a, b) 		((a) > (b) ? (a) : (b))
#define InRange(val, min, max)	((val)<(min)?(min):((val)>(max)?(max):(val)))

#define VBCLOCK		(peekl((volatile ulong *)0x462))
#define SetWait(x)	(VBCLOCK + (x))
#define Wait(x)   	{while(VBCLOCK <= (x)){;}}

#define ESC 0x001B

/* Dosound() operation bytes */
#define CHA_F	0x00
#define CHA_C	0x01
#define CHB_F	0x02
#define CHB_C	0x03
#define NOISE_P	0x06
#define ENABLE	0x07
#define VOL_A	0x08
#define VOL_B	0x09
#define VOL_C	0x0A
#define ENVP_F	0x0B
#define ENVP_C	0x0C
#define ENV_SH	0x0D
#define LD_TEMP	0x80
#define DS_CNT	0x81
#define DTIMER	0x82

#define TRUE    1
#define FALSE   0

typedef int	            BOOLEAN;
typedef unsigned char	BYTE;
typedef unsigned short	ushort;
typedef unsigned long	ulong;
