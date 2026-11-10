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
        this.margin = 40;
        this.cursorY = this.pageHeight - this.margin;
    }

    addObject(content) {
        this.objects.push(content);
        return this.objects.length;
    }

    addPage() { console.log(Page  added, last cursorY: \);
        if (this.currentPage) {
            this.endPage();
        }
        this.currentStream = [];
        this.cursorY = this.pageHeight - this.margin - 24; // Spazio per running header
        this.currentPage = {
            streamIndex: 0,
            pageIndex: this.pages.length + 1
        };
        this.pages.push(this.currentPage);
    }

    endPage() {
        const pNum = this.currentPage.pageIndex;
        
        // Running Header (dalla pagina 2 in poi)
        let headerStream = "";
        if (pNum > 1) {
            headerStream += `
0.48 0.54 0.64 RG
0.5 w
40 812 m 555 812 l S
BT
/F1 7.2 Tf
0.32 0.38 0.48 rg
40 816 Td
(MANIC MINER MSX - ARCHITETTURA DELLA MAPPA, LAYOUT E ASSOCIAZIONE TILE) Tj
ET
`;
        }

        // Running Footer con numero pagina
        const footerStream = `
0.48 0.54 0.64 RG
0.5 w
40 34 m 555 34 l S
BT
/F1 7.2 Tf
0.32 0.38 0.48 rg
40 23 Td
(Motore Z80 / TMS9918A Screen 2 - Documentazione Tecnica di Sviluppo) Tj
508 23 Td
(Pagina ${pNum}) Tj
ET
`;

        const fullStream = headerStream + "\n" + this.currentStream.join("\n") + "\n" + footerStream;
        const streamObj = `<< /Length ${Buffer.byteLength(fullStream, 'latin1')} >>\nstream\n${fullStream}\nendstream`;
        const sIndex = this.addObject(streamObj);
        this.currentPage.streamIndex = sIndex;
    }

    checkSpace(neededHeight) {
        if (this.cursorY - neededHeight < this.margin + 26) {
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
        this.checkSpace(46);
        this.drawRect(40, this.cursorY - 21, 515, 23, [0.06, 0.13, 0.26], null);
        this.drawRect(40, this.cursorY - 23, 515, 2.2, [0.08, 0.58, 0.86], null);
        this.drawText(text, 50, this.cursorY - 14, '/F2', 10, [1, 1, 1]);
        this.cursorY -= 32;
    }

    addHeading2(text) {
        this.checkSpace(30);
        this.drawRect(40, this.cursorY - 14, 515, 17, [0.92, 0.95, 0.98], [0.78, 0.84, 0.92], 0.8);
        this.drawRect(40, this.cursorY - 14, 3.8, 17, [0.08, 0.48, 0.80], null);
        this.drawText(text, 50, this.cursorY - 10.5, '/F2', 8.5, [0.07, 0.16, 0.34]);
        this.cursorY -= 21;
    }

    addHeading3(text) {
        this.checkSpace(20);
        this.drawText(text, 40, this.cursorY, '/F2', 8.2, [0.12, 0.25, 0.50]);
        this.cursorY -= 12;
    }

    addParagraph(text, fontSize = 8.0, color = [0.14, 0.14, 0.17], indent = 0) {
        const maxWidth = 515 - indent;
        const words = text.split(' ');
        let currentLine = '';
        const lineHeight = fontSize * 1.30;

        for (const word of words) {
            const testLine = currentLine ? currentLine + ' ' + word : word;
            const approxWidth = testLine.length * (fontSize * 0.502);
            if (approxWidth > maxWidth && currentLine !== '') {
                this.checkSpace(lineHeight);
                this.drawText(currentLine, 40 + indent, this.cursorY, '/F1', fontSize, color);
                this.cursorY -= lineHeight;
                currentLine = word;
            } else {
                currentLine = testLine;
            }
        }
        if (currentLine) {
            this.checkSpace(lineHeight);
            this.drawText(currentLine, 40 + indent, this.cursorY, '/F1', fontSize, color);
            this.cursorY -= lineHeight + 2.2;
        }
    }

    addBullet(text, level = 0) {
        const indent = 12 + level * 12;
        this.checkSpace(11);
        const bulletChar = level === 0 ? ">" : "-";
        this.drawText(bulletChar, 40 + indent - 8, this.cursorY, '/F2', 7.5, [0.08, 0.48, 0.78]);
        this.addParagraph(text, 7.6, [0.18, 0.18, 0.22], indent);
    }

    addCallout(title, text, type = 'info') {
        let boxColor = [0.93, 0.96, 1.0];
        let borderColor = [0.18, 0.48, 0.78];
        let titleColor = [0.08, 0.28, 0.58];
        if (type === 'warn') {
            boxColor = [1.0, 0.96, 0.91];
            borderColor = [0.88, 0.48, 0.1];
            titleColor = [0.62, 0.28, 0.0];
        } else if (type === 'tip') {
            boxColor = [0.92, 0.98, 0.93];
            borderColor = [0.18, 0.65, 0.28];
            titleColor = [0.08, 0.42, 0.18];
        }

        const approxLines = Math.ceil(text.length / 98) + 1;
        const h = approxLines * 9.8 + 17;
        this.checkSpace(h + 6);

        this.drawRect(40, this.cursorY - h, 515, h, boxColor, borderColor, 0.8);
        this.drawRect(40, this.cursorY - h, 3.8, h, borderColor, null);
        this.drawText(title, 49, this.cursorY - 10.5, '/F2', 7.8, titleColor);

        const oldY = this.cursorY;
        this.cursorY -= 19;
        this.addParagraph(text, 7.3, [0.16, 0.16, 0.20], 9);
        this.cursorY = oldY - h - 4.5;
    }

    addCodeBlock(lines) {
        const lineHeight = 8.8;
        const blockHeight = lines.length * lineHeight + 8;
        this.checkSpace(blockHeight + 6);

        this.drawRect(40, this.cursorY - blockHeight, 515, blockHeight, [0.10, 0.12, 0.16], [0.22, 0.26, 0.33], 0.8);
        let curY = this.cursorY - 7.5;
        for (const line of lines) {
            let textColor = [0.84, 0.89, 0.94];
            const trimmed = line.trim();
            if (trimmed.startsWith(';') || trimmed.startsWith('//')) {
                textColor = [0.44, 0.66, 0.50]; // Verde commenti
            } else if (trimmed.includes('DEFB') || trimmed.includes('DEFW') || trimmed.includes('DEFM') || trimmed.includes('EQU')) {
                textColor = [0.96, 0.80, 0.38]; // Ocra direttive
            } else if (trimmed.startsWith('call') || trimmed.startsWith('ld') || trimmed.startsWith('cp') || trimmed.startsWith('jr') || trimmed.startsWith('jp') || trimmed.startsWith('ret') || trimmed.startsWith('out')) {
                textColor = [0.55, 0.80, 0.98]; // Azzurro istruzioni
            }
            this.drawText(line, 48, curY, '/F3', 6.6, textColor);
            curY -= lineHeight;
        }
        this.cursorY -= blockHeight + 4.5;
    }

    addTable(headers, rows, colWidths) {
        const rowHeight = 12.2;
        const tableHeight = (rows.length + 1) * rowHeight;
        this.checkSpace(tableHeight + 7);

        // Header riga
        this.drawRect(40, this.cursorY - rowHeight, 515, rowHeight, [0.12, 0.20, 0.36], null);

        let curX = 40;
        for (let i = 0; i < headers.length; i++) {
            this.drawText(headers[i], curX + 4, this.cursorY - 9.0, '/F2', 6.9, [1, 1, 1]);
            curX += colWidths[i];
        }
        this.cursorY -= rowHeight;

        // Righe dati
        for (let r = 0; r < rows.length; r++) {
            const rowBg = r % 2 === 0 ? [0.97, 0.98, 0.99] : [0.90, 0.93, 0.96];
            this.drawRect(40, this.cursorY - rowHeight, 515, rowHeight, rowBg, [0.78, 0.82, 0.88], 0.5);

            curX = 40;
            for (let c = 0; c < rows[r].length; c++) {
                const cellText = String(rows[r][c]);
                const font = c === 0 ? '/F2' : '/F1';
                this.drawText(cellText, curX + 4, this.cursorY - 9.0, font, 6.7, [0.14, 0.14, 0.18]);
                curX += colWidths[c];
            }
            this.cursorY -= rowHeight;
        }
        this.cursorY -= 4.5;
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

// =========================================================================
// INIZIALIZZAZIONE DOCUMENTO
// =========================================================================
const doc = new PDFBuilder();

// =========================================================================
// PAGINA 1: FRONTESPIZIO & ARCHITETTURA DELLA MAPPA E DELLO SCHERMO MSX
// =========================================================================
doc.addPage();

// Hero Header Banner
doc.drawRect(40, 696, 515, 104, [0.06, 0.13, 0.26], [0.08, 0.58, 0.86], 1.8);
doc.drawRect(40, 696, 515, 4.5, [0.08, 0.65, 0.92], null);
doc.drawText("MANIC MINER MSX - ARCHITETTURA TECNICA", 58, 772, '/F2', 17, [1, 1, 1]);
doc.drawText("Guida Dettagliata alla Creazione della Mappa, Matrice Layout e Associazione Tile", 58, 751, '/F2', 10.5, [0.2, 0.82, 1.0]);
doc.drawText("Struttura Dati a 1024 Byte, Decodifica Attributi, Rendering TMS9918A e Gestione VRAM Screen 2", 58, 733, '/F1', 7.8, [0.85, 0.90, 0.96]);
doc.drawText("Piattaforma target: MSX1 (Z80 @ 3.58 MHz, VDP TMS9918A / V9938, MegaROM ASCII-16)", 58, 717, '/F1', 7.2, [0.65, 0.78, 0.92]);

doc.cursorY = 682;

doc.addTitle("1. Architettura Globale della Mappa di Gioco su MSX");
doc.addParagraph("Nel porting MSX di Manic Miner, la mappa di gioco rappresenta lo spazio bidimensionale in cui si muovono il protagonista Miner Willy, i guardiani nemici e gli elementi interattivi. Il mondo e' composto da 20 Caverne storiche, ciascuna memorizzata in una struttura dati rigidamente immutabile e deterministica di esattamente 1024 byte (1 KB). Le caverne risiedono nei banchi MegaROM ASCII-16 (Bank 1: caverne 00..15, Bank 2: caverne 16..19) e vengono mappate nello spazio indirizzi dello Z80 a $8000..$BFFF.");

doc.addHeading2("1.1 Partizionamento dello Schermo MSX TMS9918A (SCREEN 2)");
doc.addParagraph("Il chip video TMS9918A opera in SCREEN 2 (Graphic Mode 2) con una risoluzione complessiva di 256x192 pixel, organizzata in una griglia di 32 colonne orizzontali per 24 righe verticali di blocchi (caratteri) da 8x8 pixel, per un totale di 768 celle a schermo. Lo schermo e' funzionalmente diviso in due macro-aree distinte:");

const screenHeaders = ["Regione Video", "Coordinate Griglia", "Risoluzione Pixel", "Contenuto e Ruolo Funzionale nel Motore"];
const screenWidths = [95, 95, 85, 240];
const screenRows = [
    ["Area Gioco (Mappa)", "Righe 0..15, Col 0..31", "256 x 128 pixel", "La Caverna attiva (512 celle 8x8). Qui avvengono tutte le collisioni, salti, nemici, nastri e oggetti."],
    ["HUD - Nome Stanza", "Riga 16, Col 0..31", "256 x 8 pixel", "Visualizzazione del nome della caverna (stringa ASCII a 32 caratteri da OFFSET_ROOM_NAME)."],
    ["HUD - Barra Aria", "Riga 17, Col 0..31", "256 x 8 pixel", "Indicatore dinamico dell'ossigeno residuo (Air Bar), aggiornato a ogni ciclo del timer di gioco."],
    ["HUD - Punteggio/Vite", "Righe 18..23, Col 0..31", "256 x 48 pixel", "Punteggio High Score e Score attuale, icone delle vite di Willy e banner con messaggio scorrevole."]
];
doc.addTable(screenHeaders, screenRows, screenWidths);

doc.addHeading2("1.2 La Struttura Dati di una Caverna a 1024 Byte");
doc.addParagraph("Ogni caverna possiede all'inizio della propria tabella i 512 byte che ne formano il Layout geometrico e a offset 544 le definizioni delle 8 Tile usate per costruirla:");

const structHeaders = ["Offset (Dec)", "Dimensione", "Etichetta Simbolica", "Descrizione Funzionale"];
const structWidths = [65, 55, 135, 260];
const structRows = [
    ["0..511", "512 Byte", "OFFSET_LAYOUT", "Matrice 16x32 delle celle di gioco (contiene byte attributo Spectrum)"],
    ["512..543", "32 Byte", "OFFSET_ROOM_NAME", "Nome della stanza per la riga 16 dell'HUD (testo ASCII 32 byte)"],
    ["544..615", "72 Byte", "OFFSET_TILES", "8 definizioni di tile (9 byte cad.: 1 attr + 8 byte bitmap)"],
    ["616..622", "7 Byte", "OFFSET_POS_WILLY", "Spawn iniziale Willy: coordinata Y*2, frame, direzione, puntatore buffer"],
    ["623..626", "4 Byte", "OFFSET_CONVEYOR_DATA", "Direzione (0=sx, 1=dx), locazione video e lunghezza nastro trasportatore"],
    ["627", "1 Byte", "OFFSET_BORDER_COLOR", "Colore hardware del bordo MSX (registro VDP 7, 0..15)"],
    ["628", "1 Byte", "OFFSET_APEX_PAUSE", "Pausa in frame all'apice del salto verticale (default 3 frame)"],
    ["629..654", "26 Byte", "OFFSET_ITEMS", "Fino a 5 oggetti raccoglibili (5 byte ciascuno + terminatore 255)"],
    ["655..691", "37 Byte", "OFFSET_PORTAL", "Attributo colore, 32 byte bitmap (4 frame animati) e coordinate portale"],
    ["692..699", "8 Byte", "OFFSET_ITEM_GRAPHIC", "Bitmap 8x8 dell'oggetto raccoglibile (chiave) specifico della caverna"],
    ["700..735", "36 Byte", "Air, Clock & Nemici", "Riserva aria, velocita timer, guardiani orizzontali e verticali"],
    ["736..1023", "288 Byte", "Grafiche Extra/Boss", "Bitmap decorativi, elementi extra del boss e sprite guardiani (256B)"]
];
doc.addTable(structHeaders, structRows, structWidths);

doc.addCallout("ALLINEAMENTO RIGOROSO DEI 1024 BYTE",
    "La dimensione di ciascun file di stanza (rooms/*.asm) e' tassativamente fissata a 1024 byte ($0400). Questa geometria fissa consente al motore Z80 di calcolare istantaneamente l'indirizzo di qualsiasi stanza con un semplice shift aritmetico (Room_Address = Base + Room_ID * 1024) e garantisce che gli offset interni rimangano identici per tutte le 20 caverne.",
    "warn"
);

// =========================================================================
// PAGINA 2: COME VIENE CREATO IL LAYOUT (OFFSET 0..511)
// =========================================================================
doc.addPage();

doc.addTitle("2. Creazione e Struttura del Layout (Offset 0..511 - 512 Byte)");
doc.addParagraph("Il Layout e' la matrice bidimensionale che descrive l'intera planimetria della caverna. Occupa i primi 512 byte di ciascun file di stanza e copre esattamente le 16 righe per 32 colonne dell'area giocabile (16 * 32 = 512 blocchi).");

doc.addHeading2("2.1 Coordinate della Griglia e Mappatura Spaziale");
doc.addBullet("Indice Cella nel Buffer (Row-Major): Offset = (Row * 32) + Col, con Row da 0 a 15 e Col da 0 a 31.");
doc.addBullet("Coordinate Pixel nello Schermo: Posizione X = Col * 8 (da 0 a 248), Posizione Y = Row * 8 (da 0 a 120).");
doc.addBullet("Celle Perimetrali: Di norma la Colonna 0 e la Colonna 31 sono interamente composte da blocchi Muro (Tile 3) per creare i confini fisici laterali, mentre la Riga 15 ospita il pavimento inferiore.");

doc.addHeading2("2.2 Il 'Segreto' della Codifica Storica di Matthew Smith");
doc.addParagraph("Nei moderni motori a griglia (tilemap), ogni cella memorizza direttamente l'indice del blocco (ad esempio 0 per sfondo, 1 per pavimento, 3 per muro). In Manic Miner per ZX Spectrum, tuttavia, Matthew Smith adotto' una soluzione geniale dettata dall'architettura video ULA:");
doc.addParagraph("Ciascun byte della matrice di 512 byte NON CONTIENE UN INDICE (0..7), MA IL BYTE DI ATTRIBUTO DI COLORE SPECTRUM DEL TILE CORRISPONDENTE! Sullo Spectrum, la memoria video conteneva una mappa di attributi a 22528 ($5800). Scrivendo direttamente i colori nella matrice di livello, il gioco poteva copiare l'intero blocco di 512 byte direttamente nella memoria colore con una velocissima istruzione LDIR dello Z80!");

doc.addHeading2("2.3 Esempio Reale: Central Cavern Layout");
doc.addParagraph("Osservando le prime righe di CentralCavernLayout in rooms/CentralCavern.asm si notano i seguenti valori numerici:");
doc.addCodeBlock([
    "; Da rooms/CentralCavern.asm - Primi byte di CentralCavernLayout:",
    "CentralCavernLayout:",
    "    DEFB 22, 0, 0, 0, 0, 0, 0, 0    ; Riga 0: Col 0 = Muro (22), Col 1..7 = Sfondo (0)",
    "    DEFB 0,  0, 0, 5, 0, 0, 0, 0    ; Riga 0: Col 11 = Nasty 2 (5)",
    "    ...",
    "    DEFB 22, 66, 66, 66, 66, 66, 2, 2 ; Riga 5: Muro (22), Pavimento solido (66), Crumble (2)",
    "    ...",
    "    DEFB 22, 66, 66, 66, 66, 0, 0, 0",
    "    DEFB 4,  4,  4,  4,  4,  4,  4, 4 ; Riga 9: Nastro trasportatore Conveyor (4)"
]);
doc.addParagraph("Ciascuno di questi numeri (22, 66, 2, 4, 68, 5, 0) corrisponde ESATTAMENTE al primo byte (byte attributo) dichiarato nelle definizioni delle 8 tile all'offset 544 della stanza!");

doc.addHeading2("2.4 La Routine di Decodifica: UnpackRoomLayout");
doc.addParagraph("Poiche' l'MSX non possiede una memoria attributi a byte unico in stile Spectrum ma gestisce SCREEN 2 con pattern e colori separati per scanline, il motore MSX Manic Miner all'ingresso nella caverna decodifica la matrice grezza in un buffer RAM ad accesso rapido chiamato unpacked_layout (512 byte), trasformando ciascun attributo in un indice logico pulito da 0 a 7:");

doc.addCodeBlock([
    "; Da inc/vdp.asm - Decodifica dei 512 byte attributo in unpacked_layout (0..7):",
    "UnpackRoomLayout:",
    "    ld   ix, (room_ptr) : ld de, OFFSET_TILES : add ix, de ; IX = puntatore alle 8 tile",
    "    ld   hl, (room_ptr) : ld de, unpacked_layout : ld bc, 512",
    ".byte_loop:",
    "    ld   a, (hl)               ; Legge il byte attributo dal layout della caverna",
    "    inc  hl",
    "    cp   (ix + 0*9) : jr z, .is_bg        ; Match con Tile 0 (Background)?",
    "    cp   (ix + 3*9) : jr z, .is_wall      ; Match con Tile 3 (Wall)?",
    "    cp   (ix + 1*9) : jr z, .is_floor     ; Match con Tile 1 (Floor)?",
    "    cp   (ix + 2*9) : jr z, .is_crumbling ; Match con Tile 2 (Crumbling Floor)?",
    "    cp   (ix + 4*9) : jr z, .is_conveyor  ; Match con Tile 4 (Conveyor)?",
    "    cp   (ix + 5*9) : jr z, .is_nasty1    ; Match con Tile 5 (Nasty 1)?",
    "    cp   (ix + 6*9) : jr z, .is_nasty2    ; Match con Tile 6 (Nasty 2)?",
    "    cp   (ix + 7*9) : jr z, .is_extra     ; Match con Tile 7 (Extra)?",
    ".is_bg:        xor a : jr .store_cell     ; A = 0 (Background)",
    ".is_floor:     ld a, 1 : jr .store_cell   ; A = 1 (Floor)",
    ".is_crumbling: ld a, 2 : jr .store_cell   ; A = 2 (Crumbling)",
    ".is_wall:      ld a, 3 : jr .store_cell   ; A = 3 (Wall)",
    ".is_conveyor:  ld a, 4 : jr .store_cell   ; A = 4 (Conveyor)",
    ".is_nasty1:    ld a, 5 : jr .store_cell   ; A = 5 (Nasty 1)",
    ".is_nasty2:    ld a, 6 : jr .store_cell   ; A = 6 (Nasty 2)",
    ".is_extra:     ld a, 7                   ; A = 7 (Extra)",
    ".store_cell:   ld (de), a : inc de : dec bc : ld a, b : or c : jr nz, .byte_loop : ret"
]);

doc.addCallout("IL BUFFER UNPACKED_LAYOUT: IL CUORE DELLA FISICA",
    "Il buffer RAM unpacked_layout (512 byte) generato da UnpackRoomLayout e' la matrice interrogata costantemente dal motore fisico: GetCellFromUnpacked legge istantaneamente la tipologia della cella sotto i piedi o ai lati di Willy per verificare salti, cadute, collisioni contro muri, trascinamento su nastri o morte istantanea contro i pericoli.",
    "tip"
);

// =========================================================================
// PAGINA 3: COME LE TILES VENGONO ASSOCIATE (OFFSET 544..615)
// =========================================================================
doc.addPage();

doc.addTitle("3. Definizione e Associazione delle Tile (Offset 544..615 - 72 Byte)");
doc.addParagraph("Ciascuna caverna possiede all'offset 544 una tabella compatta di esattamente 72 byte composta da 8 definizioni di tile. Ogni singola tile occupa esattamente 9 byte consecutivi ed e' strutturata in due parti indivisibili:");
doc.addBullet("Byte 0: Byte di Attributo Colore (formato ZX Spectrum: Flash, Bright, Paper 0..7, Ink 0..7).");
doc.addBullet("Byte 1..8: Bitmap Monocromatico 8x8 (8 byte, 1 byte per riga di scansione: 1 = Ink, 0 = Paper).");

doc.addHeading2("3.1 Le 8 Categorie Standard di Tile (ID 0..7)");
doc.addParagraph("Il motore Manic Miner associa univocamente ciascuno degli 8 slot a un comportamento comportamentale fisso:");

const tileTypeHeaders = ["ID", "Nome Tile", "Offset", "Comportamento Fisico, Collisioni e Interazione"];
const tileTypeWidths = [24, 88, 58, 345];
const tileTypeRows = [
    ["0", "Background", "+0 (544)", "Spazio vuoto/Aria: completamente privo di solidita'. Willy e nemici lo attraversano liberamente."],
    ["1", "Floor", "+9 (553)", "Pavimento solido calpestabile: arresta la caduta di Willy; consente la camminata e la rincorsa per i salti."],
    ["2", "Crumbling Floor", "+18 (562)", "Pavimento sgretolabile: solido finche' calpestato; si erode riga per riga (8 stadi) fino a scomparire."],
    ["3", "Wall", "+27 (571)", "Muro solido perimetrale o interno: blocca la camminata orizzontale e respinge Willy nei salti verso l'alto."],
    ["4", "Conveyor", "+36 (580)", "Nastro trasportatore: piattaforma solida che spinge attivamente Willy a sinistra o a destra ed e' animata."],
    ["5", "Nasty 1", "+45 (589)", "Pericolo statico letale di tipo 1 (es. spine, fuoco, stalagmiti): contatto letale immediato per Willy."],
    ["6", "Nasty 2", "+54 (598)", "Pericolo statico letale di tipo 2 (es. gocce acide, stalattiti a soffitto, punte capovolte): letale al contatto."],
    ["7", "Extra / Special", "+63 (607)", "Tile speciale polimorfo: funge da interruttore/leva (Kong Beast), o da pavimento solido aggiuntivo."]
];
doc.addTable(tileTypeHeaders, tileTypeRows, tileTypeWidths);

doc.addHeading2("3.2 Esempi Comparativi di Definizione Tile in Assembly Z80");
doc.addParagraph("Confrontiamo le definizioni dei blocchi in due caverne dalle caratteristiche cromatiche e ambientali opposte:");

doc.addCodeBlock([
    "; --- Caverna 00: Central Cavern (Sfondo Nero, Pavimenti Gialli, Pareti Rosse) ---",
    "CentralCavernBackground:     DEFB 0,  0,0,0,0,0,0,0,0                     ; Attr 0 (Nero)",
    "CentralCavernFloor:          DEFB 66, 255,255,219,110,197,64,0,0         ; Attr 66 (Bright 1, Ink 2)",
    "CentralCavernCrumblingFloor: DEFB 2,  255,219,165,36,82,32,8,0            ; Attr 2 (Ink 2 Rosso)",
    "CentralCavernWall:           DEFB 22, 34,255,136,255,34,255,136,255      ; Attr 22 (Paper 2, Ink 6)",
    "CentralCavernConveyor:       DEFB 4,  240,102,240,102,0,153,255,0         ; Attr 4 (Ink 4 Verde)",
    "CentralCavernNasty1:         DEFB 68, 68,40,148,81,53,214,88,16          ; Attr 68 (Bright 1, Ink 4)",
    "CentralCavernNasty2:         DEFB 5,  255,254,126,124,76,76,8,8           ; Attr 5 (Ink 5 Ciano)",
    "CentralCavernExtra:          DEFB 0,  0,0,0,0,0,0,0,0                     ; Non utilizzato (Attr 0)",
    "",
    "; --- Caverna 04: Eugene's Lair (Sfondo Rosso Paper 2, Pavimenti Ciano, Pareti Gialle) ---",
    "EugeneLairBackground:        DEFB 16, 0,0,0,0,0,0,0,0                     ; Attr 16 (Paper 2 Rosso, Ink 0)",
    "EugeneLairFloor:             DEFB 21, 255,255,219,110,197,64,0,0         ; Attr 21 (Paper 2, Ink 5 Ciano)",
    "EugeneLairCrumblingFloor:    DEFB 20, 255,219,165,36,82,32,8,0            ; Attr 20 (Paper 2, Ink 4 Verde)",
    "EugeneLairWall:              DEFB 46, 34,255,136,255,34,255,136,255      ; Attr 46 (Paper 5, Ink 6 Giallo)",
    "EugeneLairConveyor:          DEFB 86, 252,102,252,102,0,0,0,0            ; Attr 86 (Bright 1, Paper 2, Ink 6)",
    "EugeneLairNasty1:            DEFB 22, 68,40,148,81,53,214,88,16          ; Attr 22 (Paper 2, Ink 6)",
    "EugeneLairNasty2:            DEFB 19, 126,60,28,24,24,8,8,8               ; Attr 19 (Stalattite letale)",
    "EugeneLairExtra:             DEFB 0,  0,0,0,0,0,0,0,0                     ; Non utilizzato"
]);

doc.addHeading2("3.3 Il Principio di Associazione Biunivoca Layout <-> Tile");
doc.addParagraph("L'associazione tra la cella del layout e la sua rappresentazione a video e' RIGIDAMENTE BIUNIVOCA ed e' legata dal byte di attributo. Se un designer desidera inserire un muro a coordinate (Row 10, Col 15), deve scrivere nella corrispondente posizione del layout il valore dell'attributo dichiarato nel Wall di quella caverna (es. 22 per Central Cavern o 46 per Eugene's Lair).");

doc.addCallout("REGOLA CRITICA DI COERENZA DEI COLORI",
    "Se si cambia il colore di una tile modificandone il byte 0 a OFFSET_TILES senza aggiornare TUTTE le occorrenze di quel valore nella matrice di layout a 512 byte, UnpackRoomLayout non trovera' alcuna corrispondenza, interpretando le celle orfane come Tile 0 (Sfondo vuoto). Di conseguenza, muri e pavimenti risulteranno invisibili e non solidi, facendo precipitare Willy nel vuoto!",
    "warn"
);

// =========================================================================
// PAGINA 4: RENDERING SU MSX SCREEN 2 E VRAM MAPPING
// =========================================================================
doc.addPage();

doc.addTitle("4. Rendering su MSX SCREEN 2 e Gestione VRAM (TMS9918A)");
doc.addParagraph("Il chip video TMS9918A presenta differenze architetturali profonde rispetto allo Spectrum ULA. Comprendere come il motore converte l'attributo unico in memoria video MSX e' indispensabile per padroneggiare la creazione della mappa.");

doc.addHeading2("4.1 Confronto Architetturale: ZX Spectrum ULA vs MSX TMS9918A");
doc.addBullet("ZX Spectrum: La memoria colore e' una griglia di attributi 32x24 a 1 byte per cella. Tutti gli 8 pixel orizzontali e verticali della cella condividono lo stesso Ink e Paper.");
doc.addBullet("MSX TMS9918A (SCREEN 2): La VRAM e' divisa in tre banchi di 8 righe (0..7, 8..15, 16..23). In SCREEN 2, OGNI SINGOLA SCANLINE ORIZZONTALE possiede il proprio byte di colore (Ink alto nibble, Paper basso nibble). Ogni blocco 8x8 richiede quindi 8 byte di dati bitmap nella PGT e 8 byte di attributi colore nella PCT!");

doc.addHeading2("4.2 Mappa di Allocazione VRAM in SCREEN 2");
const vramHeaders = ["Tabella VRAM", "Indirizzo Inizio", "Dimensione", "Funzione nel Rendering della Mappa"];
const vramWidths = [125, 80, 65, 245];
const vramRows = [
    ["PGT (Pattern Generator)", "$0000..$17FF", "6144 Byte", "Memorizza i bitmap monocromatici 8x8 di ciascuna cella (1 bit per pixel)."],
    ["PNT (Pattern Name Table)", "$1800..$1AFF", "768 Byte", "Puntatori ai pattern. Pre-inizializzata a 0..255 ciclico per ciascuno dei 3 terzi."],
    ["PCT (Pattern Color Table)", "$2000..$37FF", "6144 Byte", "Memorizza 8 byte di colore (Ink/Paper per ciascuna scanline) per ogni cella."],
    ["SAT (Sprite Attribute)", "$1B00..$1B7F", "128 Byte", "Coordinate Y, X, pattern e colore dei 32 sprite hardware (Willy e nemici)."],
    ["SPT (Sprite Pattern)", "$3800..$3FFF", "2048 Byte", "Generatori dei pattern 16x16 per gli sprite di Miner Willy e dei guardiani."]
];
doc.addTable(vramHeaders, vramRows, vramWidths);

doc.addHeading2("4.3 Algoritmo di Rendering Completo: VDP_DrawRoom e VDP_DrawTile");
doc.addParagraph("All'apertura della caverna, VDP_DrawRoom scansiona l'intera matrice e disegna blocco per blocco l'area di gioco:");

doc.addCodeBlock([
    "; Da inc/vdp.asm - Loop di rendering delle 16 righe x 32 colonne:",
    "VDP_DrawRoom:",
    "    call UnpackRoomLayout              ; 1. Genera unpacked_layout (valori 0..7)",
    "    ld   hl, unpacked_layout",
    "    ld   b, 0                          ; B = Row (0..15)",
    ".row_loop:",
    "    ld   c, 0                          ; C = Col (0..31)",
    ".col_loop:",
    "    ld   a, (hl)                       ; Legge indice tile (0..7)",
    "    inc  hl",
    "    push hl",
    "    ; Calcola IX = room_ptr + OFFSET_TILES + (tile_index * 9):",
    "    ld   l, a : ld h, 0 : ld e, a : ld d, 0",
    "    add  hl, hl : add hl, hl : add hl, hl : add hl, de ; HL = tile_index * 9",
    "    ld   de, OFFSET_TILES : add hl, de",
    "    ld   de, (room_ptr)   : add hl, de : push hl : pop ix",
    "    call VDP_DrawTile                  ; 2. Disegna la tile nella cella (Row B, Col C)",
    "    pop  hl",
    "    inc  c : ld a, c : cp 32 : jr c, .col_loop",
    "    inc  b : ld a, b : cp 16 : jr c, .row_loop",
    "    call VDP_DrawPortal                ; 3. Disegna il portale della caverna",
    "    ret"
]);

doc.addHeading2("4.4 Come VDP_DrawTile Invia i Dati alla VRAM");
doc.addParagraph("La routine VDP_DrawTile (in inc/vdp.asm) esegue i seguenti passi deterministici per ciascun blocco:");
doc.addBullet("1. Calcolo Indirizzo PGT: Imposta l'indirizzo VRAM PGT come H = Row (0..15) e L = Col * 8. Invia il comando al VDP Registro Indirizzi (Porta $99).");
doc.addBullet("2. Conversione Colore Spectrum -> MSX: Chiama VDP_SpectrumAttrToMSXColor che consulta la tabella SpectrumToMSXColorTable (gestendo anche il bit Bright) e genera un byte MSX con Ink nel nibble alto e Paper nel nibble basso.");
doc.addBullet("3. Scrittura Bitmap in PGT: Invia sequenzialmente gli 8 byte di bitmap monocromatico alla porta dati VDP ($98).");
doc.addBullet("4. Calcolo Indirizzo PCT: Applica l'istruzione 'set 5, h' aggiungendo istantaneamente $2000 all'indirizzo video, commutando sulla Pattern Color Table.");
doc.addBullet("5. Scrittura Colore in PCT: Invia 8 copie identiche del byte colore MSX alla porta $98, colorando tutte le 8 linee di scansione del blocco.");
doc.addBullet("6. Cache Colori in RAM: Salva il byte colore nel buffer room_cell_colors (512 byte), fondamentale per ripristinare lo sfondo quando Willy o un oggetto si muovono.");

doc.addCallout("EFFICIENZA DELLA SCRITTURA VRAM",
    "In Screen 2 l'indirizzo PGT per una cella (Row B, Col C) e' (B * 256) + (C * 8). Settando il bit 5 del byte alto (H), l'indirizzo diventa esattamente (B * 256) + (C * 8) + $2000, che corrisponde all'identica cella nella tabella dei colori PCT. Questa perfetta corrispondenza a 8 KB di offset consente un calcolo a costo zero per lo Z80!",
    "tip"
);

// =========================================================================
// PAGINA 5: COMPORTAMENTI DINAMICI, CASI SPECIALI E SINTESI
// =========================================================================
doc.addPage();

doc.addTitle("5. Comportamenti Dinamici, Casi Speciali e Sintesi");
doc.addParagraph("La mappa di gioco di Manic Miner non e' una semplice schermata statica: diverse categorie di tile reagiscono attivamente durante la partita, alterando il layout in RAM e la memoria video in tempo reale.");

doc.addHeading2("5.1 Tile 0 (Sfondo) e Colore Dinamico della Stanza");
doc.addParagraph("Il colore di sfondo della stanza viene determinato estraendo l'attributo di Tile 0 (OFFSET_BG) e memorizzato nella variabile di sistema room_bg_color. Durante il rendering, l'Ink di Tile 0 viene forzato a MSX_WHITE (Bianco Brillante) preservando Paper e Bright, assicurando che lo spazio vuoto mantenga contrasto perfetto e funga da maschera corretta.");

doc.addHeading2("5.2 Tile 2: I Pavimenti Sgretolabili (Crumbling Floor)");
doc.addParagraph("Quando Miner Willy cammina sopra una cella Crumbling Floor (Tile 2), la routine Phys_CheckCrumblingTrigger in inc/physics.asm rileva l'appoggio e fa avanzare lo stadio di sgretolamento memorizzato nel buffer RAM crumbling_grid (512 byte):");
doc.addBullet("Avanzamento a 8 Stadi: A ogni frame di contatto, lo stadio della cella (0..8) viene incrementato. La routine Gfx_DrawCrumblingTile fa scivolare il bitmap verso il basso di 1 scanline, riempiendo la sommita' con pixel vuoti.");
doc.addBullet("Rimozione Fisica Finale: Al raggiungimento dello stadio 8, la cella viene definitivamente cancellata sia da unpacked_layout (impostata a 0 = Background) sia da VRAM tramite RestoreBackgroundCell. Da quel momento la piattaforma cessa di essere solida e Willy vi precipita attraverso!");
doc.addBullet("Correzione Cromatica Paper: Nelle caverne con sfondo colorato (non nero), il motore MSX sostituisce automaticamente il colore Paper del crumble tile con quello di room_bg_color, evitando la comparsa di fastidiosi riquadri neri durante la dissolvenza.");

doc.addHeading2("5.3 Tile 4: Nastri Trasportatori Mobili (Conveyor)");
doc.addParagraph("Il nastro trasportatore presenta un'animazione grafica ciclica continua gestita da Gfx_AnimateConveyor (in inc/vdp.asm):");
doc.addBullet("Rotazione dei Bit: In base a conveyor_dir (0=Sinistra, 1=Destra), la scanline 0 del bitmap ruota di 2 bit in una direzione, mentre la scanline 2 ruota di 2 bit nella direzione opposta.");
doc.addBullet("Aggiornamento VRAM in Tempo Reale: I nuovi byte vengono riscritti istantaneamente nella memoria PGT per tutte le celle del nastro (da conveyor_col a conveyor_col + conveyor_len - 1), creando l'illusione fluida dei rulli in movimento.");

doc.addHeading2("5.4 Il Caso Speciale di Stanza 19: The Final Barrier");
doc.addParagraph("L'ultima caverna, The Final Barrier (Stanza 19), possiede una struttura unica al mondo:");
doc.addBullet("Paesaggio Montano Superiore: Le prime 8 righe (0..7) contengono una gigantesca grafica precalcolata di 2048 byte (LandscapeGraphicData) caricata direttamente in VRAM PGT ($0000..$07FF) e colorata tramite TheFinalBarrierLayout (256 byte attributi individuali).");
doc.addBullet("Salto di Tile 0: Nel loop di rendering di Stanza 19, VDP_DrawRoom salta esplicitamente il disegno di Tile 0 nelle prime 8 righe, consentendo alle montagne, alle stelle e alla luna di rimanere visibili come sfondo naturale della caverna!");

doc.addHeading2("5.5 Diagramma di Flusso: Ciclo di Vita della Mappa");
const flowHeaders = ["Fase del Motore", "Routines Z80 Coinvolte", "Strutture Dati e Registri", "Risultato a Video / Effetto Fisico"];
const flowWidths = [95, 115, 135, 170];
const flowRows = [
    ["1. Selezione Stanza", "LoadRoomAndRestart, Mapper", "current_room, room_ptr, Bank 1/2", "Attivazione del banco MegaROM e sincronizzazione puntatore stanza a 1024B."],
    ["2. Unpack Layout", "UnpackRoomLayout", "Layout (512B) -> unpacked_layout", "Conversione attributi colore Spectrum in ID logici standardizzati (0..7)."],
    ["3. Disegno Mappa", "VDP_DrawRoom, VDP_DrawTile", "unpacked_layout -> VRAM (PGT, PCT)", "Generazione grafica completa a schermo in SCREEN 2 e popolamento cache."],
    ["4. Elementi Dinamici", "Gfx_DrawConveyors, Items, Enemy", "conveyor_tile_ram, items_grid", "Inizializzazione nastro, posizionamento chiavi collezionabili e guardiani."],
    ["5. Ciclo di Gioco", "Phys_CheckCollision, AnimateConv", "unpacked_layout, crumbling_grid", "Interrogazione fisica collisioni, sgretolamento dinamico e rotazione rulli."]
];
doc.addTable(flowHeaders, flowRows, flowWidths);

doc.addCallout("CONCLUSIONI PER LO SVILUPPATORE",
    "La combinazione tra la matrice di layout a 512 byte (ispirata allo ZX Spectrum) e il motore di rasterizzazione avanzato per TMS9918A rende Manic Miner MSX un capolavoro di ingegneria retrocomputing: offre massima fedelta' all'originale di Matthew Smith sfruttando al contempo la superiore ricchezza cromatica per scanline dello standard MSX1.",
    "info"
);

// =========================================================================
// SALVATAGGIO PDF SUL DISCO
// =========================================================================
const outputPath = path.join(__dirname, 'Guida_Creazione_Mappa_Layout_e_Tile_Manic_Miner.pdf');
doc.buildPDF(outputPath);
