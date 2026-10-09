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
        this.margin = 45;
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
        this.cursorY = this.pageHeight - this.margin - 30; // Spazio per header
        this.currentPage = {
            streamIndex: 0,
            pageIndex: this.pages.length + 1
        };
        this.pages.push(this.currentPage);
    }

    endPage() {
        const pNum = this.currentPage.pageIndex;
        
        // Header
        let headerStream = "";
        if (pNum > 1) {
            headerStream += `
0.5 0.5 0.55 RG
0.5 w
45 805 m 550 805 l S
BT
/F1 8 Tf
0.4 0.4 0.45 rg
45 810 Td
(MANIC MINER MSX - GUIDA ALLA MODIFICA DEI COLORI DI SFONDO) Tj
ET
`;
        }

        // Footer
        const footerStream = `
0.5 0.5 0.55 RG
0.5 w
45 40 m 550 40 l S
BT
/F1 8 Tf
0.4 0.4 0.45 rg
45 28 Td
(Guida Tecnica di Sviluppo - Items, Nastri e Nasty - MSX / Z80) Tj
505 28 Td
(Pagina ${pNum}) Tj
ET
`;

        const fullStream = headerStream + "\n" + this.currentStream.join("\n") + "\n" + footerStream;
        const streamObj = `<< /Length ${Buffer.byteLength(fullStream, 'latin1')} >>\nstream\n${fullStream}\nendstream`;
        const sIndex = this.addObject(streamObj);
        this.currentPage.streamIndex = sIndex;
    }

    checkSpace(neededHeight) {
        if (this.cursorY - neededHeight < this.margin + 35) {
            this.addPage();
        }
    }

    escapeText(str) {
        return str.replace(/\\/g, '\\\\').replace(/\(/g, '\\(').replace(/\)/g, '\\)');
    }

    drawText(text, x, y, font = '/F1', size = 10, color = [0, 0, 0]) {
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
        this.checkSpace(70);
        this.drawRect(45, this.cursorY - 25, 505, 30, [0.08, 0.18, 0.36], null);
        this.drawRect(45, this.cursorY - 27, 505, 2, [0.1, 0.6, 0.8], null);
        this.drawText(text, 55, this.cursorY - 17, '/F2', 12, [1, 1, 1]);
        this.cursorY -= 45;
    }

    addHeading2(text) {
        this.checkSpace(40);
        this.drawRect(45, this.cursorY - 16, 505, 20, [0.93, 0.95, 0.98], [0.8, 0.85, 0.92], 1);
        this.drawRect(45, this.cursorY - 16, 4, 20, [0.1, 0.5, 0.8], null);
        this.drawText(text, 56, this.cursorY - 12, '/F2', 10, [0.08, 0.18, 0.36]);
        this.cursorY -= 28;
    }

    addHeading3(text) {
        this.checkSpace(25);
        this.drawText(text, 45, this.cursorY, '/F2', 9.5, [0.15, 0.3, 0.55]);
        this.cursorY -= 15;
    }

    addParagraph(text, fontSize = 9, color = [0.15, 0.15, 0.18], indent = 0) {
        const maxWidth = 505 - indent;
        const words = text.split(' ');
        let currentLine = '';
        const lineHeight = fontSize * 1.35;

        for (const word of words) {
            const testLine = currentLine ? currentLine + ' ' + word : word;
            const approxWidth = testLine.length * (fontSize * 0.51);
            if (approxWidth > maxWidth && currentLine !== '') {
                this.checkSpace(lineHeight);
                this.drawText(currentLine, 45 + indent, this.cursorY, '/F1', fontSize, color);
                this.cursorY -= lineHeight;
                currentLine = word;
            } else {
                currentLine = testLine;
            }
        }
        if (currentLine) {
            this.checkSpace(lineHeight);
            this.drawText(currentLine, 45 + indent, this.cursorY, '/F1', fontSize, color);
            this.cursorY -= lineHeight + 4;
        }
    }

    addBullet(text, level = 0) {
        const indent = 15 + level * 15;
        this.checkSpace(14);
        const bulletChar = level === 0 ? ">" : "-";
        this.drawText(bulletChar, 45 + indent - 10, this.cursorY, '/F2', 8.5, [0.1, 0.5, 0.8]);
        this.addParagraph(text, 8.5, [0.2, 0.2, 0.22], indent);
    }

    addCallout(title, text, type = 'info') {
        let boxColor = [0.93, 0.96, 1.0];
        let borderColor = [0.2, 0.5, 0.8];
        let titleColor = [0.1, 0.3, 0.6];
        if (type === 'warn') {
            boxColor = [1.0, 0.96, 0.9];
            borderColor = [0.9, 0.5, 0.1];
            titleColor = [0.6, 0.3, 0.0];
        } else if (type === 'tip') {
            boxColor = [0.92, 0.98, 0.93];
            borderColor = [0.2, 0.7, 0.3];
            titleColor = [0.1, 0.45, 0.2];
        }

        const approxLines = Math.ceil(text.length / 90) + 1;
        const h = approxLines * 11 + 22;
        this.checkSpace(h + 10);

        this.drawRect(45, this.cursorY - h, 505, h, boxColor, borderColor, 1);
        this.drawRect(45, this.cursorY - h, 4, h, borderColor, null);
        this.drawText(title, 55, this.cursorY - 13, '/F2', 9, titleColor);

        const oldY = this.cursorY;
        this.cursorY -= 24;
        this.addParagraph(text, 8, [0.2, 0.2, 0.25], 12);
        this.cursorY = oldY - h - 8;
    }

    addCodeBlock(lines) {
        const lineHeight = 10.5;
        const blockHeight = lines.length * lineHeight + 12;
        this.checkSpace(blockHeight + 10);

        this.drawRect(45, this.cursorY - blockHeight, 505, blockHeight, [0.12, 0.14, 0.18], [0.25, 0.28, 0.35], 1);
        let curY = this.cursorY - 11;
        for (const line of lines) {
            this.drawText(line, 55, curY, '/F3', 7.5, [0.85, 0.9, 0.95]);
            curY -= lineHeight;
        }
        this.cursorY -= blockHeight + 8;
    }

    addTable(headers, rows, colWidths) {
        const rowHeight = 15;
        const tableHeight = (rows.length + 1) * rowHeight;
        this.checkSpace(tableHeight + 12);

        this.drawRect(45, this.cursorY - rowHeight, 505, rowHeight, [0.15, 0.25, 0.42], null);

        let curX = 45;
        for (let i = 0; i < headers.length; i++) {
            this.drawText(headers[i], curX + 5, this.cursorY - 11, '/F2', 8, [1, 1, 1]);
            curX += colWidths[i];
        }
        this.cursorY -= rowHeight;

        for (let r = 0; r < rows.length; r++) {
            const rowBg = r % 2 === 0 ? [0.97, 0.98, 0.99] : [0.91, 0.93, 0.96];
            this.drawRect(45, this.cursorY - rowHeight, 505, rowHeight, rowBg, [0.8, 0.83, 0.88], 0.5);

            curX = 45;
            for (let c = 0; c < rows[r].length; c++) {
                const cellText = String(rows[r][c]);
                const font = c === 0 ? '/F2' : '/F1';
                this.drawText(cellText, curX + 5, this.cursorY - 11, font, 7.5, [0.15, 0.15, 0.2]);
                curX += colWidths[c];
            }
            this.cursorY -= rowHeight;
        }
        this.cursorY -= 8;
    }

    buildPDF(outputPath) {
        if (this.currentPage) {
            this.endPage();
        }

        const font1 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>`);
        const font2 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>`);
        const font3 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Courier >>`);
        const font4 = this.addObject(`<< /Type /Font /Subtype /Type1 /BaseFont /Courier-Bold >>`);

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

        let pdf = `%PDF-1.4\n%âãÏÓ\n`;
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

// Inizializza Documento
const doc = new PDFBuilder();

// ================= PAGINA 1: INTRODUZIONE & ARCHITETTURA COLORI =================
doc.addPage();

// Hero Header Banner
doc.drawRect(45, 680, 505, 120, [0.08, 0.15, 0.32], [0.1, 0.6, 0.8], 2);
doc.drawRect(45, 680, 505, 6, [0.1, 0.65, 0.85], null);
doc.drawText("MANIC MINER MSX - GUIDA TECNICA", 65, 760, '/F2', 20, [1, 1, 1]);
doc.drawText("Modifica del Colore di Sfondo: Items, Nastri Trasportatori e Nasty", 65, 735, '/F2', 12, [0.2, 0.8, 1.0]);
doc.drawText("Guida operativa ai file sorgente asm, codifica attributi Spectrum e conversione VDP TMS9918A", 65, 715, '/F1', 9, [0.85, 0.9, 0.95]);
doc.drawText("Documento Tecnico di Riferimento per Modding e Sviluppo Livelli", 65, 695, '/F1', 8, [0.6, 0.75, 0.9]);

doc.cursorY = 660;

doc.addTitle("1. Architettura dei Colori nel Port MSX");
doc.addParagraph("Nel porting MSX di Manic Miner, i dati delle caverne mantengono la struttura binaria originale a 1024 byte dello ZX Spectrum. Ogni colore (sia degli oggetti collezionabili, sia dei tile del pavimento, nastro e ostacoli mortali) e' espresso mediante un byte di attributo standard ZX Spectrum, che il motore converte in tempo reale nella tabella colori del VDP TMS9918A (SCREEN 2).");

doc.addHeading2("Struttura del Byte di Attributo Colore (ZX Spectrum)");
doc.addParagraph("Il byte di attributo a 8 bit e' suddiviso in quattro campi funzionali:");

const attrHeaders = ["Bit", "Campo", "Valore", "Descrizione Funzionale"];
const attrWidths = [50, 75, 70, 310];
const attrRows = [
    ["0..2", "INK", "0..7", "Colore di primo piano (pixel attivi a 1 nella bitmap)"],
    ["3..5", "PAPER", "0..7 (* 8)", "Colore di sfondo della cella (pixel a 0 nella bitmap)"],
    ["6", "BRIGHT", "0 o 64", "Bit di alta luminosita' (+64 se attivo, 0 normale)"],
    ["7", "FLASH", "0 o 128", "Bit di intermittenza/lampeggio (+128 se attivo)"]
];
doc.addTable(attrHeaders, attrRows, attrWidths);

doc.addCallout("Formula di Calcolo del Byte di Attributo",
    "Attributo = INK + (PAPER * 8) + (BRIGHT * 64)\n" +
    "Esempio: Se si desidera INK Magenta (3), sfondo PAPER Giallo (6) e BRIGHT attivo (+64):\n" +
    "Valore decimale = 3 + (6 * 8) + 64 = 3 + 48 + 64 = 115.",
    'tip'
);

doc.addHeading2("Conversione Automatica su MSX (VDP TMS9918A)");
doc.addParagraph("In inc/vdp.asm, la routine VDP_SpectrumAttrToMSXColor mappa automaticamente il valore Spectrum nella palette MSX a 16 colori. Il byte scritto nella VRAM PCT ($2000..$37FF) contiene nel nibble alto il colore INK MSX e nel nibble basso il colore PAPER MSX.");

// ================= PAGINA 2: MODIFICA ITEMS =================
doc.addPage();

doc.addTitle("2. Modifica del Colore di Sfondo degli Items (Chiavi/Oggetti)");
doc.addParagraph("Gli oggetti collezionabili della caverna (fino a un massimo di 5 per stanza) sono memorizzati all'offset 629 della struttura dati di ciascuna caverna, nel relativo file all'interno della cartella rooms/ (es. rooms/CentralCavern.asm, rooms/TheMenagerie.asm).");

doc.addHeading2("Posizione Sorgente nei File di Livello");
doc.addParagraph("Cercare l'etichetta <NomeCaverna>Items: all'interno del file della caverna:");

doc.addCodeBlock([
    "; Esempio tratto da rooms/TheMenagerie.asm (Offset 629):",
    "TheMenagerieItems:",
    "    DEFB 3        ; Byte 0: Attributo Colore Spectrum dell'Item 1 (INK=3 Magenta, PAPER=0 Nero)",
    "    DEFW 23558    ; Byte 1-2: Indirizzo memoria video Spectrum (determina Row e Col)",
    "    DEFB 96       ; Byte 3: Byte di animazione grafica",
    "    DEFB 255      ; Byte 4: Extra / separatore",
    "    ; ... Segue la definizione degli Item successivi ...",
    "    DEFB 255      ; Terminatore della lista oggetti ($FF)"
]);

doc.addHeading3("Come Modificare il Colore di Sfondo (PAPER) dell'Item");
doc.addBullet("Individuare il primo byte (Byte 0) dell'item da modificare (il DEFB colore).");
doc.addBullet("Attualmente gli item hanno spesso PAPER=0 (sfondo nero, ad es. DEFB 3 per Magenta o DEFB 6 per Giallo).");
doc.addBullet("Per dare uno sfondo colorato all'item, basta aggiungere (PAPER * 8) al valore originale:");
doc.addBullet("Sfondo Blu (Paper 1): sommare +8 (es. 3 + 8 = 11)", 1);
doc.addBullet("Sfondo Rosso (Paper 2): sommare +16 (es. 3 + 16 = 19)", 1);
doc.addBullet("Sfondo Magenta (Paper 3): sommare +24 (es. 3 + 24 = 27)", 1);
doc.addBullet("Sfondo Verde (Paper 4): sommare +32 (es. 3 + 32 = 35)", 1);
doc.addBullet("Sfondo Ciano (Paper 5): sommare +40 (es. 3 + 40 = 43)", 1);
doc.addBullet("Sfondo Giallo (Paper 6): sommare +48 (es. 3 + 48 = 51)", 1);
doc.addBullet("Sfondo Bianco (Paper 7): sommare +56 (es. 3 + 56 = 59)", 1);
doc.addBullet("Per la variante ad alta luminosita' (BRIGHT), sommare un ulteriore +64 (es. 43 + 64 = 107 per sfondo Ciano brillante).", 1);

doc.addCallout("Comportamento dell'Animazione in inc/items.asm",
    "Durante il gioco, la routine di animazione ciclica degli item (Items_DrawRoom / inc/items.asm) fa ruotare ciclicamente solo l'INK (Magenta -> Giallo -> Ciano -> Verde) preservando intatti i bit di Paper e Bright tramite la maschera 'and $F8'. Lo sfondo colorato impostato rimarra' quindi stabile e brillante durante l'intero ciclo di animazione!",
    'info'
);

// ================= PAGINA 3: MODIFICA NASTRI E NASTY =================
doc.addPage();

doc.addTitle("3. Modifica del Colore di Sfondo di Nastri (Conveyor) e Nasty");
doc.addParagraph("I Nastri trasportatori e gli ostacoli letali (Nasty 1 e Nasty 2) sono definiti nella tabella dei blocchi/tile della caverna (8 tile da 9 byte ciascuno, per un totale di 72 byte a partire dall'offset 544). Ciascun tile e' strutturato con 1 byte di attributo colore seguito da 8 byte di grafica bitmap 8x8.");

doc.addHeading2("Caso 1: Il Nastro Trasportatore (Conveyor - Tile 4)");
doc.addParagraph("Il nastro e' il Tile 4 della caverna (offset 580) ed e' individuato dall'etichetta <NomeCaverna>Conveyor:");

doc.addCodeBlock([
    "; Esempio in rooms/CentralCavern.asm:",
    "CentralCavernConveyor:",
    "    DEFB 2, 240,170,240,102,102,0,0,0",
    "         ^",
    "         +--- Byte 0: Attributo colore (2 = INK Rosso, PAPER Nero)",
    "",
    "; Per modificare lo sfondo del nastro in Verde (PAPER 4, 4*8 = 32):",
    "CentralCavernConveyor:",
    "    DEFB 34, 240,170,240,102,102,0,0,0   ; 2 + 32 = 34"
]);

doc.addParagraph("Durante il gameplay, la routine Gfx_AnimateConveyor (in inc/vdp.asm) aggiorna periodicamente solo la bitmap nella VRAM PGT per simulare lo scorrimento. La tabella colori VRAM PCT mantiene inalterato il colore di sfondo Paper scelto all'inizializzazione.");

doc.addHeading2("Caso 2: Gli Ostacoli Mortali (Nasty 1 e Nasty 2 - Tile 5 e 6)");
doc.addParagraph("I blocchi mortali statici sono il Tile 5 (Nasty 1, offset 589) e il Tile 6 (Nasty 2, offset 598):");

doc.addCodeBlock([
    "; Esempio in rooms/TheMenagerie.asm:",
    "TheMenagerieNasty1:   ; Offset 589 (Tile 5)",
    "    DEFB 6, 68,40,148,81,53,214,88,16      ; Byte 0: Attributo (6 = Giallo su Nero)",
    "TheMenagerieNasty2:   ; Offset 598 (Tile 6)",
    "    DEFB 67, 16,214,56,214,56,68,198,40    ; Byte 0: Attributo (67 = 3 Magenta + 64 Bright)",
    "",
    "; Per impostare su Nasty1 uno sfondo Rosso (Paper 2 = +16):",
    "TheMenagerieNasty1:",
    "    DEFB 22, 68,40,148,81,53,214,88,16     ; 6 + 16 = 22 (Giallo su sfondo Rosso)"
]);

doc.addCallout("Differenza tra Tile e Nemici Mobili (Guardiani)",
    "Attenzione: i tile 'Nasty1' e 'Nasty2' sono blocchi mortali dello sfondo posizionati nella griglia di layout. I guardiani mobili (nemici che camminano o volano come il pinguino o l'uccello) sono definiti separatamente nella sezione HGuardians/VGuardians e disegnati tramite sprite software.",
    'warn'
);

// ================= PAGINA 4: TABELLA COLORI & BUILD =================
doc.addPage();

doc.addTitle("4. Tabella di Riferimento Rapido e Mappatura Colori MSX");
doc.addParagraph("La tabella seguente elenca tutti i valori base di PAPER da sommare al byte di attributo e il corrispondente colore generato sulla palette del chip TMS9918A di MSX:");

const colHeaders = ["Colore Spectrum", "Indice", "PAPER (+Value)", "PAPER Bright (+Val)", "Colore MSX (TMS9918A)"];
const colWidths = [105, 50, 95, 105, 150];
const colRows = [
    ["Nero (Black)", "0", "+0", "+64 (Grigio Scuro)", "MSX_BLACK (1) / DARK_YELLOW"],
    ["Blu (Blue)", "1", "+8", "+72", "MSX_DARK_BLUE (4) / LIGHT_BLUE (5)"],
    ["Rosso (Red)", "2", "+16", "+80", "MSX_MEDIUM_RED (8) / LIGHT_RED (9)"],
    ["Magenta (Purple)", "3", "+24", "+88", "MSX_MAGENTA (13)"],
    ["Verde (Green)", "4", "+32", "+96", "MSX_MEDIUM_GREEN (2) / LIGHT_GREEN (3)"],
    ["Ciano (Cyan)", "5", "+40", "+104", "MSX_CYAN (7)"],
    ["Giallo (Yellow)", "6", "+48", "+112", "MSX_DARK_YELLOW (10) / LIGHT_YELLOW (11)"],
    ["Bianco (White)", "7", "+56", "+120", "MSX_GRAY (14) / MSX_WHITE (15)"]
];
doc.addTable(colHeaders, colRows, colWidths);

doc.addHeading2("Personalizzazione Avanzata della Palette MSX");
doc.addParagraph("Se si desidera modificare la tonalita' esatta con cui un dato codice colore Spectrum viene riprodotto su MSX, e' possibile intervenire direttamente sulla tabella di traduzione hardware in inc/vdp.asm, etichetta SpectrumToMSXColorTable (offset 90-125):");

doc.addCodeBlock([
    "; inc/vdp.asm: Tabella di conversione Spectrum (0..15) -> MSX SCREEN 2 (0..15)",
    "SpectrumToMSXColorTable:",
    "    ; Normal Colors (Bright = 0, Indici 0..7):",
    "    db MSX_BLACK, MSX_DARK_BLUE, MSX_MEDIUM_RED, MSX_MAGENTA",
    "    db MSX_MEDIUM_GREEN, MSX_CYAN, MSX_DARK_YELLOW, MSX_GRAY",
    "    ; Bright Colors (Bright = 1, Indici 8..15):",
    "    db MSX_BLACK, MSX_LIGHT_BLUE, MSX_LIGHT_RED, MSX_MAGENTA",
    "    db MSX_LIGHT_GREEN, MSX_CYAN, MSX_LIGHT_YELLOW, MSX_WHITE"
]);

doc.addHeading2("Procedura di Compilazione e Test");
doc.addParagraph("Dopo aver modificato i valori nel file della caverna in rooms/<NomeCaverna>.asm, ricompilare il progetto con il cross-assembler sjasmplus:");

doc.addCodeBlock([
    "# Da terminale PowerShell:",
    "& 'C:\\Users\\87003101\\Documents\\Progetti\\asm\\sjasmplus\\sjasmplus.exe' `",
    "   --inc=./inc --inc=./config --fullpath --longptr `",
    "   --sld=out/ManicMiner.sld --lst=out/ManicMiner.lst --sym=out/ManicMiner.sym src/main.asm",
    "",
    "# Oppure in VS Code: eseguire il task predefinito 'buildMSX' (Ctrl+Shift+B)"
]);

doc.addParagraph("Per testare immediatamente le modifiche, avviare l'emulatore con il task 'start openMSX' o tramite il comando:");
doc.addCodeBlock([
    "'C:\\Program Files\\openMSX\\openmsx.exe' -machine Sony_HB-75P -cart out\\ManicMiner.rom"
]);

// Salva il PDF
const outputPath = path.join(__dirname, 'Guida_Modifica_Colori_Items_Nastri_Nasty.pdf');
doc.buildPDF(outputPath);
