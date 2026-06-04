.data
.globl SUB_keys
KEY_data:
    .dword 0x133457799BBCDFF1    # Chave mestre de 64 bits

SUB_keys:
    .dword 0x00001B02EFFC7072    # K1
    .dword 0x000079AED9DBC9E5    # K2
    .dword 0x000055FC8A42CF99    # K3
    .dword 0x000072ADD6DB351D    # K4
    .dword 0x00007CEC07EB53A8    # K5
    .dword 0x000063A53E507B2F    # K6
    .dword 0x0000EC84B7F618BC    # K7
    .dword 0x0000F78A3AC13BFB    # K8
    .dword 0x0000E0DBEBEDE781    # K9
    .dword 0x0000B1F347BA464F    # K10
    .dword 0x0000215FD3DED386    # K11
    .dword 0x00007571F59467E9    # K12
    .dword 0x000097C5D1FABA41    # K13
    .dword 0x00005F43B7F2E73A    # K14
    .dword 0x0000BF918D3D3F0A    # K15
    .dword 0x0000CB3D8B0E17F5    # K16



.text
.globl DES

    DES:
        call Keys
        call Cipher
    ret