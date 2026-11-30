/* Offline profile policy: >=1024 attempts, <5% hits. No runtime training. */
typedef struct SFSelected {uint32_t len;uint64_t a,b;uint32_t pc;}SFSelected;
#define SF_SELECTED_COUNT 13
static const SFSelected sf_selected[] = {
{11,UINT64_C(0xab1d6581ce9c6f88),UINT64_C(0x04feaca0f5fb1659),3},
{11,UINT64_C(0xcf5fa7e3c1f87ac0),UINT64_C(0x42a6bdb765cf82ad),3},
{16,UINT64_C(0x6eee09ffa8b620fd),UINT64_C(0x6f52a272e17a4552),9},
{22,UINT64_C(0xa82357af928bb9d7),UINT64_C(0xef4e4a997d9955c4),6},
{43,UINT64_C(0xbc30bf2138e9d67b),UINT64_C(0x1648a61d6edaea7e),13},
{46,UINT64_C(0x8b0abaf4edaf200f),UINT64_C(0x3f30b234a9c4cb48),33},
{77,UINT64_C(0x1b2673b869ada617),UINT64_C(0xb006541dd9e258cc),65},
{85,UINT64_C(0x361bec40347e4de4),UINT64_C(0x5cd044d6ca3a3aa9),14},
{102,UINT64_C(0xb519d2a70341a5f3),UINT64_C(0x5f532db32936bcda),21},
{102,UINT64_C(0xb519d2a70341a5f3),UINT64_C(0x5f532db32936bcda),51},
{157,UINT64_C(0xb9a38798b1cf3f76),UINT64_C(0x69da38d66cf8ac13),27},
{157,UINT64_C(0xb9a38798b1cf3f76),UINT64_C(0x69da38d66cf8ac13),57},
{157,UINT64_C(0xb9a38798b1cf3f76),UINT64_C(0x69da38d66cf8ac13),89},
};
