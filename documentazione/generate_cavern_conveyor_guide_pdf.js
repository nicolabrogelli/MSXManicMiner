const fs = require('fs');
const path = require('path');

class PDFBuilder {
    constructor() {
        this.objects = [];
        this.pages = [];
        this.currentPage = null;
        this.currentStream = [];
        this.pageWidth = 595.28;  // A4 Width
        this.pageHeight = 841.89; // A4 Height
        this.margin = 42;
        this.cursorY = this.pageHeight - this.margin;
    }

    addObject(content) {
        this.objects.push(content);
        return this.objects.length;
    }

    addPage() {
        if (this.currentPage) {
            this.endPage();
        }
        this.currentStream = [];
        this.cursorY = this.pageHeight - this.margin - 24; // Spazio per header
        this.currentPage = {
            streamIndex: 0,
            pageIndex: this.pages.length + 1
        };
        this.pages.push(this.currentPage);
    }

    endPage() {
        const pNum = this.currentPage.pageIndex;
        
        // Header (dalla pagina 2 in poi)
        let headerStream = "";
        if (pNum > 1) {
            headerStream += `
0.5 0.55 0.65 RG
0.5 w
42 810 m 553 810 l S
BT
/F1 7.5 Tf
0.35 0.4 0.5 rg
42 815 Td
(MANIC MINER MSX - GUIDA ALLA CONFIGURAZIONE DELLA CAVERNA E DEI TILE CONVEYOR) Tj
ET
`;
        }

        // Footer con numero pagina
        const footerStream = `
0.5 0.55 0.65 RG
0.5 w
42 36 m 553 36 l S
BT
/F1 7.5 Tf
0.35 0.4 0.5 rg
42 24 Td
(Architettura Livelli Z80 / TMS9918A - MSX Manic Miner Engine) Tj
505 24 Td
(Pagina ${pNum}) Tj
ET
`;

        const fullStream = headerStream + "\n" + this.currentStream.join("\n") + "\n" + footerStream;
        const streamObj = `<< /Length ${Buffer.byteLength(fullStream, 'latin1')} >>\nstream\n${fullStream}\nendstream`;
        const sIndex = this.addObject(streamObj);
        this.currentPage.streamIndex = sIndex;
    }

    checkSpace(neededHeight) {
        if (this.cursorY - neededHeight < this.margin + 28) {
            this.addPage();
        }
    }

    escapeText(str) {
        return str.replace(/\\/g, '\\\\').replace(/\(/g, '\\(').replace(/\)/g, '\\)');
    }

    drawText(text, x, y, font = '/F1', size = 8.5, color = [0, 0, 0]) {
        const [r, g, b] = color;
        this.currentStream.push(`
BT
${r} ${g} ${b} rg
${font} ${size} Tf
${x} ${y} Td
(${this.escapeText(text)}) Tj
ET
`);
    }

    drawRect(x, y, w, h, fillColor = null, strokeColor = null, lineWidth = 1) {
        let cmd = "";
        if (fillColor) {
            cmd += `${fillColor[0]} ${fillColor[1]} ${fillColor[2]} rg\n`;
        }
        if (strokeColor) {
            cmd += `${strokeColor[0]} ${strokeColor[1]} ${strokeColor[2]} RG\n${lineWidth} w\n`;
        }
        cmd += `${x} ${y} ${w} ${h} re\n`;
        if (fillColor && strokeColor) {
            cmd += `B\n`;
        } else if (fillColor) {
            cmd += `f\n`;
        } else if (strokeColor) {
            cmd += `S\n`;
        }
        this.currentStream.push(cmd);
    }

    addTitle(text) {
        this.checkSpace(50);
        this.drawRect(42, this.cursorY - 23, 511, 25, [0.07, 0.15, 0.30], null);
        this.drawRect(42, this.cursorY - 25, 511, 2.5, [0.1, 0.62, 0.88], null);
        this.drawText(text, 52, this.cursorY - 15.5, '/F2', 10.5, [1, 1, 1]);
        this.cursorY -= 35;
    }

    addHeading2(text) {
        this.checkSpace(34);
        this.drawRect(42, this.cursorY - 15, 511, 18, [0.93, 0.95, 0.98], [0.8, 0.85, 0.92], 0.8);
        this.drawRect(42, this.cursorY - 15, 4, 18, [0.1, 0.52, 0.82], null);
        this.drawText(text, 52, this.cursorY - 11.5, '/F2', 9, [0.08, 0.18, 0.36]);
        this.cursorY -= 24;
    }

    addHeading3(text) {
        this.checkSpace(22);
        this.drawText(text, 42, this.cursorY, '/F2', 8.5, [0.14, 0.28, 0.52]);
        this.cursorY -= 13;
    }

    addParagraph(text, fontSize = 8.2, color = [0.15, 0.15, 0.18], indent = 0) {
        const maxWidth = 511 - indent;
        const words = text.split(' ');
        let currentLine = '';
        const lineHeight = fontSize * 1.32;

        for (const word of words) {
            const testLine = currentLine ? currentLine + ' ' + word : word;
            const approxWidth = testLine.length * (fontSize * 0.505);
            if (approxWidth > maxWidth && currentLine !== '') {
                this.checkSpace(lineHeight);
                this.drawText(currentLine, 42 + indent, this.cursorY, '/F1', fontSize, color);
                this.cursorY -= lineHeight;
                currentLine = word;
            } else {
                currentLine = testLine;
            }
        }
        if (currentLine) {
            this.checkSpace(lineHeight);
            this.drawText(currentLine, 42 + indent, this.cursorY, '/F1', fontSize, color);
            this.cursorY -= lineHeight + 2.5;
        }
    }

    addBullet(text, level = 0) {
        const indent = 13 + level * 13;
        this.checkSpace(12);
        const bulletChar = level === 0 ? ">" : "-";
        this.drawText(bulletChar, 42 + indent - 8.5, this.cursorY, '/F2', 7.8, [0.1, 0.5, 0.8]);
        this.addParagraph(text, 7.8, [0.2, 0.2, 0.22], indent);
    }

    addCallout(title, text, type = 'info') {
        let boxColor = [0.93, 0.96, 1.0];
        let borderColor = [0.2, 0.5, 0.8];
        let titleColor = [0.1, 0.3, 0.6];
        if (type === 'warn') {
            boxColor = [1.0, 0.96, 0.9];
            borderColor = [0.9, 0.5, 0.1];
            titleColor = [0.65, 0.3, 0.0];
        } else if (type === 'tip') {
            boxColor = [0.92, 0.98, 0.93];
            borderColor = [0.2, 0.68, 0.3];
            titleColor = [0.1, 0.45, 0.2];
        }

        const approxLines = Math.ceil(text.length / 96) + 1;
        const h = approxLines * 10 + 19;
        this.checkSpace(h + 7);

        this.drawRect(42, this.cursorY - h, 511, h, boxColor, borderColor, 0.8);
        this.drawRect(42, this.cursorY - h, 4, h, borderColor, null);
        this.drawText(title, 52, this.cursorY - 11.5, '/F2', 8.2, titleColor);

        const oldY = this.cursorY;
        this.cursorY -= 20.5;
        this.addParagraph(text, 7.5, [0.18, 0.18, 0.22], 10);
        this.cursorY = oldY - h - 5;
    }

    addCodeBlock(lines) {
        const lineHeight = 9.2;
        const blockHeight = lines.length * lineHeight + 9;
        this.checkSpace(blockHeight + 6);

        this.drawRect(42, this.cursorY - blockHeight, 511, blockHeight, [0.11, 0.13, 0.17], [0.24, 0.28, 0.35], 0.8);
        let curY = this.cursorY - 8.5;
        for (const line of lines) {
            let textColor = [0.85, 0.9, 0.95];
            if (line.trim().startsWith(';') || line.trim().startsWith('#')) {
                textColor = [0.45, 0.65, 0.5]; // Verde commenti
            } else if (line.includes('DEFB') || line.includes('DEFW') || line.includes('DEFM') || line.includes('EQU')) {
                textColor = [0.95, 0.8, 0.4]; // Ocra direttive
            }
            this.drawText(line, 50, curY, '/F3', 6.8, textColor);
            curY -= lineHeight;
        }
        this.cursorY -= blockHeight + 5;
    }

    addTable(headers, rows, colWidths) {
        const rowHeight = 12.8;
        const tableHeight = (rows.length + 1) * rowHeight;
        this.checkSpace(tableHeight + 8);

        // Header riga
        this.drawRect(42, this.cursorY - rowHeight, 511, rowHeight, [0.14, 0.22, 0.38], null);

        let curX = 42;
        for (let i = 0; i < headers.length; i++) {
            this.drawText(headers[i], curX + 4, this.cursorY - 9.5, '/F2', 7.2, [1, 1, 1]);
            curX += colWidths[i];
        }
        this.cursorY -= rowHeight;

        // Righe dati
        for (let r = 0; r < rows.length; r++) {
            const rowBg = r % 2 === 0 ? [0.97, 0.98, 0.99] : [0.91, 0.93, 0.96];
            this.drawRect(42, this.cursorY - rowHeight, 511, rowHeight, rowBg, [0.8, 0.83, 0.88], 0.5);

            curX = 42;
            for (let c = 0; c < rows[r].length; c++) {
                const cellText = String(rows[r][c]);
                const font = c === 0 ? '/F2' : '/F1';
                this.drawText(cellText, curX + 4, this.cursorY - 9.5, font, 6.9, [0.15, 0.15, 0.2]);
                curX += colWidths[c];
            }
            this.cursorY -= rowHeight;
        }
        this.cursorY -= 5;
    }

    buildPDF(outputPath) {
        if (this.currentPage) {
            this.endPage();
        }

        const font1 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>`);
        const font2 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>`);
        const font3 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Courier /Encoding /WinAnsiEncoding >>`);
        const font4 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Courier-Bold /Encoding /WinAnsiEncoding >>`);

        const pageObjIndices = [];
        for (const page of this.pages) {
            const pObj = this.addObject(`<<
/Type /Page
/Parent 0 R
/MediaBox [0 0 ${this.pageWidth} ${this.pageHeight}]
/Contents ${page.streamIndex} 0 R
/Resources <<
  /Font <<
    /F1 ${font1} 0 R
    /F2 ${font2} 0 R
    /F3 ${font3} 0 R
    /F4 ${font4} 0 R
  >>
>>
>>`);
            pageObjIndices.push(pObj);
        }

        const kidsStr = pageObjIndices.map(idx => `${idx} 0 R`).join(' ');
        const pagesRootIndex = this.addObject(`<<
/Type /Pages
/Kids [${kidsStr}]
/Count ${pageObjIndices.length}
>>`);

        for (const idx of pageObjIndices) {
            this.objects[idx - 1] = this.objects[idx - 1].replace('/Parent 0 R', `/Parent ${pagesRootIndex} 0 R`);
        }

        const catalogIndex = this.addObject(`<<
/Type /Catalog
/Pages ${pagesRootIndex} 0 R
>>`);

        let pdf = `%PDF-1.4\n%\xE2\xE3\xCF\xD3\n`;
        const offsets = [];

        for (let i = 0; i < this.objects.length; i++) {
            offsets.push(Buffer.byteLength(pdf, 'latin1'));
            pdf += `${i + 1} 0 obj\n${this.objects[i]}\nendobj\n`;
        }

        const xrefStart = Buffer.byteLength(pdf, 'latin1');
        pdf += `xref\n0 ${this.objects.length + 1}\n0000000000 65535 f \n`;
        for (const off of offsets) {
            pdf += `${String(off).padStart(10, '0')} 00000 n \n`;
        }

        pdf += `trailer\n<<\n/Size ${this.objects.length + 1}\n/Root ${catalogIndex} 0 R\n>>\nstartxref\n${xrefStart}\n%%EOF\n`;

        fs.writeFileSync(outputPath, pdf, 'latin1');
        console.log(`PDF generato con successo: ${outputPath} (${this.pages.length} pagine)`);
    }
}

// Inizializzazione documento
const doc = new PDFBuilder();

// =========================================================================
// PAGINA 1: FRONTESPIZIO & ARCHITETTURA A 1024 BYTE
// =========================================================================
doc.addPage();

// Hero Header Banner
doc.drawRect(42, 690, 511, 110, [0.07, 0.14, 0.28], [0.1, 0.6, 0.85], 2);
doc.drawRect(42, 690, 511, 5, [0.1, 0.65, 0.9], null);
doc.drawText("MANIC MINER MSX - GUIDA TECNICA", 60, 768, '/F2', 18, [1, 1, 1]);
doc.drawText("Configurazione di una Caverna e Funzionamento dei Tile Conveyor", 60, 746, '/F2', 11, [0.2, 0.82, 1.0]);
doc.drawText("Specifiche della Struttura a 1024 Byte, Griglia di Layout, Meccaniche di Gioco e Codifica dei Nastri", 60, 727, '/F1', 8.2, [0.85, 0.9, 0.95]);
doc.drawText("Piattaforma target: MSX1 (Z80 @ 3.58 MHz, VDP TMS9918A Screen 2, MegaROM Mapper)", 60, 710, '/F1', 7.4, [0.65, 0.78, 0.92]);

doc.cursorY = 674;

doc.addTitle("1. Architettura Strutturale di una Caverna (1024 Byte)");
doc.addParagraph("Nel porting MSX di Manic Miner, ogni Caverna (livello di gioco) occupa una struttura dati rigorosamente autocontenuta e fissa di esattamente 1024 byte (1 KB). Questa tabella definisce in modo deterministico la geometria del livello, la grafica e i colori dei blocchi, lo spawn del protagonista Miner Willy, il portale di uscita, gli oggetti collezionabili, i nemici (guardiani orizzontali e verticali), la riserva d'aria e i parametri fisici speciali.");

doc.addParagraph("Le 20 caverne risiedono nei file asm all'interno della cartella rooms/ e vengono incluse nella cartuccia MegaROM divise in banchi (Bank 1: stanze 0..11, Bank 2: stanze 12..19). All'avvio di un livello, la routine LoadRoomAndRestart seleziona il banco corretto tramite il mapper hardware e carica la stanza in RAM.");

doc.addHeading2("Mappa Completa degli Offset di Memoria di una Caverna (Offset 0..1023)");

const mapHeaders = ["Offset (Dec)", "Dim.", "Sezione ASM", "Funzione e Ruolo nel Motore di Gioco"];
const mapWidths = [60, 36, 145, 270];
const mapRows = [
    ["0..511", "512 B", "CavernLayout", "Matrice 16x32 delle celle (contiene gli attributi colore delle tile)"],
    ["512..543", "32 B", "CavernTile / Name", "Nome della stanza visualizzato nell'HUD (stringa ASCII 32 caratteri)"],
    ["544..615", "72 B", "CavernTilesDef (8x9)", "Definizione degli 8 tipi di blocchi (1 byte colore + 8 byte bitmap)"],
    ["616..622", "7 B", "WillyAppearanceAndPos", "Coordinata Y*2, animazione, direzione, indirizzo attribute buffer"],
    ["623..626", "4 B", "ConveyorData", "Configurazione nastro trasportatore: direzione, indirizzo video, lungh."],
    ["627", "1 B", "BorderColor", "Colore hardware del bordo schermo MSX (0..15 TMS9918A)"],
    ["628", "1 B", "ApexPause", "Pausa in frame all'apice del salto verticale (0 = default 3 frame)"],
    ["629..654", "26 B", "LocationColorItems", "Tabella di un massimo di 5 oggetti/chiavi (5 byte cad. + term. 255)"],
    ["655..691", "37 B", "CavernPortal", "Attributo colore, 32 byte bitmap (4 frame), indirizzi VRAM portale"],
    ["692..699", "8 B", "ItemGraphic", "Bitmap 8x8 dell'oggetto raccoglibile caratteristico della caverna"],
    ["700", "1 B", "InitialAir", "Riserva iniziale d'aria per il conto alla rovescia (es. 63)"],
    ["701", "1 B", "GameClock", "Velocita iniziale del clock timer di gioco (es. 252)"],
    ["702..730", "29 B", "HGuardians", "Fino a 4 guardiani orizzontali (7 byte ciascuno + terminatore 255)"],
    ["731", "1 B", "AirSpeed", "Ampiezza della parabola di salto orizzontale (0 = default 1.25 px/fr)"],
    ["732", "1 B", "AirDepleteRate", "Velocita di consumo dell'aria (0 = default DEFAULT_AIR_DEPLETE_RATE)"],
    ["733", "1 B", "VGuardians", "Configurazione guardiano verticale (o terminatore 255 se assente)"],
    ["734..735", "2 B", "Unused3", "Byte di riserva / allineamento (impostati a 0, 0)"],
    ["736..767", "32 B", "GraphicElement", "Elemento decorativo speciale (es. pescespada in Central Cavern)"],
    ["768..1023", "256 B", "GraphicGuardian", "Sprite animati dei guardiani della caverna (8 frame 16x16 pixel)"]
];
doc.addTable(mapHeaders, mapRows, mapWidths);

doc.addCallout("REGOLA FONDAMENTALE DEI 1024 BYTE",
    "Tutti i file delle caverne in rooms/*.asm devono misurare ESATTAMENTE 1024 byte. Se una sezione contiene meno elementi (es. solo 3 chiavi o 1 nemico), lo spazio rimanente deve essere terminato con 255 (0xFF) e completato con zeri di riempimento. Qualsiasi disallineamento altera gli offset successivi mandando in crash il motore.",
    "warn"
);

// =========================================================================
// PAGINA 2: LA MATRICE DI LAYOUT (OFFSET 0..511)
// =========================================================================
doc.addPage();

doc.addTitle("2. La Matrice di Layout (Offset 0..511 - 512 Byte)");
doc.addParagraph("L'area giocabile di ogni caverna e' una griglia bidimensionale di 16 righe verticali per 32 colonne orizzontali (16 x 32 = 512 blocchi da 8x8 pixel, equivalenti a una risoluzione di gioco di 256x128 pixel). Le 8 righe inferiori dello schermo MSX (righe 16..23, 64 pixel verticali) sono riservate all'interfaccia utente (HUD: nome stanza, punteggio, vite rimaste e barra dell'aria).");

doc.addHeading2("Come Funziona la Codifica delle Celle nel Layout");
doc.addParagraph("A differenza di molti motori a tile in cui la matrice contiene un semplice indice logico (0, 1, 2, ...), in Manic Miner ogni byte della matrice contiene il VALORE DI ATTRIBUTO DI COLORE del tile corrispondente dichiarato nella definizione dei blocchi (Offset 544..615)!");

doc.addParagraph("All'inizializzazione del livello, la routine Z80 UnpackRoomLayout (in inc/vdp.asm) esegue una scansione sequenziale dei 512 byte del layout e li confronta con gli attributi dichiarati nei blocchi di definizione tile (IX + 0*9, IX + 1*9, ... IX + 7*9):");

doc.addCodeBlock([
    "; Da inc/vdp.asm - Routine UnpackRoomLayout:",
    "UnpackRoomLayout:",
    "    ld   ix, (room_ptr) : ld de, OFFSET_TILES : add ix, de ; IX = room_ptr + 544",
    "    ld   hl, (room_ptr) : ld de, unpacked_layout : ld bc, 512",
    ".byte_loop:",
    "    ld   a, (hl)               ; Legge byte attributo dalla matrice di layout",
    "    inc  hl",
    "    cp   (ix + 0*9) : jr z, .is_bg        ; Corrisponde ad attributo Tile 0 (Sfondo)?",
    "    cp   (ix + 3*9) : jr z, .is_wall      ; Corrisponde ad attributo Tile 3 (Muro)?",
    "    cp   (ix + 1*9) : jr z, .is_floor     ; Corrisponde ad attributo Tile 1 (Pavimento)?",
    "    cp   (ix + 2*9) : jr z, .is_crumbling ; Corrisponde ad attributo Tile 2 (Sgretolabile)?",
    "    cp   (ix + 4*9) : jr z, .is_conveyor  ; Corrisponde ad attributo Tile 4 (Nastro Conveyor)?",
    "    cp   (ix + 5*9) : jr z, .is_nasty1    ; Corrisponde ad attributo Tile 5 (Nasty 1)?",
    "    cp   (ix + 6*9) : jr z, .is_nasty2    ; Corrisponde ad attributo Tile 6 (Nasty 2)?",
    "    cp   (ix + 7*9) : jr z, .is_extra     ; Corrisponde ad attributo Tile 7 (Extra)?",
    ".is_bg:        xor a : jr .store_cell     ; Salva indice 0 in unpacked_layout",
    ".is_floor:     ld a, 1 : jr .store_cell   ; Salva indice 1",
    ".is_crumbling: ld a, 2 : jr .store_cell   ; Salva indice 2",
    ".is_wall:      ld a, 3 : jr .store_cell   ; Salva indice 3",
    ".is_conveyor:  ld a, 4 : jr .store_cell   ; Salva indice 4",
    ".is_nasty1:    ld a, 5 : jr .store_cell   ; Salva indice 5",
    ".is_nasty2:    ld a, 6 : jr .store_cell   ; Salva indice 6",
    ".is_extra:     ld a, 7",
    ".store_cell:   ld (de), a : inc de : dec bc : ld a, b : or c : jr nz, .byte_loop : ret"
]);

doc.addHeading2("Regola di Consistenza Obbligatoria per il Layout");
doc.addParagraph("I valori numerici inseriti nelle 512 celle di CavernLayout DEVONO corrispondere esattamente al byte di attributo dichiarato all'offset del tile. Se per esempio il nastro trasportatore (Tile 4) ha attributo 14, nella matrice di layout i blocchi del nastro devono valere 14. Se si modifica il colore del nastro senza aggiornare le celle corrispondenti del layout, UnpackRoomLayout non riconoscera' il blocco e lo interpretera' come sfondo trasparente (Tile 0)!");

doc.addCallout("STRUTTURA VISIVA DELLA GRIGLIA",
    "La matrice di layout si estende da Riga 0 (sommita' del cielo) a Riga 15 (pavimento inferiore). La colonna 0 e la colonna 31 sono tipicamente occupate da blocchi Muro (Tile 3) per impedire la fuoriuscita del protagonista dai bordi laterali dello schermo.",
    "tip"
);

// =========================================================================
// PAGINA 3: DEFINIZIONE DEGLI 8 TILE DI BASE (OFFSET 544..615)
// =========================================================================
doc.addPage();

doc.addTitle("3. Definizione degli 8 Tile di Base (Offset 544..615 - 72 Byte)");
doc.addParagraph("Ogni caverna dispone di esattamente 8 tipi di blocchi grafici. Ciascun blocco occupa esattamente 9 byte consecutivi: il primo byte e' l'Attributo di Colore, mentre i restanti 8 byte definiscono la Bitmap 8x8 (1 byte per ogni scanline verticale da 0 a 7):");

const tileHeaders = ["ID", "Offset", "Etichetta ASM", "Proprieta Fisiche e Comportamento nel Motore"];
const tileWidths = [24, 46, 125, 316];
const tileRows = [
    ["0", "544..552", "CavernBackground", "Sfondo/Aria vuota: completamente attraversabile da Willy e nemici."],
    ["1", "553..561", "CavernFloor", "Pavimento solido: calpestabile da Willy; solido per salti e cadute."],
    ["2", "562..570", "CavernCrumblingFloor", "Pavimento sgretolabile: scompare progressivamente in 8 stadi se calpestato."],
    ["3", "571..579", "CavernWall", "Muro: solido da tutti e 4 i lati. Blocca Willy e delimita la caverna."],
    ["4", "580..588", "CavernConveyor", "Nastro trasportatore: solido, trascina Willy orizzontalmente ed e' animato."],
    ["5", "589..597", "CavernNasty1", "Ostacolo mortale statico tipo 1: contatto letale istantaneo per Willy."],
    ["6", "598..606", "CavernNasty2", "Ostacolo mortale statico tipo 2: contatto letale (es. stalattiti, lava)."],
    ["7", "607..615", "CavernExtra", "Elemento decorativo / speciale (solido o passivo in base alla stanza)."]
];
doc.addTable(tileHeaders, tileRows, tileWidths);

doc.addHeading2("Struttura dell'Attributo Colore (Byte 0) e Mappatura su MSX TMS9918A");
doc.addParagraph("L'attributo colore segue lo standard video dello ZX Spectrum: Bit 0..2 = INK (colore primo piano 0..7), Bit 3..5 = PAPER (colore sfondo 0..7), Bit 6 = BRIGHT (luminosita' alta). Il chip video MSX (TMS9918A in Screen 2) converte tale valore tramite una tabella hardware interna:");
doc.addBullet("Formula Attributo = (PAPER * 8) + INK + (BRIGHT * 64).");
doc.addBullet("Esempio: Paper Nero (0), Ink Rosso (2), Normal (0) -> Attributo = 2.");
doc.addBullet("Esempio con Bright: Paper Rosso (2 = +16), Ink Giallo (6), Bright (64) -> Attributo = 16 + 6 + 64 = 86.");
doc.addBullet("Se si desidera un blocco su sfondo Verde (Paper 4 = +32) con inchiostro Bianco (Ink 7): Attributo = 32 + 7 = 39.");

doc.addHeading2("Esempio Pratico: Definizione Tile da CentralCavern.asm");
doc.addCodeBlock([
    "; Da rooms/CentralCavern.asm:",
    "CentralCavernBackground:     DEFB 0, 0,0,0,0,0,0,0,0                     ; Attr 0 (Nero)",
    "CentralCavernFloor:          DEFB 66, 255,255,219,110,197,64,0,0         ; Attr 66 (Bright 1, Ink 2)",
    "CentralCavernCrumblingFloor: DEFB 2, 255,219,165,36,82,32,8,0            ; Attr 2 (Ink 2 Rosso)",
    "CentralCavernWall:           DEFB 22, 34,255,136,255,34,255,136,255      ; Attr 22 (Paper 2, Ink 6)",
    "CentralCavernConveyor:       DEFB 4, 240,102,240,102,0,153,255,0         ; Attr 4 (Ink 4 Verde)",
    "CentralCavernNasty1:         DEFB 68, 68,40,148,81,53,214,88,16          ; Attr 68 (Bright 1, Ink 4)",
    "CentralCavernNasty2:         DEFB 5, 255,254,126,124,76,76,8,8           ; Attr 5 (Ink 5 Ciano)",
    "CentralCavernExtra:          DEFB 0, 0,0,0,0,0,0,0,0                     ; Non usato"
]);

doc.addCallout("GESTIONE DEI COLORI SU MSX SCREEN 2",
    "A differenza dello Spectrum in cui ogni cella 8x8 condivide un unico attributo di colore per tutti gli 8 pixel verticali, su MSX Screen 2 la Pattern Color Table (PCT) memorizza un byte di colore per ciascuna delle 8 linee di scansione. Il motore MSX Manic Miner espande automaticamente il singolo attributo su tutte le 8 linee, garantendo fedelta' e compatibilita'.",
    "info"
);

// =========================================================================
// PAGINA 4: FOCUS SULLA CONFIGURAZIONE DEI TILE CONVEYOR
// =========================================================================
doc.addPage();

doc.addTitle("4. Focus Dettagliato: Configurazione dei Tile Conveyor");
doc.addParagraph("I Tile Conveyor ('tail conveyor' / nastri trasportatori) sono piattaforme orizzontali solide dotate di movimento dinamico: trascinano costantemente Miner Willy verso sinistra o destra e presentano un'animazione grafica ciclica continua.");

doc.addHeading2("4.1 Definizione Grafica e Cromatica (Tile 4, Offset 580..588 - 9 Byte)");
doc.addParagraph("Il blocco Tile 4 all'offset 580 definisce l'aspetto visivo e i colori del nastro trasportatore:");

doc.addCodeBlock([
    "; Esempio da rooms/CentralCavern.asm:",
    "CentralCavernConveyor:",
    "    DEFB 4                           ; Byte 0: Attributo colore (4 = Ink Verde su Paper Nero)",
    "    DEFB 240, 102, 240, 102, 0, 153, 255, 0 ; Byte 1..8: Bitmap 8x8 scanlines del nastro",
    "",
    "; Esempio da rooms/TheColdRoom.asm:",
    "TheColdRoomConveyor:",
    "    DEFB 14                          ; Byte 0: Attributo colore (14 = Ink Giallo su Paper Blu)",
    "    DEFB 240, 102, 240, 102, 0, 153, 255, 0 ; Bitmap rulli/catena",
    "",
    "; Esempio da rooms/EugeneLair.asm:",
    "EugeneLairConveyor:",
    "    DEFB 86                          ; Byte 0: Attributo colore (86 = Bright 1, Paper Rosso, Ink Giallo)",
    "    DEFB 252, 102, 252, 102, 0, 0, 0, 0     ; Bitmap nastro piatto con binario"
]);

doc.addHeading2("4.2 Inserimento del Nastro nella Matrice di Layout (Offset 0..511)");
doc.addParagraph("Nella matrice di layout (righe 0..15, colonne 0..31), tutti i blocchi che compongono il nastro devono contenere ESATTAMENTE il byte di attributo dichiarato al byte 0 di CavernConveyor. Ad esempio, in The Cold Room (riga 11, colonne 3..6):");
doc.addCodeBlock([
    "; Riga 11 di TheColdRoomLayout:",
    "    DEFB 22, 8, 8, 14, 14, 14, 14, 8, ...  ; Col 3..6 contengono '14' (Tile 4 Conveyor)"
]);

doc.addHeading2("4.3 I Parametri di Controllo: ConveyorData (Offset 623..626 - 4 Byte)");
doc.addParagraph("All'offset 623 della caverna si trova la struttura fondamentale di 4 byte che istruisce il motore di gioco su dove si trova il nastro, verso dove scorre e quanti blocchi e' lungo:");

const convDataHeaders = ["Byte", "Offset", "Parametro ASM", "Descrizione Dettagliata e Valori Accettati"];
const convDataWidths = [30, 45, 120, 316];
const convDataRows = [
    ["0", "623", "conveyor_dir", "Direzione di scorrimento: 0 = SINISTRA (Left), 1 = DESTRA (Right)."],
    ["1..2", "624..625", "conveyor_address", "Indirizzo video Spectrum (Word Little-Endian) che codifica (Row, Col)."],
    ["3", "626", "conveyor_len", "Lunghezza del nastro in numero di tile (es. 20, 10, 4). Se 0, nessun nastro."]
];
doc.addTable(convDataHeaders, convDataRows, convDataWidths);

doc.addHeading3("Come Calcolare l'Indirizzo Video di conveyor_address a partire da (Row, Col)");
doc.addParagraph("Il formato dell'indirizzo video a 16 bit (Word) e' ereditato dall'architettura video dello ZX Spectrum (indirizzo base 28672 / 0x7000). Il motore MSX estrae la riga e la colonna con le seguenti istruzioni bitwise in Gfx_DrawConveyorsAndRamps:");
doc.addCodeBlock([
    "; Da inc/vdp.asm: Decodifica di DE (conveyor_address)",
    "    ld   a, e : and  31 : ld (conveyor_col), a               ; Col = E & 31",
    "    ld   a, e : and  %11100000 : rrca : rrca : rrca : rrca : rrca : ld b, a",
    "    ld   a, d : and  %00001000 : or b : ld (conveyor_row), a  ; Row = (D & 8) | ((E >> 5) & 7)"
]);

doc.addCallout("FORMULA MATEMATICA UNIVERSALE DELL'INDIRIZZO CONVEYOR",
    "1) Se il nastro e' posizionato nelle Righe 0..7 (terzo superiore del playfield):\n" +
    "   Indirizzo = 28672 + (Row * 32) + Col\n\n" +
    "2) Se il nastro e' posizionato nelle Righe 8..15 (terzo medio del playfield):\n" +
    "   Indirizzo = 30720 + ((Row - 8) * 32) + Col     [ovvero 28672 + 2048 + (Row - 8) * 32 + Col]",
    "tip"
);

const exHeaders = ["Caverna", "Riga (Row)", "Colonna Iniziale", "Lunghezza", "Direzione", "Valore DEFW (Dec / Hex)"];
const exWidths = [95, 60, 75, 55, 65, 161];
const exRows = [
    ["Central Cavern", "Riga 9", "Colonna 8", "20 tile", "0 (Sinistra)", "DEFW 30760 ($7828)"],
    ["The Cold Room", "Riga 11", "Colonna 3", "4 tile", "1 (Destra)", "DEFW 30819 ($7863)"],
    ["Eugene's Lair", "Riga 8", "Colonna 18", "10 tile", "0 (Sinistra)", "DEFW 30738 ($7812)"]
];
doc.addTable(exHeaders, exRows, exWidths);

// =========================================================================
// PAGINA 5: ANIMAZIONE VDP & FISICA DEL CONVEYOR
// =========================================================================
doc.addPage();

doc.addTitle("4.4 Il Motore di Animazione Hardware VDP MSX (inc/vdp.asm)");
doc.addParagraph("Sul computer MSX1, la grafica delle tile risiede nella Pattern Generator Table (PGT) della VRAM del chip Texas Instruments TMS9918A. Nella modalita' Screen 2, ogni singola cella 8x8 dell'area di gioco possiede una propria locazione dedicata di 8 byte in VRAM.");

doc.addParagraph("Durante ogni ciclo del loop di gioco, la routine Gfx_AnimateConveyor aggiorna in tempo reale la VRAM PGT per simulare uno scorrimento fluido continuo, ruotando i bit delle scanline:") ;

doc.addBullet("Se il nastro scorre verso SINISTRA (conveyor_dir = 0):");
doc.addParagraph("   - Scanline 0 ruota a SINISTRA di 2 bit tramite due istruzioni RLCA consecutive.", 7.8, [0.2, 0.2, 0.25], 18);
doc.addParagraph("   - Scanline 1 resta IMMOBILE (funge da guida centrale e asse di contrasto visivo).", 7.8, [0.2, 0.2, 0.25], 18);
doc.addParagraph("   - Scanline 2 ruota a DESTRA di 2 bit tramite due istruzioni RRCA consecutive.", 7.8, [0.2, 0.2, 0.25], 18);
doc.addBullet("Se il nastro scorre verso DESTRA (conveyor_dir = 1):");
doc.addParagraph("   - Scanline 0 ruota a DESTRA di 2 bit tramite due istruzioni RRCA consecutive.", 7.8, [0.2, 0.2, 0.25], 18);
doc.addParagraph("   - Scanline 1 resta IMMOBILE.", 7.8, [0.2, 0.2, 0.25], 18);
doc.addParagraph("   - Scanline 2 ruota a SINISTRA di 2 bit tramite due istruzioni RLCA consecutive.", 7.8, [0.2, 0.2, 0.25], 18);
doc.addBullet("Le Scanline 3..7 rimangono statiche, garantendo che la struttura di supporto del nastro non vibri.");

doc.addParagraph("Una volta calcolate le nuove scanline in RAM (buffer conveyor_tile_ram), la routine invia direttamente i 3 byte alla porta dati VDP ($98) per tutte le celle orizzontali del nastro, calcolando l'indirizzo VRAM come H = conveyor_row e L = Col * 8.");

doc.addTitle("4.5 Meccanica Fisica e Interazione con Miner Willy");
doc.addParagraph("L'integrazione del nastro nel motore fisico e nel movimento del giocatore coinvolge tre componenti principali in inc/physics.asm e inc/player.asm:");

doc.addHeading2("1. Controllo di Solidita del Terreno (CheckConveyorOrRampCell)");
doc.addParagraph("Quando il motore verifica se una cella sotto i piedi di Willy o davanti a lui e' solida, controlla se e' presente un conveyor attivo (conveyor_len > 0), se la riga corrisponde a conveyor_row e se la colonna rientra nell'intervallo [conveyor_col .. conveyor_col + conveyor_len - 1]. In caso positivo, il terreno e' certificato come solido.");

doc.addHeading2("2. Rilevamento Calpestio del Giocatore (CheckWillyOnConveyor)");
doc.addParagraph("A ogni frame di movimento a terra, il motore calcola la riga dei piedi del protagonista: RowPiedi = (WillyY + 16) / 8. Quindi interroga le celle corrispondenti sia al piede sinistro (WillyX) che al piede destro (WillyX + 7). Se una delle due tocca Tile 4 o rientra nei limiti del nastro, viene attivato il Carry Flag (Willy e' sul nastro).");

doc.addHeading2("3. Forza di Trascinamento e Risposta ai Controlli (.on_conveyor_ground)");
doc.addBullet("Trascinamento Automatico: Se Willy si trova sul nastro e il giocatore non tocca i controlli, Willy viene trascinato a 1 pixel/frame nella direzione del nastro (flag conveyor_caught = 1).");
doc.addBullet("Resistenza Controcorrente: Se il giocatore preme la freccia opposta alla direzione del nastro, Willy puo' contrastare la forza e camminare in senso contrario, pur subendo una sensibile riduzione di avanzamento.");
doc.addBullet("Salto Verticale Neutro: Se Willy salta senza premere frecce direzionali, il salto e' rigorosamente verticale: sale e scende nello stesso punto senza inerzia laterale!");
doc.addBullet("Salto Direzionale con Inerzia: Se Willy salta spingendo nella direzione del nastro o controcorrente, il salto acquisisce l'impulso corrispondente, consentendo salti lunghi o scavalcamenti tattici.");
doc.addBullet("Disabilitazione dello Step-Down: Sulle piattaforme standard Willy esegue uno 'step-down' morbido di 1 tile sui dislivelli; sui conveyor lo step-down e' esplicitamente DISABILITATO. A fine nastro Willy non scende gradini ma precipita immediatamente nel vuoto, rendendo i salti a tempo indispensabili!");

doc.addCallout("ATTENZIONE: RIDUZIONE LUNGHEZZA E TILE CONGELATI",
    "Se si riduce conveyor_len in ConveyorData (es. da 10 a 9) senza modificare la matrice di layout, le prime 9 tile saranno animate regolarmente, MA la decima tile rimarra' visibile e 'congelata' (non animata)! Questo accade perche' VDP_DrawRoom disegna a video tutti i blocchi presenti nella mappa a 512 byte. Per accorciare il nastro ed eliminare i blocchi residui, bisogna SEMPRE sostituire i blocchi eccedenti nel layout con il codice di sfondo (Tile 0, es. 16 in Eugene's Lair).",
    "warn"
);

// =========================================================================
// PAGINA 6: WILLY SPAWN, PORTALE, OGGETTI & NEMICI
// =========================================================================
doc.addPage();

doc.addTitle("5. Spawn di Miner Willy, Portale e Oggetti Collezionabili");

doc.addHeading2("Spawn e Aspetto Iniziale di Willy (Offset 616..622 - 7 Byte)");
doc.addParagraph("Questi 7 byte determinano la posizione esatta in pixel e lo stato in cui Miner Willy compare all'inizio della caverna o dopo aver perso una vita:");

doc.addCodeBlock([
    "; Esempio da rooms/CentralCavern.asm:",
    "CentralCavernWillyAppearanceAndPosition:",
    "    DEFB 208           ; Byte 0: Coordinata Y in pixel moltiplicata per 2 (208 / 2 = 104 pixel)",
    "    DEFB 0             ; Byte 1: Frame di animazione iniziale di Willy (0..3)",
    "    DEFB 0             ; Byte 2: Direzione e flag movimento (0 = rivolto a Destra, 1 = Sinistra)",
    "    DEFB 0             ; Byte 3: Indicatore di stato in volo (0 = a terra)",
    "    DEFW 23970         ; Byte 4..5: Indirizzo attribute buffer ZX Spectrum (Row 13, Col 2)",
    "    DEFB 0             ; Byte 6: Contatore animazione salto iniziale (0)"
]);

doc.addHeading2("Configurazione degli Oggetti Collezionabili / Chiavi (Offset 629..654 - 26 Byte)");
doc.addParagraph("Ogni caverna puo' contenere fino a un massimo di 5 oggetti raccoglibili (chiavi, calici, diamanti). Ogni oggetto occupa un blocco di 5 byte, e la lista DEVE tassativamente terminare con il byte terminatore 255 (0xFF):");

doc.addCodeBlock([
    "; Esempio di definizione item in rooms/CentralCavern.asm:",
    "CentralCavernLocationColorItems:",
    "    DEFB 3 : DEFW 23561 : DEFB 96 : DEFB 255   ; Item 1: Colore 3, Posizione (Row 0, Col 9)",
    "    DEFB 4 : DEFW 23581 : DEFB 96 : DEFB 255   ; Item 2: Colore 4, Posizione (Row 0, Col 29)",
    "    DEFB 5 : DEFW 23600 : DEFB 96 : DEFB 255   ; Item 3: Colore 5, Posizione (Row 1, Col 16)",
    "    DEFB 6 : DEFW 23704 : DEFB 96 : DEFB 255   ; Item 4: Colore 6, Posizione (Row 4, Col 24)",
    "    DEFB 3 : DEFW 23774 : DEFB 96 : DEFB 255   ; Item 5: Colore 3, Posizione (Row 6, Col 30)",
    "    DEFB 255                                   ; Terminatore lista oggetti (0xFF)"
]);

doc.addParagraph("Formula di calcolo per l'indirizzo attribute buffer a 16 bit dell'oggetto: Addr = 23552 + (Row * 32) + Col. La bitmap grafica dell'oggetto 8x8 e' definita all'offset 692 (8 byte).");

doc.addHeading2("Il Portale di Uscita (Offset 655..691 - 37 Byte)");
doc.addParagraph("Il portale e' il punto di arrivo di Willy. Rimane inattivo fino a quando non sono state raccolte tutte le chiavi della caverna, momento in cui inizia a lampeggiare ed e' pronto per completare il livello:");
doc.addBullet("Byte 0 (Offset 655): Attributo colore del portale (es. 14).");
doc.addBullet("Byte 1..32 (Offset 656..687): 32 byte di bitmap grafica che compongono i 4 fotogrammi animati (16x16 pixel).");
doc.addBullet("Byte 33..34 (Offset 688..689): Indirizzo attribute buffer nel formato Spectrum: Addr = 23552 + (Row * 32) + Col.");
doc.addBullet("Byte 35..36 (Offset 690..691): Indirizzo nello screen buffer: Addr = 24576 + (Row * 32) + Col.");

doc.addTitle("6. I Nemici della Caverna (Guardiani Orizzontali e Verticali)");
doc.addParagraph("Ogni caverna supporta fino a 4 Guardiani Orizzontali indipendenti (29 byte totali all'offset 702, composti da 4 slot da 7 byte piu' il terminatore 255) e 1 Guardiano Verticale / Boss all'offset 733:");

const gHeaders = ["Byte", "Parametro ASM", "Funzione e Ruolo"];
const gWidths = [45, 120, 346];
const gRows = [
    ["0", "Sprite ID / Colore", "ID dello sprite da visualizzare (0..28) o attributo colore."],
    ["1..2", "Spawn Addr", "Indirizzo attribute buffer per la riga Y e colonna X di partenza."],
    ["3", "Anim Frame / Dir", "Frame iniziale e direzione di pattugliamento (0 = Sinistra, 1 = Destra)."],
    ["4", "Min X", "Coordinata orizzontale minima in pixel (limite sinistro di inversione)."],
    ["5", "Max X", "Coordinata orizzontale massima in pixel (limite destro di inversione)."],
    ["6", "Velocita / Passo", "Passo di spostamento in pixel per frame (es. 1, 2, o -1, -2)."]
];
doc.addTable(gHeaders, gRows, gWidths);

doc.addParagraph("La grafica degli sprite dei guardiani e' allocata all'offset 768..1023 (256 byte, composti da 8 frame da 16x16 pixel o 16 frame da 16x8 pixel, renderizzati come sprite software ad alta velocita' nel VDP MSX).");

// =========================================================================
// PAGINA 7: PARAMETRI FISICI & GUIDA PASSO-PASSO DI BUILD
// =========================================================================
doc.addPage();

doc.addTitle("7. Parametri Ambientali e Fisica Avanzata");
doc.addParagraph("La struttura dati di una caverna consente di personalizzare le costanti fisiche per variare il gameplay e la difficolta':");

const physHeaders = ["Offset", "Dim.", "Etichetta ASM", "Effetto Fisico e Valori Tipici"];
const physWidths = [45, 36, 130, 300];
const physRows = [
    ["627", "1 B", "BorderColor", "Colore cornice hardware dello schermo MSX (0..15, es. 2 = Verde, 4 = Blu)."],
    ["628", "1 B", "ApexPause", "Frame di sosta all'apice del salto verticale (0 = default 3 frame, 1..6 frame)."],
    ["700", "1 B", "InitialAir", "Riserva iniziale d'aria (es. 63 = barra completa, 40 = livello a tempo rapido)."],
    ["701", "1 B", "GameClock", "Velocita clock interno (252 = velocita standard, 128 = velocita doppia)."],
    ["731", "1 B", "AirSpeed", "Preset parabola salto orizzontale: 0 = Default (1.25 px/fr), $FF = Lento (1.0 px/fr)."],
    ["732", "1 B", "AirDepleteRate", "Velocita consumo ossigeno: 0 = default, valori maggiori accelerano il consumo."]
];
doc.addTable(physHeaders, physRows, physWidths);

doc.addTitle("8. Guida Pratica: Creazione, Registrazione, Build e Test");
doc.addParagraph("Per creare e integrare una nuova caverna nel progetto Manic Miner MSX, seguire la seguente procedura:");

doc.addHeading2("Fase 1: Creazione del File della Caverna in rooms/");
doc.addParagraph("Creare un nuovo file assembly, ad esempio rooms/MiaCaverna.asm, compilando tutti i 1024 byte come illustrato nel template a pagina 8. Verificare che la somma totale dei byte sia rigorosamente 1024.");

doc.addHeading2("Fase 2: Assegnazione al Banco MegaROM e Tabella Puntatori");
doc.addParagraph("Aprire il file inc/rooms_bank1.asm (se la caverna e' compresa tra le prime 12) oppure inc/rooms_bank2.asm (se tra le successive 8) e includere il nuovo sorgente:");

doc.addCodeBlock([
    "; In inc/rooms_bank1.asm (oppure inc/rooms_bank2.asm):",
    "MiaCavernaStart:",
    "    INCLUDE \"../rooms/MiaCaverna.asm\"",
    "",
    "; In inc/game.asm (nella tabella RoomsListTable):",
    "RoomsListTable:",
    "    DW CentralCavernStart, TheColdRoomStart, TheMenagerieStart, ...",
    "    DW MiaCavernaStart        ; Aggiunge il puntatore alla nuova stanza"
]);

doc.addHeading2("Fase 3: Compilazione con SjASMPlus");
doc.addParagraph("Compilare il progetto da terminale PowerShell o tramite il task di VS Code 'buildMSX' (Ctrl+Shift+B):");

doc.addCodeBlock([
    "# Comando di compilazione ufficiale da riga di comando PowerShell:",
    "& 'C:\\Users\\87003101\\Documents\\Progetti\\asm\\sjasmplus\\sjasmplus.exe' `",
    "   --inc=./inc --inc=./config --fullpath --longptr `",
    "   --sld=out/ManicMiner.sld --lst=out/ManicMiner.lst --sym=out/ManicMiner.sym src/main.asm"
]);

doc.addHeading2("Fase 4: Esecuzione e Debug con openMSX");
doc.addParagraph("Avviare la ROM compilata sull'emulatore openMSX per verificare layout, animazione dei nastri e collisioni:");

doc.addCodeBlock([
    "# Avvio emulatore su macchina standard MSX1 europea:",
    "'C:\\Program Files\\openMSX\\openmsx.exe' -machine Sony_HB-75P -cart out\\ManicMiner.rom"
]);

doc.addCallout("SUGGERIMENTO DI TEST RAPIDO",
    "Per fare apparire immediatamente la nuova caverna all'avvio del gioco senza dover superare i livelli precedenti, modificare temporaneamente la variabile current_room in inc/vars.asm o in ResetFullGameState assegnandole l'indice desiderato (0..19).",
    "tip"
);

// =========================================================================
// PAGINA 8: TEMPLATE Z80 COMPLETO & TABELLA COLORI MSX
// =========================================================================
doc.addPage();

doc.addTitle("9. Template Z80 Completo per una Nuova Caverna (1024 Byte)");
doc.addParagraph("Di seguito viene fornito il template minimale pronto all'uso con un nastro trasportatore configurato:");

doc.addCodeBlock([
    "; MiaCaverna.asm - Caverna Personalizzata a 1024 Byte con Conveyor",
    "MiaCavernaLayout:            ; Offset 0..511 (512 Byte)",
    "    DEFB 22,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,22 ; Riga 0",
    "    ; ... (Ripetere per le 16 righe: le celle del nastro devono contenere 4) ...",
    "    ; Riga 9 con nastro trasportatore di 12 blocchi (Tile 4 ha attributo 4):",
    "    DEFB 22,66,66,0,0,0,0,0, 4,4,4,4,4,4,4,4, 4,4,4,4,0,0,0,0, 0,0,0,0,0,0,0,22",
    "    ; ... 512 byte totali ...",
    "",
    "MiaCavernaName:              ; Offset 512..543 (32 Byte)",
    "    DEFM \"         La Mia Caverna         \"",
    "",
    "MiaCavernaTiles:             ; Offset 544..615 (72 Byte = 8 Tile x 9 Byte)",
    "MiaCavernaBg:        DEFB 0,   0,0,0,0,0,0,0,0                    ; Tile 0 (Sfondo)",
    "MiaCavernaFloor:     DEFB 66,  255,255,219,110,197,64,0,0         ; Tile 1 (Pavimento)",
    "MiaCavernaCrumble:   DEFB 2,   255,219,165,36,82,32,8,0           ; Tile 2 (Sgretolabile)",
    "MiaCavernaWall:      DEFB 22,  34,255,136,255,34,255,136,255      ; Tile 3 (Muro)",
    "MiaCavernaConveyor:  DEFB 4,   240,102,240,102,0,153,255,0        ; Tile 4 (Nastro Conveyor)",
    "MiaCavernaNasty1:    DEFB 68,  68,40,148,81,53,214,88,16          ; Tile 5 (Nasty 1)",
    "MiaCavernaNasty2:    DEFB 5,   255,254,126,124,76,76,8,8          ; Tile 6 (Nasty 2)",
    "MiaCavernaExtra:     DEFB 0,   0,0,0,0,0,0,0,0                    ; Tile 7 (Extra)",
    "",
    "MiaCavernaWillySpawn:        ; Offset 616..622 (7 Byte)",
    "    DEFB 208, 0, 0, 0        ; Y*2 = 208 (Y=104), Frame 0, Dir 0 (Destra), A terra",
    "    DEFW 23970, 0            ; Addr buffer attributi (Row 13, Col 2), Jump counter 0",
    "",
    "MiaCavernaConveyorData:      ; Offset 623..626 (4 Byte)",
    "    DEFB 0                   ; Direzione: 0 = Sinistra, 1 = Destra",
    "    DEFW 30760               ; Addr video per Riga 9, Colonna 8 (Formula: 30720 + 1*32 + 8)",
    "    DEFB 12                  ; Lunghezza del nastro: 12 blocchi",
    "",
    "MiaCavernaBorderColor:       DEFB 2                      ; Offset 627 (Bordo Verde MSX)",
    "MiaCavernaApexPause:         DEFB 0                      ; Offset 628 (Pausa apice 0=default)",
    "MiaCavernaItems:             DEFB 3, 23561, 96, 255, 255 ; Offset 629..654 (Item + term)",
    "                             .fill 21, 0                 ; Padding a 26 byte",
    "MiaCavernaPortal:            DEFB 14 : .fill 32, 255     ; Offset 655..691 (Portale)",
    "                             DEFW 23997, 26813",
    "MiaCavernaItemGraphic:       DEFB 48,72,136,144,104,4,10,4 ; Offset 692..699 (Bitmap)",
    "MiaCavernaInitialAir:        DEFB 63                     ; Offset 700 (Aria iniziale)",
    "MiaCavernaGameClock:         DEFB 252                    ; Offset 701 (Clock)",
    "MiaCavernaHGuardians:        DEFB 255 : .fill 28, 0      ; Offset 702..730 (Guardiani)",
    "MiaCavernaAirSpeed:          DEFB 0                      ; Offset 731 (Preset parabola)",
    "MiaCavernaAirDepleteRate:    DEFB 0                      ; Offset 732 (Consumo aria)",
    "MiaCavernaVGuardians:        DEFB 255                    ; Offset 733 (Guardiano vert.)",
    "MiaCavernaUnused3:           DEFB 0, 0                   ; Offset 734..735",
    "MiaCavernaGraphicElement:    .fill 32, 0                 ; Offset 736..767 (Decorazione)",
    "MiaCavernaGraphicGuardian:   .fill 256, 0                ; Offset 768..1023 (Sprite Nemici)"
]);

doc.addTitle("10. Tabella di Conversione Colori ZX Spectrum -> MSX (TMS9918A)");

const cHeaders = ["Colore Spectrum", "Indice", "PAPER (+Val)", "PAPER Bright (+Val)", "Colore MSX (TMS9918A)"];
const cWidths = [105, 45, 95, 105, 161];
const cRows = [
    ["Nero (Black)", "0", "+0", "+64 (Grigio Scuro)", "MSX_BLACK (1)"],
    ["Blu (Blue)", "1", "+8", "+72", "MSX_DARK_BLUE (4) / LIGHT_BLUE (5)"],
    ["Rosso (Red)", "2", "+16", "+80", "MSX_MEDIUM_RED (8) / LIGHT_RED (9)"],
    ["Magenta (Purple)", "3", "+24", "+88", "MSX_MAGENTA (13)"],
    ["Verde (Green)", "4", "+32", "+96", "MSX_MEDIUM_GREEN (2) / LIGHT_GREEN (3)"],
    ["Ciano (Cyan)", "5", "+40", "+104", "MSX_CYAN (7)"],
    ["Giallo (Yellow)", "6", "+48", "+112", "MSX_DARK_YELLOW (10) / LIGHT_YELLOW (11)"],
    ["Bianco (White)", "7", "+56", "+120", "MSX_GRAY (14) / MSX_WHITE (15)"]
];
doc.addTable(cHeaders, cRows, cWidths);

// Salvataggio del documento PDF
const outputPath = path.join(__dirname, 'Guida_Configurazione_Caverna_e_Tile_Conveyor.pdf');
doc.buildPDF(outputPath);
