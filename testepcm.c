// Teste PCMPlay: toca a voz digitalizada (desafio.m4a) usando a MSXgl
#include "msxgl.h"
#include "pcm/pcmplay.h"

#if (PCMPLAY_FREQ != PCMPLAY_8K)
	#error "Defina PCMPLAY_FREQ como PCMPLAY_8K no msxgl_config.h"
#endif

// PCM 8-bit unsigned mono 8000 Hz (gerado a partir de trimmed.wav)
#include "content/pcm/trimmed_8k.h"

// Fonte
#include "font/font_mgl_sample6.h"

void main()
{
	VDP_SetMode(VDP_MODE_SCREEN0);
	VDP_SetColor(0);
	VDP_ClearVRAM();

	Print_SetTextFont(g_Font_MGL_Sample6, 1);
	Print_SetColor(COLOR_WHITE, COLOR_BLACK);

	Print_SetPosition(0, 0);
	Print_DrawText("TESTE PCMPLAY 8K - TRIMMED");
	Print_DrawLineH(0, 1, 40);
	Print_SetPosition(0, 3);
	Print_DrawText("ESPACO: tocar novamente");

	BIOS_SetKeyClick(FALSE);

	// Toca uma vez ao iniciar
	PCM_Play(g_Trimmed, sizeof(g_Trimmed));

	while (1)
	{
		Halt();
		if (Keyboard_IsKeyPressed(KEY_SPACE))
			PCM_Play(g_Trimmed, sizeof(g_Trimmed));
	}
}
