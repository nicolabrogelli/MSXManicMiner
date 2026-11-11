const fs = require('fs');
const path = require('path');
const { build8Frames, formatBytes } = require('./sprite_helpers');

// Helper to create layout grid from string art
function parseAsciiGrid(artLines, tokenMap) {
    if (artLines.length !== 16) {
        throw new Error(`Ascii grid must have exactly 16 lines, got ${artLines.length}`);
    }
    const grid = [];
    for (let r = 0; r < 16; r++) {
        const line = artLines[r];
        if (line.length !== 32) {
            throw new Error(`Line ${r} must have exactly 32 chars, got ${line.length}: "${line}"`);
        }
        const row = [];
        for (let c = 0; c < 32; c++) {
            const ch = line[c];
            if (tokenMap[ch] === undefined) {
                throw new Error(`Unknown token '${ch}' at row ${r}, col ${c}`);
            }
            row.push(tokenMap[ch]);
        }
        grid.push(row);
    }
    return grid;
}

// Generate ASM file content for a room
function generateRoomAsm(room) {
    const {
        id,
        file,
        prefix,
        name,
        borderColor,
        apexPause = 0,
        initialAir,
        gameClock = 252,
        willy,
        portal,
        conveyor,
        items,
        guardian,
        tiles,
        itemGraphic,
        graphicElement,
        guardianFrames,
        layoutGrid
    } = room;

    // Validate layoutGrid size: 16x32 = 512
    let layoutAsm = `\t; Matrice di Layout 16x32 (512 Byte)\n${prefix}Layout:\n`;
    for (let r = 0; r < 16; r++) {
        layoutAsm += `\t; Riga ${r}\n`;
        for (let chunk = 0; chunk < 4; chunk++) {
            const slice = layoutGrid[r].slice(chunk * 8, (chunk + 1) * 8);
            layoutAsm += `\tDEFB ${slice.join(',')}\n`;
        }
    }

    // Format Name to 32 chars
    const paddedName = name.padEnd(32, ' ').substring(0, 32);

    // Willy pos
    // Willy row, col
    // Pixel Y = row * 8; Byte 0 = Y * 2 = row * 16
    const willyY = willy.row * 16;
    const willyAttr = 23552 + (willy.row * 32) + willy.col;

    // Conveyor data (4 bytes)
    let convDir = 0;
    let convAddr = 0;
    let convLen = 0;
    if (conveyor && conveyor.len > 0) {
        convDir = conveyor.dir;
        convAddr = 28672 + ((conveyor.row & 8) << 8) + ((conveyor.row & 7) << 5) + conveyor.col;
        convLen = conveyor.len;
    }

    // Items data (26 bytes)
    // 5 items * 5 bytes + 1 terminator = 26 bytes
    let itemsAsm = `; 629..654: Items Collezionabili (26 byte: fino a 5 item da 5 byte + terminatore $FF)\n${prefix}LocationColorItems:\n`;
    for (let i = 0; i < 5; i++) {
        if (i < items.length) {
            const it = items[i];
            const itAttrAddr = 23552 + (it.row * 32) + it.col;
            itemsAsm += `\tDEFB ${it.attr}\t\t\t\t\t\t\t\t; Item ${i + 1} Attr (Row ${it.row}, Col ${it.col})\n`;
            itemsAsm += `\tDEFW ${itAttrAddr}\t\t\t\t\t\t\t; AttrAddr\n`;
            itemsAsm += `\tDEFB 96, 255\n`;
        } else {
            // Padding item
            itemsAsm += `\tDEFB 0, 0, 0, 0, 0\n`;
        }
    }
    itemsAsm += `\tDEFB 255\t\t\t\t\t\t\t\t; Terminatore lista item\n`;

    // Portal data (37 bytes: 1B attr + 32B graphic + 2B attrAddr + 2B scrAddr)
    const portalAttrAddr = 23552 + (portal.row * 32) + portal.col;
    const portalScrAddr = 24576 + (portal.row * 256) + portal.col;
    const portalFrames = portal.graphic || [
        255, 255, 146, 73, 182, 219, 255, 255,
        146, 73, 182, 219, 255, 255, 146, 73,
        182, 219, 255, 255, 146, 73, 182, 219,
        255, 255, 146, 73, 182, 219, 255, 255
    ];

    // Horizontal guardian (29 bytes)
    let hGuardAsm = `; 702..730: Guardiani Orizzontali (29 byte: 4 slot da 7 byte + terminatore $FF)\n${prefix}HorizontalGuardians:\n`;
    if (guardian) {
        const gAttrAddr = 23552 + (guardian.row * 32) + guardian.startCol;
        hGuardAsm += `\tDEFB ${guardian.attr}\t\t\t\t\t\t\t; Guardiano 1: Attr\n`;
        hGuardAsm += `\tDEFW ${gAttrAddr}\t\t\t\t\t\t\t; Start AttrAddr: Row ${guardian.row}, Col ${guardian.startCol}\n`;
        hGuardAsm += `\tDEFB ${guardian.animMask || 96}\t\t\t\t\t\t\t\t; Anim mask\n`;
        hGuardAsm += `\tDEFB ${guardian.initialFrame || 0}\t\t\t\t\t\t\t\t; Frame iniziale\n`;
        hGuardAsm += `\tDEFB ${guardian.minCol}\t\t\t\t\t\t\t\t; Min Col limit\n`;
        hGuardAsm += `\tDEFB ${guardian.maxCol}\t\t\t\t\t\t\t\t; Max Col limit\n`;
    } else {
        hGuardAsm += `\tDEFB 255, 0, 0, 0, 0, 0, 0\n`;
    }
    hGuardAsm += `\tDEFB 255, 0, 0, 0, 0, 0, 0\t\t\t; Guardiano 2 (inutilizzato)\n`;
    hGuardAsm += `\tDEFB 0, 0, 0, 0, 0, 0, 0\t\t\t\t; Guardiano 3 (inutilizzato)\n`;
    hGuardAsm += `\tDEFB 0, 0, 0, 0, 0, 0, 0\t\t\t\t; Guardiano 4 (inutilizzato)\n`;
    hGuardAsm += `\tDEFB 255\t\t\t\t\t\t\t\t; Terminatore lista guardiani orizzontali\n`;

    // Graphic element (32 bytes)
    const gElem = graphicElement || new Array(32).fill(0);

    const fullContent = `;===========================================================================
; ${file}
;
; Lost in the Mine - Stanza ${id}: ${name.trim()} (1024 Bytes totali esatti)
;
; ${prefix}Layout            Size 512 Byte, Offset   0
; ${prefix}Tile              Size  32 Byte, Offset 512
; ${prefix}Background        Size   9 Byte, Offset 544
; ${prefix}Floor             Size   9 Byte, Offset 553
; ${prefix}CrumblingFloor    Size   9 Byte, Offset 562
; ${prefix}Wall              Size   9 Byte, Offset 571
; ${prefix}Conveyor          Size   9 Byte, Offset 580
; ${prefix}Nasty1            Size   9 Byte, Offset 589
; ${prefix}Nasty2            Size   9 Byte, Offset 598
; ${prefix}Extra             Size   9 Byte, Offset 607
; ${prefix}WillyAppearanceAndPosition Size 7 Byte, Offset 616
; ${prefix}ConveyorData      Size   4 Byte, Offset 623
; ${prefix}BorderColor       Size   1 Byte, Offset 627
; ${prefix}ApexPause         Size   1 Byte, Offset 628
; ${prefix}LocationColorItems Size 26 Byte, Offset 629
; ${prefix}Portal            Size  37 Byte, Offset 655
; ${prefix}ItemGraphic       Size   8 Byte, Offset 692
; ${prefix}InitialAir        Size   1 Byte, Offset 700
; ${prefix}GameClock         Size   1 Byte, Offset 701
; ${prefix}HorizontalGuardians Size 29 Byte, Offset 702
; ${prefix}AirSpeed          Size   1 Byte, Offset 731
; ${prefix}Unused2           Size   1 Byte, Offset 732
; ${prefix}VGuardians        Size   1 Byte, Offset 733
; ${prefix}Unused3           Size   2 Byte, Offset 734
; ${prefix}GraphicElement    Size  32 Byte, Offset 736
; ${prefix}GraphicGuardian   Size 256 Byte, Offset 768
;===========================================================================

${layoutAsm}
; 512..543: Nome della stanza (32 caratteri ASCII)
${prefix}Tile:
\tDEFM "${paddedName}"

; 544..615: Definizione delle 8 Tile (9 byte ciascuna: 1 attributo + 8 byte bitmap)
${prefix}Background:
\tDEFB ${tiles.background.attr}, ${tiles.background.bitmap.join(',')}

${prefix}Floor:
\tDEFB ${tiles.floor.attr}, ${tiles.floor.bitmap.join(',')}

${prefix}CrumblingFloor:
\tDEFB ${tiles.crumble.attr}, ${tiles.crumble.bitmap.join(',')}

${prefix}Wall:
\tDEFB ${tiles.wall.attr}, ${tiles.wall.bitmap.join(',')}

${prefix}Conveyor:
\tDEFB ${tiles.conveyor.attr}, ${tiles.conveyor.bitmap.join(',')}

${prefix}Nasty1:
\tDEFB ${tiles.nasty1.attr}, ${tiles.nasty1.bitmap.join(',')}

${prefix}Nasty2:
\tDEFB ${tiles.nasty2.attr}, ${tiles.nasty2.bitmap.join(',')}

${prefix}Extra:
\tDEFB ${tiles.extra.attr}, ${tiles.extra.bitmap.join(',')}

; 616..622: Posizione iniziale e aspetto di Willy (7 byte)
${prefix}WillyAppearanceAndPosition:
\tDEFB ${willyY}                              ; Y pixel * 2
\tDEFB 0                                ; Animation frame (0)
\tDEFB ${willy.dir || 0}                                ; Direction: 0 = Destra, 1 = Sinistra
\tDEFB 0                                ; Airborne status: 0 = a terra
\tDEFW ${willyAttr}                            ; AttrAddr
\tDEFB 0                                ; Jumping animation counter

; 623..626: Configurazione Nastro Trasportatore (4 byte)
${prefix}ConveyorData:
\tDEFB ${convDir}                                ; Direzione: 0 = Sinistra, 1 = Destra
\tDEFW ${convAddr}                            ; Locazione VRAM Spectrum
\tDEFB ${convLen}                               ; Lunghezza blocchi

; 627..628: Colore Bordo e Salto Apex (2 byte)
${prefix}BorderColor:
\tDEFB ${borderColor}                                ; Colore bordo MSX

${prefix}ApexPause:
\tDEFB ${apexPause}                                ; Apex Pause standard

${itemsAsm}
; 655..691: Portale di uscita (37 byte: 1B attr + 32B grafica + 2B attrAddr + 2B scrAddr)
${prefix}Portal:
\tDEFB ${portal.attr}                               ; Attributo colore
${formatBytes(portalFrames)}\tDEFW ${portalAttrAddr}                            ; AttrAddr
\tDEFW ${portalScrAddr}                            ; ScrAddr

; 692..699: Bitmap 8x8 grafica dell'Item
${prefix}ItemGraphic:
\tDEFB ${itemGraphic.join(', ')}

; 700..701: Riserva Aria e Game Clock (2 byte)
${prefix}InitialAir:
\tDEFB ${initialAir}                               ; Riserva aria

${prefix}GameClock:
\tDEFB ${gameClock}                              ; Clock divisore standard

${hGuardAsm}
; 731..735: Parametri Speciali di Volo e Guardiani Verticali (5 byte)
${prefix}AirSpeed:
\tDEFB 0                                ; Air speed preset standard

${prefix}Unused2:
\tDEFB 0                                ; Riserva

${prefix}VGuardians:
\tDEFB 255                              ; Terminatore: nessun guardiano verticale

${prefix}Unused3:
\tDEFB 0, 0                             ; Riserva (2 byte)

; 736..767: Grafica Extra (32 byte)
${prefix}GraphicElement:
${formatBytes(gElem)}
; 768..1023: Sprite del Guardiano (256 byte: 8 frame da 16x16 pixel)
${prefix}GraphicGuardian:
${formatBytes(guardianFrames)}
`;

    return fullContent;
}

module.exports = {
    parseAsciiGrid,
    generateRoomAsm
};
