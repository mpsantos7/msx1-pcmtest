//*****************************************************************************
// TESTE PCM - toca desafio.m4a via PCMPlay (MSXgl) em ROM plain 32K
//*****************************************************************************

ProjName = "testepcm";
ProjModules = [ ProjName ];
LibModules = [ "pcm/pcmplay", "system", "bios", "vdp", "print", "input", "memory" ];

Machine = "1";
Target = "ROM_32K";

CheckVersion = true;
AppSignature = true;
AppCompany = "GL";
AppID = "PC";

CompileSkipOld = true;
Verbose = true;
