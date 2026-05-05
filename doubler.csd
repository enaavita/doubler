<Cabbage>
; -- Finestra
form caption("doubler!!!") size(600, 450), guiMode("queue") pluginId("def1")

; -- Background
image bounds(0, -2, 600, 452) channel("bg"), file("ui/bg.png")

; -- Testo
image bounds(388, 388, 82, 21) channel("btnms"), file("ui/sdoppia.png")
image bounds(140, 366, 80, 25) channel("dev2"), file("ui/devia.png")

; -- Knobs
rslider bounds(358, 246, 146, 172), channel("ms"), range(0, 50, 1, 1, 1), trackerColour(0, 0, 0, 0), outlineColour(0, 0, 0, 0), textColour(0, 0, 0, 255), imgFile("Slider", "ui/knob.png"), markerColour(221, 204, 204, 255)
rslider bounds(132, 272, 94, 133), channel("dev"), range(0, 100, 1, 0.5, 1), , trackerColour(0, 0, 0, 0), outlineColour(0, 0, 0, 0), textColour(0, 0, 0, 255), imgFile("Slider", "ui/knob.png")
</Cabbage>

<CsoundSynthesizer>
    <CsOptions>
        -n -d -+rtmidi=NULL -M0 -m0d 
    </CsOptions>
    <CsInstruments>
        ksmps = 32
        nchnls = 2
        0dbfs = 1

        instr 1
            aL inch 1
    
            kms chnget "ms"     ; ms di delay a dx
            kdev chnget "dev"   ; Deviazione per LFO


            kLFO  oscili (kdev/100)*50, 200 / p3 , 1
            aR vdelay3 aL, abs(kLFO) + kms, 200		;LFO + kMS di delay
    
            outs aL, aR
        endin

    </CsInstruments>
    <CsScore>

        f0 z
        f1 0 8192 10 1 ;sin
        i1 0 [60*60*24*7] 

    </CsScore>
</CsoundSynthesizer>
