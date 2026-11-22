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

    addPage() {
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
        console.log(`Page ${pNum} ended at cursorY: ${this.cursorY.toFixed(1)}`);
        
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
(MANIC MINER MSX - GUIDA ALLA CONFIGURAZIONE DI NEMICI ED ITEMS DA RACCOGLIERE) Tj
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
        this.checkSpace(44);
        this.drawRect(40, this.cursorY - 20, 515, 22, [0.06, 0.13, 0.26], null);
        this.drawRect(40, this.cursorY - 22, 515, 2.0, [0.08, 0.58, 0.86], null);
        this.drawText(text, 50, this.cursorY - 13.5, '/F2', 9.8, [1, 1, 1]);
        this.cursorY -= 30;
    }

    addHeading2(text) {
        this.checkSpace(28);
        this.drawRect(40, this.cursorY - 13, 515, 16, [0.92, 0.95, 0.98], [0.78, 0.84, 0.92], 0.8);
        this.drawRect(40, this.cursorY - 13, 3.8, 16, [0.08, 0.48, 0.80], null);
        this.drawText(text, 50, this.cursorY - 9.8, '/F2', 8.2, [0.07, 0.16, 0.34]);
        this.cursorY -= 19.5;
    }

    addHeading3(text) {
        this.checkSpace(18);
        this.drawText(text, 40, this.cursorY, '/F2', 8.0, [0.12, 0.25, 0.50]);
        this.cursorY -= 11.5;
    }

    addParagraph(text, fontSize = 7.8, color = [0.14, 0.14, 0.17], indent = 0) {
        const maxWidth = 515 - indent;
        const words = text.split(' ');
        let currentLine = '';
        const lineHeight = fontSize * 1.28;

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
            this.cursorY -= lineHeight + 2.0;
        }
    }

    addBullet(text, level = 0) {
        const indent = 12 + level * 12;
        this.checkSpace(10.5);
        const bulletChar = level === 0 ? ">" : "-";
        this.drawText(bulletChar, 40 + indent - 8, this.cursorY, '/F2', 7.4, [0.08, 0.48, 0.78]);
        this.addParagraph(text, 7.5, [0.18, 0.18, 0.22], indent);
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
        const h = approxLines * 9.5 + 16;
        this.checkSpace(h + 5);

        this.drawRect(40, this.cursorY - h, 515, h, boxColor, borderColor, 0.8);
        this.drawRect(40, this.cursorY - h, 3.8, h, borderColor, null);
        this.drawText(title, 49, this.cursorY - 10.0, '/F2', 7.6, titleColor);

        const oldY = this.cursorY;
        this.cursorY -= 18;
        this.addParagraph(text, 7.2, [0.16, 0.16, 0.20], 9);
        this.cursorY = oldY - h - 4.0;
    }

    addCodeBlock(lines) {
        const lineHeight = 8.5;
        const blockHeight = lines.length * lineHeight + 7;
        this.checkSpace(blockHeight + 5);

        this.drawRect(40, this.cursorY - blockHeight, 515, blockHeight, [0.10, 0.12, 0.16], [0.22, 0.26, 0.33], 0.8);
        let curY = this.cursorY - 7.0;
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
            this.drawText(line, 48, curY, '/F3', 6.4, textColor);
            curY -= lineHeight;
        }
        this.cursorY -= blockHeight + 4.0;
    }

    addTable(headers, rows, colWidths) {
        const rowHeight = 11.8;
        const tableHeight = (rows.length + 1) * rowHeight;
        this.checkSpace(tableHeight + 6);

        // Header riga
        this.drawRect(40, this.cursorY - rowHeight, 515, rowHeight, [0.12, 0.20, 0.36], null);

        let curX = 40;
        for (let i = 0; i < headers.length; i++) {
            this.drawText(headers[i], curX + 4, this.cursorY - 8.6, '/F2', 6.7, [1, 1, 1]);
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
                this.drawText(cellText, curX + 4, this.cursorY - 8.6, font, 6.5, [0.14, 0.14, 0.18]);
                curX += colWidths[c];
            }
            this.cursorY -= rowHeight;
        }
        this.cursorY -= 4.0;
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
// PAGINA 1: FRONTESPIZIO & ARCHITETTURA DI MEMORIA
// =========================================================================
doc.addPage();

// Hero Header Banner
doc.drawRect(40, 696, 515, 104, [0.06, 0.13, 0.26], [0.08, 0.58, 0.86], 1.8);
doc.drawRect(40, 696, 515, 4.5, [0.08, 0.65, 0.92], null);
doc.drawText("MANIC MINER MSX - ARCHITETTURA TECNICA", 58, 772, '/F2', 17, [1, 1, 1]);
doc.drawText("Guida alla Configurazione dei Nemici (Guardiani) e Posizionamento degli Items", 58, 751, '/F2', 10.5, [0.2, 0.82, 1.0]);
doc.drawText("Case Study Operativo: Analisi e Personalizzazione di 'Lost01_CrystalGrotto.asm'", 58, 733, '/F1', 7.8, [0.85, 0.90, 0.96]);
doc.drawText("Piattaforma target: MSX1 (Z80 @ 3.58 MHz, VDP TMS9918A Screen 2, Struttura Stanza a 1024 Byte)", 58, 717, '/F1', 7.2, [0.65, 0.78, 0.92]);

doc.cursorY = 682;

doc.addTitle("1. Architettura della Memoria Stanza a 1024 Byte");
doc.addParagraph("Nel motore di Manic Miner per MSX, ogni caverna e' descritta da un blocco di memoria rigorosamente deterministico di esattamente 1024 byte (1 KB). Questa struttura conserva la compatibilita' binaria diretta con il formato del gioco originale di Matthew Smith per ZX Spectrum, consentendo al motore Z80 su MSX di caricare, interpretare e renderizzare la stanza nel processore video TMS9918A (SCREEN 2).");

doc.addParagraph("All'interno di questo blocco di 1024 byte, i nemici (denominati 'Guardiani') e gli oggetti collezionabili (gli 'Items', ovvero le chiavi/gioielli necessari ad aprire il portale d'uscita) occupano aree di memoria ad offset fissi. Conoscere l'esatta collocazione di questi byte e' indispensabile per creare nuove stanze o modificare quelle esistenti senza alterare la dimensione complessiva del file.");

const memHeaders = ["Sezione / Etichetta Room", "Offset", "Dimensione", "Ruolo Funzionale e Descrizione nel Motore"];
const memWidths = [150, 55, 60, 250];
const memRows = [
    ["OFFSET_ITEMS", "629..654", "26 Byte", "Tabella degli Items (fino a 5 item da 5B ciascuno + terminatore $FF)."],
    ["OFFSET_PORTAL", "655..691", "37 Byte", "Definizione del portale di uscita (colore, grafica animata, indirizzi)."],
    ["OFFSET_ITEM_GRAPHIC", "692..699", "8 Byte", "Bitmap monocromatica 8x8 dell'oggetto collezionabile della caverna."],
    ["OFFSET_INITIAL_AIR / CLOCK", "700..701", "2 Byte", "Riserva d'aria iniziale e divisore di clock del timer."],
    ["OFFSET_H_GUARDIANS", "702..730", "29 Byte", "Guardiani Orizzontali: fino a 4 nemici da 7B ciascuno + terminatore $FF."],
    ["OFFSET_AIR_SPEED / UNUSED", "731..732", "2 Byte", "Preset traiettoria del salto e riserva."],
    ["OFFSET_V_GUARDIANS", "733..735", "3 Byte (min)", "Guardiani Verticali ($FF terminatore se assenti, o record da 7B)."],
    ["OFFSET_EXTRA_GRAPHIC", "736..767", "32 Byte", "Grafica decorativa extra o elementi speciali di caverna."],
    ["OFFSET_GUARDIAN_GRAPHICS", "768..1023", "256 Byte", "Sprite 16x16 dei Guardiani (8 frame di animazione da 32 byte ciascuno)."]
];
doc.addTable(memHeaders, memRows, memWidths);

doc.addHeading2("1.1 Il Ciclo di Rendering a Due Passate e le Collisioni");
doc.addParagraph("Il chip grafico TMS9918A su MSX1 non dispone di piani hardware sprite a 16 colori senza limiti: per garantire la fedelta' visiva al pixel del classico originale, i guardiani sono renderizzati come sprite a pattern software direttamente nei banchi pattern della VRAM di SCREEN 2. Il motore esegue ad ogni frame una routine a due passate:");
doc.addBullet("Passata 1 (Enemy_EraseRoom): Cancella i guardiani dalle vecchie posizioni (Old X, Old Y) e ripristina i colori di sfondo originali delle tile.");
doc.addBullet("Passata 2 (Enemy_DrawRoom): Traccia i guardiani nelle nuove posizioni (Current X, Current Y) applicando la maschera colore.");
doc.addBullet("Rilevamento Collisioni (CheckEnemyWillyOverlap): Controlla se la bounding box 16x16 del nemico si interseca con Willy. La tolleranza di collisione richiede che Willy entri nel raggio orizzontale e verticale del guardiano, provocando la perdita istantanea di una vita.");

doc.addCallout("Regola Aurea della Dimensione (1024 Byte Esatti)", 
    "Qualsiasi modifica a una stanza deve preservare rigidamente la dimensione complessiva di 1024 byte. Se si aggiunge o rimuove un nemico o un item, non si deve mai aggiungere o togliere byte dal file: si devono compilare gli slot gia' predisposti (29 byte per i guardiani orizzontali, 26 byte per gli item) regolando opportunamente i byte terminatori ($FF).", 
    "warn"
);

// =========================================================================
// PAGINA 2: CONFIGURAZIONE DEI NEMICI (GUARDIANI ORIZZONTALI)
// =========================================================================
doc.addPage();

doc.addTitle("2. I Byte del Nemico: Guardiani Orizzontali (OFFSET_H_GUARDIANS)");
doc.addParagraph("I guardiani orizzontali sono le creature mobili che pattugliano avanti e indietro una specifica piattaforma o riga della stanza. L'area dei guardiani orizzontali (offset 702..730) e' ampia esattamente 29 byte ed e' strutturata per ospitare fino a 4 record da 7 byte ciascuno, seguiti da un byte terminatore 255 ($FF).");

doc.addHeading2("2.1 Anatomia Dettagliata dei 7 Byte di un Guardiano Orizzontale");
doc.addParagraph("Ogni singolo guardiano e' configurato da una sequenza immutabile di 7 byte consecutivi:");

const gByteHeaders = ["Byte", "Tipo Dato", "Nome Parametro", "Descrizione Funzionale e Codifica dei Bit"];
const gByteWidths = [45, 55, 115, 300];
const gByteRows = [
    ["Byte 0", "DEFB", "Attr / Flags", "Bit 7 = Velocita' (0 = normale 1px/frame; 1 = lenta, muove a frame alterni).\nBit 6 = Bright (+64). Bits 5..3 = Paper (sfondo). Bits 2..0 = Ink (colore dello sprite).\nValori speciali: 0 = slot disattivato/saltato; $FF (255) = fine lista guardiani."],
    ["Byte 1", "DEFW (Low)", "AttrAddr Low", "Byte basso dell'indirizzo base Spectrum di spawn (23552 + Row*32 + Col)."],
    ["Byte 2", "DEFW (High)", "AttrAddr High", "Byte alto dell'indirizzo base Spectrum di spawn."],
    ["Byte 3", "DEFB", "Anim Mask", "Maschera/fase del ciclo d'animazione (convenzionalmente 96 o 104 in Manic Miner)."],
    ["Byte 4", "DEFB", "Initial Frame / Dir", "Frame iniziale e direzione: 0..3 = muove a DESTRA (0=primo frame dx).\n4..7 = muove a SINISTRA (7=primo frame sx, 4=ultimo frame sx prima dell'inversione)."],
    ["Byte 5", "DEFB", "Min Col Limit", "Colonna minima di pattugliamento (0..31). Moltiplicata per 8 dal motore.\nQuando il nemico moving-left raggiunge Min Col con frame 4, inverte la marcia."],
    ["Byte 6", "DEFB", "Max Col Limit", "Colonna massima di pattugliamento (0..31). Moltiplicata per 8 dal motore.\nQuando il nemico moving-right raggiunge Max Col con frame 3, inverte la marcia."]
];
doc.addTable(gByteHeaders, gByteRows, gByteWidths);

doc.addHeading2("2.2 Calcolo dell'Indirizzo di Spawn (AttrAddr)");
doc.addParagraph("Lo Z80 calcola la posizione iniziale a schermo (StartX e StartY in pixel) a partire dalla Word a 16 bit AttrAddr (Byte 1 e 2). L'indirizzo simula il buffer attributi dello ZX Spectrum collocato all'indirizzo base 23552 ($5C00):");

doc.addBullet("Formula Diretta (da Coordinate a Word): AttrAddr = 23552 + (Row * 32) + Col");
doc.addBullet("Row (0..15): Riga verticale della stanza (blocco 8x8). Poiche' lo sprite e' alto 16 pixel (2 blocchi), Row rappresenta la riga superiore dello sprite. Pixel Y = Row * 8.");
doc.addBullet("Col (0..31): Colonna orizzontale della stanza (blocco 8x8). Pixel X = Col * 8.");
doc.addBullet("Formula Inversa: Offset = AttrAddr - 23552; Row = Math.floor(Offset / 32); Col = Offset % 32.");

doc.addHeading2("2.3 Il Ciclo dei Frame e la Logica di Inversione di Marcia (8D0F)");
doc.addParagraph("Il movimento orizzontale e' gestito mediante un ciclo di 8 frame di animazione 16x16:");
doc.addBullet("Frame 0..3 (Verso Destra): Ad ogni passo il frame incrementa (0 -> 1 -> 2 -> 3). Quando raggiunge il frame 3, il motore confronta Current X con Max Col Limit (Byte 6 * 8). Se non e' ancora al limite, Current X avanza di 8 pixel (1 carattere a destra) e il frame torna a 0. Se invece ha raggiunto Max Col, inverte la marcia impostando frame a 7 e direzione a Sinistra.");
doc.addBullet("Frame 7..4 (Verso Sinistra): Ad ogni passo il frame decrementa (7 -> 6 -> 5 -> 4). Quando raggiunge il frame 4, il motore confronta Current X con Min Col Limit (Byte 5 * 8). Se non e' ancora al limite, Current X retrocede di 8 pixel (1 carattere a sinistra) e il frame torna a 7. Se ha raggiunto Min Col, inverte la marcia impostando frame a 0 e direzione a Destra.");

doc.addHeading2("2.4 Analisi del Nemico in 'Lost01_CrystalGrotto.asm'");
doc.addParagraph("Esaminiamo il codice effettivo della stanza 01 (Crystal Grotto):");

const gCodeLines = [
    "; 702..730: Guardiani Orizzontali (29 byte totali)",
    "Lost01_CrystalGrottoHorizontalGuardians:",
    "    DEFB 70               ; Byte 0: Giallo Brillante (64+6), velocita' normale (Bit 7 = 0)",
    "    DEFW 23818            ; Byte 1-2: AttrAddr -> 23552 + 8*32 + 10 = 23818 (Row 8, Col 10)",
    "    DEFB 96               ; Byte 3: Anim mask standard",
    "    DEFB 0                ; Byte 4: Frame iniziale 0 (direzione DESTRA)",
    "    DEFB 7                ; Byte 5: Limite sinistro = Colonna 7 (56 pixel)",
    "    DEFB 23               ; Byte 6: Limite destro   = Colonna 23 (184 pixel)",
    "",
    "    DEFB 255, 0, 0, 0, 0, 0, 0  ; Slot 2 (inutilizzato: $FF iniziale blocca il parsing)",
    "    DEFB 0, 0, 0, 0, 0, 0, 0    ; Slot 3 (inutilizzato)",
    "    DEFB 0, 0, 0, 0, 0, 0, 0    ; Slot 4 (inutilizzato)",
    "    DEFB 255                    ; Terminatore finale lista (Offset 730)"
];
doc.addCodeBlock(gCodeLines);

// =========================================================================
// PAGINA 3: GESTIONE DI PIU' NEMICI NELLA STANZA
// =========================================================================
doc.addPage();

doc.addTitle("3. Gestione di Piu' Nemici nella Stessa Stanza (Multi-Guardian)");
doc.addParagraph("Una delle domande piu' frequenti nella progettazione dei livelli e': 'Come possiamo inserire piu' di un nemico nella stessa caverna?'. Il motore di Manic Miner gestisce nativamente fino a 4 guardiani orizzontali per stanza, memorizzati in sequenza nei 4 slot dell'array da 29 byte.");

doc.addHeading2("3.1 Meccanismo di Caricamento nel Motore (inc/enemy.asm)");
doc.addParagraph("All'ingresso nella stanza, la routine Enemy_LoadRoom esegue un ciclo da 1 a 4 leggendo i record di 7 byte. Il controllo chiave sul Byte 0 stabilisce lo stato dello slot:");
doc.addBullet("Se Byte 0 == $FF (255): il parser interrompe immediatamente la scansione dei guardiani orizzontali.");
doc.addBullet("Se Byte 0 == 0: lo slot viene considerato inattivo e saltato, avanzando di 7 byte al prossimo slot.");
doc.addBullet("Se Byte 0 != 0 e != $FF: il guardiano viene attivato e caricato nella tabella RAM ActiveEnemies (che dispone di 8 slot totali da 11 byte ciascuno, consentendo fino a 4 guardiani orizzontali e 4 verticali simultanei).");

doc.addHeading2("3.2 Regole Fondamentali per Stanze con Piu' Nemici");
doc.addBullet("Grafica Condivisa: Tutti i guardiani orizzontali della stessa caverna condividono lo stesso set di 8 frame di animazione 16x16 (256 byte situati a OFFSET_GUARDIAN_GRAPHICS, offset 768..1023). Hanno percio' la stessa silhouette grafica.");
doc.addBullet("Colori Indipendenti: Ciascun guardiano ha il proprio Byte 0, quindi il Nemico 1 puo' essere Giallo (70), il Nemico 2 Verde (68) e il Nemico 3 Cyan (69).");
doc.addBullet("Velocita' Indipendenti: Impostando il bit 7 di Byte 0 (+128), un nemico puo' muoversi a velocita' dimezzata mentre un altro viaggia a velocita' normale.");
doc.addBullet("Altezze e Percorsi Indipendenti: Ciascun nemico ha la sua riga (Row) e le sue colonne Min Col e Max Col.");

doc.addHeading2("3.3 Esempio Pratico: Due Nemici in 'Lost01_CrystalGrotto.asm'");
doc.addParagraph("Supponiamo di voler aggiungere un secondo nemico: un guardiano Cyan brillante (69), lento (bit 7 attivo: 69+128=197), posizionato sulla piattaforma inferiore a Row 12, che pattuglia tra la colonna 2 e la colonna 18, muovendosi inizialmente verso sinistra (Frame 7):");

const gMultiCodeLines = [
    "; Esempio di configurazione con 2 Guardiani Orizzontali (29 byte esatti)",
    "Lost01_CrystalGrottoHorizontalGuardians:",
    "    ; --- GUARDIANO 1: Giallo brillante, veloce, riga 8, pattuglia Col 7..23 ---",
    "    DEFB 70               ; Colore Giallo brillante (70), velocita' normale",
    "    DEFW 23818            ; Spawn: Row 8, Col 10 (23552 + 8*32 + 10 = 23818)",
    "    DEFB 96               ; Anim mask",
    "    DEFB 0                ; Frame 0 (parte verso DESTRA)",
    "    DEFB 7                ; Min Col: 7",
    "    DEFB 23               ; Max Col: 23",
    "",
    "    ; --- GUARDIANO 2: Cyan brillante, LENTO (+128), riga 12, pattuglia Col 2..18 ---",
    "    DEFB 197              ; Colore Cyan brillante (69) + Lento (128) = 197",
    "    DEFW 23938            ; Spawn: Row 12, Col 2 (23552 + 12*32 + 2 = 23938)",
    "    DEFB 96               ; Anim mask",
    "    DEFB 7                ; Frame 7 (parte verso SINISTRA)",
    "    DEFB 2                ; Min Col: 2",
    "    DEFB 18               ; Max Col: 18",
    "",
    "    ; --- SLOT 3: Inutilizzato ($FF blocca la scansione) ---",
    "    DEFB 255, 0, 0, 0, 0, 0, 0",
    "    ; --- SLOT 4: Inutilizzato ---",
    "    DEFB 0, 0, 0, 0, 0, 0, 0",
    "    ; --- TERMINATORE FINALE (Byte 29 a offset 730) ---",
    "    DEFB 255"
];
doc.addCodeBlock(gMultiCodeLines);

doc.addHeading2("3.4 Esempio di Configurazione con Tre Guardiani");
doc.addParagraph("Se volessimo inserire addirittura 3 guardiani nella stanza, compileremmo lo Slot 3 (es. un guardiano Magenta a Row 4, Col 5..12) e imposteremmo il primo byte dello Slot 4 a 255 ($FF):");

const g3Lines = [
    "    ; Slot 1: Guardiano 1 (7B) | Slot 2: Guardiano 2 (7B) | Slot 3: Guardiano 3 (7B)",
    "    DEFB 67 : DEFW 23685 : DEFB 96, 0, 5, 12   ; Guardiano 3: Magenta, Row 4, Col 5..12",
    "    DEFB 255, 0, 0, 0, 0, 0, 0                 ; Slot 4: Terminatore $FF",
    "    DEFB 255                                   ; Byte 29: Terminatore finale"
];
doc.addCodeBlock(g3Lines);

doc.addCallout("Attenzione al Terminatore dello Slot Successivo",
    "Se si definiscono 2 guardiani, lo Slot 3 DEVE iniziare con 255 ($FF). Se lasciaste 0, 0, 0, 0, 0, 0, 0 lo Z80 salterebbe lo slot senza errori, ma se vi fossero valori casuali diversi da 0 e 255 il motore tenterebbe di spawnare un guardiano fantasma in posizioni corrotte!",
    "tip"
);

// =========================================================================
// PAGINA 4: GUARDIANI VERTICALI & POSIZIONAMENTO DEGLI ITEMS
// =========================================================================
doc.addPage();

doc.addTitle("4. Guardiani Verticali (OFFSET_V_GUARDIANS)");
doc.addParagraph("A differenza dei nemici orizzontali, i guardiani verticali (come le gocce d'acido, i ragni o i pistoni) si muovono dall'alto verso il basso e viceversa. Risiedono a partire da OFFSET_V_GUARDIANS (offset 733). Se una stanza non contiene guardiani verticali (come in Crystal Grotto), il primo byte e' impostato a 255 ($FF).");

doc.addParagraph("Se presenti, ciascun guardiano verticale occupa 7 byte con una struttura differente rispetto agli orizzontali:");
doc.addBullet("Byte 0: Colore/Attributo Spectrum.");
doc.addBullet("Byte 1: Graphic index (frame 0..3 tra le sprite caricate).");
doc.addBullet("Byte 2: Y iniziale espressa direttamente in PIXEL (0..127).");
doc.addBullet("Byte 3: X colonna (0..31). Pixel X = Col * 8.");
doc.addBullet("Byte 4: Velocita' di passo in pixel per frame (1 o 2 pixel).");
doc.addBullet("Byte 5: Min Limit Y (limite superiore in pixel).");
doc.addBullet("Byte 6: Max Limit Y (limite inferiore in pixel).");

doc.addTitle("5. Posizionamento degli Items da Raccogliere (OFFSET_ITEMS)");
doc.addParagraph("Gli Items sono i collezionabili luminosi (chiavi, gemme o oggetti) che Willy deve raccogliere per fare lampeggiare il portale d'uscita. Sono collocati ad OFFSET_ITEMS (offset 629..654). L'intera area e' di 26 byte esatti, consentendo di posizionare fino a 5 item (5 byte per ciascun item) piu' 1 byte terminatore ($FF).");

doc.addHeading2("5.1 Struttura a 5 Byte di Ciascun Item");
const itemByteHeaders = ["Offset Relativo", "Tipo Dato", "Nome Parametro", "Descrizione Funzionale nel Motore MSX"];
const itemByteWidths = [70, 55, 110, 280];
const itemByteRows = [
    ["Byte 0", "DEFB", "Color Attribute", "Attributo colore Spectrum/MSX (es. 69 Cyan, 70 Giallo, 67 Magenta, 71 Bianco)."],
    ["Byte 1", "DEFW (Low)", "AttrAddr Low", "Byte basso indirizzo Spectrum (23552 + Row*32 + Col)."],
    ["Byte 2", "DEFW (High)", "AttrAddr High", "Byte alto indirizzo Spectrum."],
    ["Byte 3", "DEFB", "Anim Mask", "Maschera d'animazione (convenzionalmente sempre 96 = %01100000)."],
    ["Byte 4", "DEFB", "Initial State", "Byte di stato (convenzionalmente sempre 255 = $FF)."]
];
doc.addTable(itemByteHeaders, itemByteRows, itemByteWidths);

doc.addHeading2("5.2 Formula Matematica per il Posizionamento di un Item");
doc.addParagraph("Per posizionare un oggetto nella cella desiderata della griglia 32x16:");
doc.addBullet("Calcolo Indirizzo: AttrAddr = 23552 + (Row * 32) + Col");
doc.addBullet("Dove Row e' la riga da 0 a 15, e Col e' la colonna da 0 a 31.");
doc.addBullet("Coordinate Pixel a Schermo: X = Col * 8, Y = Row * 8. L'oggetto occupa esattamente una cella 8x8 pixel.");

doc.addHeading2("5.3 Il Meccanismo di Raccolta e Punteggio");
doc.addParagraph("Quando Miner Willy entra nella cella occupata da un item:");
doc.addBullet("La routine Items_CheckWillyCollision verifica la sovrapposizione tra la cella di Willy e la mappa delle chiavi (items_grid).");
doc.addBullet("L'item viene cancellato graficamente dallo schermo MSX ripristinando la tile di sfondo.");
doc.addBullet("L'indice dell'item viene salvato nel buffer di stato della sessione (item_collected_room) per evitare che riappaia se Willy perde una vita.");
doc.addBullet("Vengono accreditati 100 punti sul punteggio del giocatore e viene emesso l'effetto sonoro PSG di raccolta.");

doc.addHeading2("5.4 Grafica Condivisa dell'Item (OFFSET_ITEM_GRAPHIC)");
doc.addParagraph("Tutti gli item di una stessa stanza condividono la medesima matrice grafica monocromatica 8x8 definita a OFFSET_ITEM_GRAPHIC (offset 692..699, 8 byte). In Crystal Grotto, questo definisce un diamante sfaccettato:");

const itemGfxLines = [
    "; 692..699: Bitmap 8x8 grafica dell'Item (Diamante sfaccettato di cristallo)",
    "Lost01_CrystalGrottoItemGraphic:",
    "    DEFB  60, 126, 255, 255, 126,  60,  24,   0",
    "    ; %00111100 (60)  - Bordo superiore     .####.",
    "    ; %01111110 (126) - Sfaccettatura       ######.",
    "    ; %11111111 (255) - Centro brillante    ########",
    "    ; %11111111 (255) - Centro brillante    ########",
    "    ; %01111110 (126) - Base triangolare    .######.",
    "    ; %00111100 (60)  - Punta inferiore     ..####..",
    "    ; %00011000 (24)  - Bagliore            ...##...",
    "    ; %00000000 (0)   - Spazio vuoto        ........"
];
doc.addCodeBlock(itemGfxLines);

// =========================================================================
// PAGINA 5: DECODIFICA COMPLETA DEGLI ITEMS IN LOST01
// =========================================================================
doc.addPage();

doc.addTitle("6. Decodifica Completa degli Items in 'Lost01_CrystalGrotto.asm'");
doc.addParagraph("In Crystal Grotto sono presenti esattamente 5 item collezionabili, distribuiti strategicamente attraverso la caverna per imporre al giocatore un percorso di esplorazione che include salti di precisione, nastri trasportatori e piattaforme friabili.");

doc.addHeading2("6.1 Tabella Sinottica dei 5 Items di Crystal Grotto");
const itemDecHeaders = ["Item #", "Colore Spectrum", "AttrAddr", "Riga (Row)", "Colonna (Col)", "Pixel (X, Y)", "Collocazione nel Livello"];
const itemDecWidths = [45, 75, 55, 50, 60, 60, 170];
const itemDecRows = [
    ["Item 1", "Cyan (69)", "23588", "Row 1", "Col 4", "X:32, Y:8", "Gemma in alto a sinistra sopra la prima piattaforma"],
    ["Item 2", "Giallo (70)", "23612", "Row 1", "Col 28", "X:224, Y:8", "Gemma in alto a destra, sopra il corridoio d'uscita"],
    ["Item 3", "Magenta (67)", "23728", "Row 5", "Col 16", "X:128, Y:40", "Sospesa a mezz'aria sopra il nastro trasportatore"],
    ["Item 4", "Bianco (71)", "23782", "Row 7", "Col 6", "X:48, Y:56", "Sul ponte friabile sopra le stalagmiti aguzze"],
    ["Item 5", "Cyan (69)", "23929", "Row 11", "Col 25", "X:200, Y:88", "In basso a destra, prima del salto sul portale"]
];
doc.addTable(itemDecHeaders, itemDecRows, itemDecWidths);

doc.addHeading2("6.2 Il Codice Assembly Originale di Crystal Grotto");
const itemsOrigCode = [
    "; 629..654: Items Collezionabili (26 byte totali esatti)",
    "Lost01_CrystalGrottoLocationColorItems:",
    "    DEFB 69           ; Item 1: Cyan brillante",
    "    DEFW 23588        ; AttrAddr: 23552 + 1*32 + 4 = 23588",
    "    DEFB 96, 255      ; Anim mask & Initial state",
    "",
    "    DEFB 70           ; Item 2: Giallo brillante",
    "    DEFW 23612        ; AttrAddr: 23552 + 1*32 + 28 = 23612",
    "    DEFB 96, 255",
    "",
    "    DEFB 67           ; Item 3: Magenta brillante",
    "    DEFW 23728        ; AttrAddr: 23552 + 5*32 + 16 = 23728",
    "    DEFB 96, 255",
    "",
    "    DEFB 71           ; Item 4: Bianco brillante",
    "    DEFW 23782        ; AttrAddr: 23552 + 7*32 + 6 = 23782",
    "    DEFB 96, 255",
    "",
    "    DEFB 69           ; Item 5: Cyan brillante",
    "    DEFW 23929        ; AttrAddr: 23552 + 11*32 + 25 = 23929",
    "    DEFB 96, 255",
    "",
    "    DEFB 255          ; Terminatore lista item (Byte 26 a offset 654)"
];
doc.addCodeBlock(itemsOrigCode);

doc.addHeading2("6.3 Guida Pratica: Come Spostare o Modificare un Item");
doc.addParagraph("Se volessimo spostare l'Item 4 (attualmente sul ponte friabile a Row 7, Col 6) sulla nicchia sicura a Row 3, Col 12:");
doc.addBullet("Calcolo nuovo AttrAddr: 23552 + (3 * 32) + 12 = 23552 + 96 + 12 = 23660.");
doc.addBullet("Sostituzione nel codice ASM: cambieremo 'DEFW 23782' in 'DEFW 23660'.");
doc.addBullet("Possiamo anche variarne il colore cambiando il primo byte, ad esempio da 71 (Bianco) a 68 (Verde brillante).");

doc.addHeading2("6.4 Come Ridurre il Numero di Items (Meno di 5)");
doc.addParagraph("Se desiderate configurare un numero inferiore di item (ad esempio 3 item anziche' 5):");
doc.addBullet("Inserite i 5 byte per ciascuno dei 3 item desiderati (15 byte totali).");
doc.addBullet("Inserite subito il byte terminatore 255 ($FF) al 16-esimo byte.");
doc.addBullet("Riempite i rimanenti 10 byte con zeri (DEFB 0,0,0,0,0, 0,0,0,0,0) per mantenere la dimensione complessiva della sezione rigorosamente a 26 byte!");

doc.addCallout("Apertura Automatica del Portale",
    "Il motore di Manic Miner conta dinamicamente gli item attivi all'inizio del livello (variabile num_room_items). Quando Willy raccoglie l'ultimo item e num_room_items raggiunge zero, il portale (OFFSET_PORTAL) inizia automaticamente la sequenza di lampeggio animato, consentendo di completare il livello calpestandone l'area.",
    "tip"
);

// =========================================================================
// PAGINA 6: CHEAT SHEET, FORMULARIO E CHECKLIST DI VERIFICA
// =========================================================================
doc.addPage();

doc.addTitle("7. Cheat Sheet e Formulario Rapido di Calcolo");

doc.addHeading2("7.1 Tabella Indirizzi Base AttrAddr per Ciascuna Riga (0..15)");
doc.addParagraph("Per calcolare istantaneamente l'indirizzo AttrAddr di un nemico o di un item, sommate la colonna (Col 0..31) all'indirizzo base della riga corrispondente:");

const rowHeaders = ["Riga (Row)", "Y Pixel", "Indirizzo Base (Col 0)", "Colonna 8", "Colonna 16", "Colonna 24", "Colonna 31 (Bordo Dx)"];
const rowWidths = [60, 50, 100, 75, 75, 75, 80];
const rowData = [
    ["Row 0", "Y = 0", "23552 ($5C00)", "23560", "23568", "23576", "23583"],
    ["Row 1", "Y = 8", "23584 ($5C20)", "23592", "23600", "23608", "23615"],
    ["Row 2", "Y = 16", "23616 ($5C40)", "23624", "23632", "23640", "23647"],
    ["Row 3", "Y = 24", "23648 ($5C60)", "23656", "23664", "23672", "23679"],
    ["Row 4", "Y = 32", "23680 ($5C80)", "23688", "23696", "23704", "23711"],
    ["Row 5", "Y = 40", "23712 ($5CA0)", "23720", "23728", "23736", "23743"],
    ["Row 6", "Y = 48", "23744 ($5CC0)", "23752", "23760", "23768", "23775"],
    ["Row 7", "Y = 56", "23776 ($5CE0)", "23784", "23792", "23800", "23807"],
    ["Row 8", "Y = 64", "23808 ($5D00)", "23816", "23824", "23832", "23839"],
    ["Row 9", "Y = 72", "23840 ($5D20)", "23848", "23856", "23864", "23871"],
    ["Row 10", "Y = 80", "23872 ($5D40)", "23880", "23888", "23896", "23903"],
    ["Row 11", "Y = 88", "23904 ($5D60)", "23912", "23920", "23928", "23935"],
    ["Row 12", "Y = 96", "23936 ($5D80)", "23944", "23952", "23960", "23967"],
    ["Row 13", "Y = 104", "23968 ($5DA0)", "23976", "23984", "23992", "23999"],
    ["Row 14", "Y = 112", "24000 ($5DC0)", "24008", "24016", "24024", "24031"],
    ["Row 15", "Y = 120", "24032 ($5DE0)", "24040", "24048", "24056", "24063"]
];
doc.addTable(rowHeaders, rowData, rowWidths);

doc.addHeading2("7.2 Tabella Codici Colore Spectrum / MSX (Byte 0)");
const colHeaders = ["Colore Base", "Normale (Bright 0)", "Brillante (Bright 1)", "Lento Veloce (Bit 7 + Bright 1)", "Resa Video MSX TMS9918A"];
const colWidths = [85, 95, 95, 120, 120];
const colRows = [
    ["Blu (Ink 1)", "1  ($01)", "65 ($41)", "193 ($C1)", "Medium Blue (TMS Color 4)"],
    ["Rosso (Ink 2)", "2  ($02)", "66 ($42)", "194 ($C2)", "Medium Red (TMS Color 6)"],
    ["Magenta (Ink 3)", "3  ($03)", "67 ($43)", "195 ($C3)", "Magenta (TMS Color 13)"],
    ["Verde (Ink 4)", "4  ($04)", "68 ($44)", "196 ($C4)", "Medium Green (TMS Color 2)"],
    ["Cyan (Ink 5)", "5  ($05)", "69 ($45)", "197 ($C5)", "Cyan (TMS Color 7)"],
    ["Giallo (Ink 6)", "6  ($06)", "70 ($46)", "198 ($C6)", "Light Yellow (TMS Color 10)"],
    ["Bianco (Ink 7)", "7  ($07)", "71 ($47)", "199 ($C7)", "White (TMS Color 15)"]
];
doc.addTable(colHeaders, colRows, colWidths);

doc.addHeading2("7.3 Checklist Operativa di Verifica per il Level Designer");
doc.addBullet("1. Integrita' dei 1024 Byte: Il file assemblato (.bin o .asm) deve risultare esattamente lungo 1024 byte.");
doc.addBullet("2. Limiti Guardiano Coerenti: Assicurarsi che Min Col <= Start Col <= Max Col. Se Start Col fosse esterna ai limiti, il nemico rimbalzerebbe in modo anomalo o uscirebbe dallo schermo.");
doc.addBullet("3. Allineamento Piattaforma: Ricordarsi che per i Guardiani 16x16, Row e' la riga superiore dello sprite. I piedi camminano sulle tile a riga Row + 2.");
doc.addBullet("4. Terminatori Corretti: Verificare sempre la presenza di $FF (255) a chiusura della lista item (offset 629..654) e guardiani (offset 702..730).");
doc.addBullet("5. Raggiungibilita' degli Items: Verificare che ogni item sia raggiungibile con la parabola di salto di Miner Willy (altezza massima 3 blocchi da 8 pixel, estensione orizzontale di 4 blocchi).");

// =========================================================================
// SALVATAGGIO PDF
// =========================================================================
const outputPath = path.join(__dirname, 'Guida_Configurazione_Nemici_e_Items_Manic_Miner.pdf');
doc.buildPDF(outputPath);
