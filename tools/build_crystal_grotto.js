const fs = require('fs');
const path = require('path');

// Definiamo le 16 righe x 32 colonne del Layout per Crystal Grotto
// Attributi:
// 0  = Sfondo (Nero)
// 69 = Floor (Cristallo solido - Cyan brillante)
// 67 = Crumbling Floor (Cristallo fragile - Magenta brillante)
// 79 = Wall (Pareti di roccia blu e cristallo bianco)
// 68 = Conveyor (Flusso di cristalli - Verde brillante)
// 70 = Nasty 1 (Stalagmiti aguzze di cristallo - Giallo brillante)
// 71 = Nasty 2 (Stalattiti pendenti - Bianco brillante)

const W = 79; // Muro
const F = 69; // Pavimento solido
const C = 67; // Pavimento sgretolabile
const V = 68; // Nastro (Conveyor)
const N1 = 70; // Stalagmiti dal basso
const N2 = 71; // Stalattiti dall'alto
const _ = 0;  // Vuoto / Aria

const layoutGrid = [
    // Riga 0: Soffitto con stalattiti pendenti
    [W, W, W, W, W, W, W, W, N2, W, W, W, W, W, N2, W, W, W, W, W, N2, W, W, W, W, W, W, W, W, W, W, W],
    // Riga 1: Spazio aereo superiore (Item 1 a col 4, Item 2 a col 28)
    [W, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 2: Ledge alta sinistra (sotto Item 1), mensola centrale, ledge alta destra
    [W, F, F, F, F, F, _, _, _, _, _, F, F, F, F, F, F, _, _, _, _, _, _, _, _, _, F, F, F, F, F, W],
    // Riga 3: Stalattiti sotto le mensole alte
    [W, _, _, _, _, _, _, _, _, _, _, _, N2, _, _, N2, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 4: Piattaforme intermedie superiori
    [W, _, _, _, F, F, F, F, F, _, _, _, _, _, _, _, _, _, _, _, F, F, F, F, F, _, _, _, _, _, _, W],
    // Riga 5: Spazio aereo (Item 3 sopra il nastro a col 16)
    [W, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 6: Piattaforma Conveyor (spinge Willy a sinistra verso il ponte fragile)
    [W, _, _, _, _, _, F, V, V, V, V, V, V, V, V, V, V, V, V, F, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 7: Ponte di cristalli sgretolabili a sinistra (Item 4 a col 6)
    [W, F, F, F, C, C, C, C, C, F, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 8: Spazio aereo
    [W, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 9: Pista di pattuglia del Guardiano di Cristallo (lunga 18 blocchi)
    [W, _, _, _, _, _, _, F, F, F, F, F, F, F, F, F, F, F, F, F, F, F, F, F, F, _, _, _, _, _, _, W],
    // Riga 10: Spazio aereo
    [W, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 11: Piattaforme intermedie inferiori (Ledge SX, ponte sgretolabile centro, Ledge DX con Item 5)
    [W, F, F, F, F, F, F, _, _, _, _, _, C, C, C, C, C, C, _, _, _, _, _, F, F, F, F, F, _, _, _, W],
    // Riga 12: Spazio aereo
    [W, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, W],
    // Riga 13: Ledge di Spawn Willy (SX) e Ledge del Portale (DX)
    [W, F, F, F, F, F, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, F, F, F, F, F, F, W],
    // Riga 14: Basi solide
    [W, F, F, F, F, F, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, F, F, F, F, F, F, W],
    // Riga 15: Pavimento inferiore con immenso baratro di stalagmiti aguzze al centro
    [W, F, F, F, F, F, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, N1, F, F, F, F, F, F, W]
];

// Genera i 512 byte del layout formattati in righe da 8 byte
let layoutAsm = "\t; Matrice di Layout 16x32 (512 Byte)\nLost01_CrystalGrottoLayout:\n";
for (let r = 0; r < 16; r++) {
    layoutAsm += `\t; Riga ${r}\n`;
    for (let chunk = 0; chunk < 4; chunk++) {
        const slice = layoutGrid[r].slice(chunk * 8, (chunk + 1) * 8);
        layoutAsm += `\tDEFB ${slice.join(',')}\n`;
    }
}

// Bitmap Tiles (8x8)
const tileFloor = [255, 189, 219, 231, 219, 189, 255, 0];       // Cristallo sfaccettato
const tileCrumble = [255, 219, 165, 90, 165, 66, 36, 0];        // Cristallo incrinato
const tileWall = [170, 213, 186, 237, 186, 87, 170, 213];        // Roccia con vene di gemme
const tileConveyor = [231, 126, 60, 24, 24, 60, 126, 231];      // Flusso minerale a diamante
const tileNasty1 = [24, 24, 60, 60, 126, 126, 255, 255];         // Stalagmiti appuntite
const tileNasty2 = [255, 255, 126, 126, 60, 60, 24, 24];         // Stalattiti pendenti

// Guardian Graphics: 8 frame da 16x16 pixel (Crystal Spider / Golem)
// Frame 0..3: camminata a destra (4 frame)
// Frame 4..7: camminata a sinistra (4 frame)
const guardianSpriteFrames = [
    // Frame 0: Destra passo 1
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x81, 0x42, 0x00, 0x24,
    // Frame 1: Destra passo 2
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x42, 0x81, 0x24, 0x81, 0x18, 0x00,
    // Frame 2: Destra passo 3
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x42, 0x81, 0x24, 0x00,
    // Frame 3: Destra passo 4
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x42, 0x81, 0x24, 0x00, 0x18,

    // Frame 4: Sinistra passo 1 (Mirror orizzontale di Frame 0)
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x42, 0x81, 0x24, 0x00,
    // Frame 5: Sinistra passo 2
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x42, 0x81, 0x24, 0x00, 0x18,
    // Frame 6: Sinistra passo 3
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x81, 0x42, 0x00, 0x24,
    // Frame 7: Sinistra passo 4
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x42, 0x81, 0x24, 0x81, 0x18, 0x00
];

function formatBytes(arr) {
    let res = "";
    for (let i = 0; i < arr.length; i += 8) {
        const slice = arr.slice(i, i + 8);
        res += `\tDEFB ${slice.join(',')}\n`;
    }
    return res;
}

const fullAsm = `;===========================================================================
; Lost01_CrystalGrotto.asm
;
; Lost in the Mine - Stanza 01: Crystal Grotto (1024 Bytes totali esatti)
;
; Lost01_CrystalGrottoLayout            Size 512 Byte, Offset   0
; Lost01_CrystalGrottoTile              Size  32 Byte, Offset 512
; Lost01_CrystalGrottoBackground        Size   9 Byte, Offset 544
; Lost01_CrystalGrottoFloor             Size   9 Byte, Offset 553
; Lost01_CrystalGrottoCrumblingFloor    Size   9 Byte, Offset 562
; Lost01_CrystalGrottoWall              Size   9 Byte, Offset 571
; Lost01_CrystalGrottoConveyor          Size   9 Byte, Offset 580
; Lost01_CrystalGrottoNasty1            Size   9 Byte, Offset 589
; Lost01_CrystalGrottoNasty2            Size   9 Byte, Offset 598
; Lost01_CrystalGrottoExtra             Size   9 Byte, Offset 607
; Lost01_CrystalGrottoWillyAppearanceAndPosition Size 7 Byte, Offset 616
; Lost01_CrystalGrottoConveyorData      Size   4 Byte, Offset 623
; Lost01_CrystalGrottoBorderColor       Size   1 Byte, Offset 627
; Lost01_CrystalGrottoApexPause         Size   1 Byte, Offset 628
; Lost01_CrystalGrottoLocationColorItems Size 26 Byte, Offset 629
; Lost01_CrystalGrottoPortal            Size  37 Byte, Offset 655
; Lost01_CrystalGrottoItemGraphic       Size   8 Byte, Offset 692
; Lost01_CrystalGrottoInitialAir        Size   1 Byte, Offset 700
; Lost01_CrystalGrottoGameClock         Size   1 Byte, Offset 701
; Lost01_CrystalGrottoHorizontalGuardians Size 29 Byte, Offset 702
; Lost01_CrystalGrottoAirSpeed          Size   1 Byte, Offset 731
; Lost01_CrystalGrottoUnused2           Size   1 Byte, Offset 732
; Lost01_CrystalGrottoVGuardians        Size   1 Byte, Offset 733
; Lost01_CrystalGrottoUnused3           Size   2 Byte, Offset 734
; Lost01_CrystalGrottoGraphicElement    Size  32 Byte, Offset 736
; Lost01_CrystalGrottoGraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

${layoutAsm}
; 512..543: Nome della stanza (32 caratteri ASCII)
Lost01_CrystalGrottoTile:
\tDEFM "         Crystal Grotto         "

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
Lost01_CrystalGrottoBackground:
\tDEFB 0, 0,0,0,0,0,0,0,0                 ; Tile 0: Sfondo (Attr 0 Nero)

Lost01_CrystalGrottoFloor:
\tDEFB 69, ${tileFloor.join(',')}         ; Tile 1: Pavimento di cristallo (Attr 69 = Cyan brillante)

Lost01_CrystalGrottoCrumblingFloor:
\tDEFB 67, ${tileCrumble.join(',')}       ; Tile 2: Piattaforma fragile (Attr 67 = Magenta brillante)

Lost01_CrystalGrottoWall:
\tDEFB 79, ${tileWall.join(',')}          ; Tile 3: Parete di geode (Attr 79 = Bianco su Blu scuro)

Lost01_CrystalGrottoConveyor:
\tDEFB 68, ${tileConveyor.join(',')}      ; Tile 4: Nastro di cristalli (Attr 68 = Verde brillante)

Lost01_CrystalGrottoNasty1:
\tDEFB 70, ${tileNasty1.join(',')}        ; Tile 5: Stalagmiti aguzze (Attr 70 = Giallo brillante)

Lost01_CrystalGrottoNasty2:
\tDEFB 71, ${tileNasty2.join(',')}        ; Tile 6: Stalattiti pendenti (Attr 71 = Bianco brillante)

Lost01_CrystalGrottoExtra:
\tDEFB 0, 0,0,0,0,0,0,0,0                 ; Tile 7: Extra (Inutilizzato)

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
; Spawn su Row 13, Col 2 (Y=104 pixel, Y*2 = 208)
Lost01_CrystalGrottoWillyAppearanceAndPosition:
\tDEFB 208                              ; Y pixel * 2
\tDEFB 0                                ; Animation frame (0)
\tDEFB 0                                ; Direction: 0 = Destra
\tDEFB 0                                ; Airborne status: 0 = a terra
\tDEFW 23970                            ; AttrAddr: 23552 + (13 * 32) + 2 = 23970
\tDEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
; Row 6, Col 7, Lunghezza 12 tile, Direzione 0 (spinge a sinistra verso il ponte)
Lost01_CrystalGrottoConveyorData:
\tDEFB 0                                ; Direzione: 0 = Sinistra
\tDEFW 28871                            ; Locazione VRAM Spectrum: Row 6, Col 7
\tDEFB 12                               ; Lunghezza: 12 blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
Lost01_CrystalGrottoBorderColor:
\tDEFB 4                                ; Colore bordo MSX: 4 (Blu scuro)

Lost01_CrystalGrottoApexPause:
\tDEFB 0                                ; Apex Pause standard (0)

; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)
Lost01_CrystalGrottoLocationColorItems:
\tDEFB 69                               ; Item 1: Gemma Cyan alta sinistra (Row 1, Col 4)
\tDEFW 23588                            ; AttrAddr: 23552 + 1*32 + 4 = 23588
\tDEFB 96, 255

\tDEFB 70                               ; Item 2: Gemma Gialla alta destra (Row 1, Col 28)
\tDEFW 23612                            ; AttrAddr: 23552 + 1*32 + 28 = 23612
\tDEFB 96, 255

\tDEFB 67                               ; Item 3: Gemma Magenta sopra il nastro (Row 5, Col 16)
\tDEFW 23728                            ; AttrAddr: 23552 + 5*32 + 16 = 23728
\tDEFB 96, 255

\tDEFB 71                               ; Item 4: Gemma Bianca sul ponte fragile (Row 7, Col 6)
\tDEFW 23782                            ; AttrAddr: 23552 + 7*32 + 6 = 23782
\tDEFB 96, 255

\tDEFB 69                               ; Item 5: Gemma Cyan bassa destra (Row 11, Col 25)
\tDEFW 23929                            ; AttrAddr: 23552 + 11*32 + 25 = 23929
\tDEFB 96, 255

\tDEFB 255                              ; Terminatore lista item

; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
; Portale a Row 13, Col 28
Lost01_CrystalGrottoPortal:
\tDEFB 71                               ; Attributo colore: Bianco brillante
\tDEFB 255,255,146,73,182,219,255,255   ; Frame 0
\tDEFB 146,73,182,219,255,255,146,73   ; Frame 1
\tDEFB 182,219,255,255,146,73,182,219   ; Frame 2
\tDEFB 255,255,146,73,182,219,255,255   ; Frame 3
\tDEFW 23996                            ; AttrAddr: 23552 + 13*32 + 28 = 23996
\tDEFW 26812                            ; ScrAddr: 24576 + 13*256 + 28 = 26812

; 692..699: Bitmap 8x8 grafica dell'Item (Diamante sfaccettato brillante)
Lost01_CrystalGrottoItemGraphic:
\tDEFB 60, 126, 255, 255, 126, 60, 24, 0

; 700..701: Riserva Aria e Game Clock (2 byte)
Lost01_CrystalGrottoInitialAir:
\tDEFB 60                               ; Riserva aria: 60 pixel

Lost01_CrystalGrottoGameClock:
\tDEFB 252                              ; Clock divisore standard

; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)
; Guardiano di Cristallo su Row 8 (cammina su Row 9, da Col 7 a Col 23)
Lost01_CrystalGrottoHorizontalGuardians:
\tDEFB 70                               ; Guardiano 1: Giallo brillante (70), velocità normale
\tDEFW 23818                            ; Start AttrAddr: Row 8, Col 10 (23552 + 8*32 + 10 = 23818)
\tDEFB 96                               ; Anim mask
\tDEFB 0                                ; Frame iniziale: 0 (Destra)
\tDEFB 7                                ; Min Col limit: 7
\tDEFB 23                               ; Max Col limit: 23

\tDEFB 255, 0, 0, 0, 0, 0, 0            ; Guardiano 2 (inutilizzato)
\tDEFB 0, 0, 0, 0, 0, 0, 0              ; Guardiano 3 (inutilizzato)
\tDEFB 0, 0, 0, 0, 0, 0, 0              ; Guardiano 4 (inutilizzato)
\tDEFB 255                              ; Terminatore lista guardiani orizzontali

; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
Lost01_CrystalGrottoAirSpeed:
\tDEFB 0                                ; Air speed preset standard

Lost01_CrystalGrottoUnused2:
\tDEFB 0                                ; Riserva

Lost01_CrystalGrottoVGuardians:
\tDEFB 255                              ; Terminatore: nessun guardiano verticale

Lost01_CrystalGrottoUnused3:
\tDEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra / Elemento decorativo geode (32 byte)
Lost01_CrystalGrottoGraphicElement:
\tDEFB 24, 60, 126, 255, 255, 126, 60, 24
\tDEFB 24, 60, 126, 255, 255, 126, 60, 24
\tDEFB 0, 24, 60, 126, 126, 60, 24, 0
\tDEFB 0, 0, 24, 60, 60, 24, 0, 0

; 768..1023: Sprite del Guardiano di Cristallo (256 byte: 8 frame da 16x16 pixel)
Lost01_CrystalGrottoGraphicGuardian:
${formatBytes(guardianSpriteFrames)}
`;

const destFile = path.join(__dirname, '../rooms_lost/Lost01_CrystalGrotto.asm');
fs.writeFileSync(destFile, fullAsm, 'utf8');
console.log(`Scritto Lost01_CrystalGrotto.asm con successo!`);
