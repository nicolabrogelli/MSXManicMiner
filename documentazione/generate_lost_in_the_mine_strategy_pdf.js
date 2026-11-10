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
(MSX MANIC MINER - PIANO STRATEGICO: 16 STANZE CLASSICHE + 16 STANZE INEDITE) Tj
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
(Architettura MegaROM 64KB ASCII-16 Z80 / TMS9918A - Documento Strategico di Sviluppo) Tj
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
        this.checkSpace(52);
        this.drawRect(40, this.cursorY - 24, 515, 26, [0.07, 0.14, 0.28], null);
        this.drawRect(40, this.cursorY - 26.5, 515, 2.5, [0.1, 0.58, 0.86], null);
        this.drawText(text, 50, this.cursorY - 16, '/F2', 11, [1, 1, 1]);
        this.cursorY -= 36;
    }

    addHeading2(text) {
        this.checkSpace(34);
        this.drawRect(40, this.cursorY - 15, 515, 18, [0.92, 0.95, 0.98], [0.78, 0.84, 0.92], 0.8);
        this.drawRect(40, this.cursorY - 15, 4, 18, [0.1, 0.5, 0.82], null);
        this.drawText(text, 50, this.cursorY - 11.5, '/F2', 9, [0.08, 0.18, 0.36]);
        this.cursorY -= 25;
    }

    addHeading3(text) {
        this.checkSpace(22);
        this.drawText(text, 40, this.cursorY, '/F2', 8.5, [0.12, 0.26, 0.48]);
        this.cursorY -= 13;
    }

    addParagraph(text, fontSize = 8.2, color = [0.15, 0.15, 0.18], indent = 0) {
        const maxWidth = 515 - indent;
        const words = text.split(' ');
        let currentLine = '';
        const lineHeight = fontSize * 1.32;

        for (const word of words) {
            const testLine = currentLine ? currentLine + ' ' + word : word;
            const approxWidth = testLine.length * (fontSize * 0.505);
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
            this.cursorY -= lineHeight + 2.5;
        }
    }

    addBullet(text, level = 0) {
        const indent = 13 + level * 13;
        this.checkSpace(12);
        const bulletChar = level === 0 ? ">" : "-";
        this.drawText(bulletChar, 40 + indent - 8.5, this.cursorY, '/F2', 7.8, [0.1, 0.5, 0.8]);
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

        this.drawRect(40, this.cursorY - h, 515, h, boxColor, borderColor, 0.8);
        this.drawRect(40, this.cursorY - h, 4, h, borderColor, null);
        this.drawText(title, 50, this.cursorY - 11.5, '/F2', 8.2, titleColor);

        const oldY = this.cursorY;
        this.cursorY -= 20.5;
        this.addParagraph(text, 7.5, [0.18, 0.18, 0.22], 10);
        this.cursorY = oldY - h - 5;
    }

    addCodeBlock(lines) {
        const lineHeight = 9.2;
        const blockHeight = lines.length * lineHeight + 9;
        this.checkSpace(blockHeight + 6);

        this.drawRect(40, this.cursorY - blockHeight, 515, blockHeight, [0.11, 0.13, 0.17], [0.24, 0.28, 0.35], 0.8);
        let curY = this.cursorY - 8.5;
        for (const line of lines) {
            let textColor = [0.85, 0.9, 0.95];
            if (line.trim().startsWith(';') || line.trim().startsWith('#')) {
                textColor = [0.45, 0.65, 0.5]; // Verde commenti
            } else if (line.includes('DEFB') || line.includes('DEFW') || line.includes('DEFM') || line.includes('EQU')) {
                textColor = [0.95, 0.8, 0.4]; // Ocra direttive
            }
            this.drawText(line, 48, curY, '/F3', 6.8, textColor);
            curY -= lineHeight;
        }
        this.cursorY -= blockHeight + 5;
    }

    addTable(headers, rows, colWidths) {
        const rowHeight = 12.8;
        const tableHeight = (rows.length + 1) * rowHeight;
        this.checkSpace(tableHeight + 8);

        // Header riga
        this.drawRect(40, this.cursorY - rowHeight, 515, rowHeight, [0.14, 0.22, 0.38], null);

        let curX = 40;
        for (let i = 0; i < headers.length; i++) {
            this.drawText(headers[i], curX + 4, this.cursorY - 9.5, '/F2', 7.2, [1, 1, 1]);
            curX += colWidths[i];
        }
        this.cursorY -= rowHeight;

        // Righe dati
        for (let r = 0; r < rows.length; r++) {
            const rowBg = r % 2 === 0 ? [0.97, 0.98, 0.99] : [0.91, 0.93, 0.96];
            this.drawRect(40, this.cursorY - rowHeight, 515, rowHeight, rowBg, [0.8, 0.83, 0.88], 0.5);

            curX = 40;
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

        const xrefOffset = Buffer.byteLength(pdf, 'latin1');
        pdf += `xref\n0 ${this.objects.length + 1}\n0000000000 65535 f \n`;
        for (const off of offsets) {
            pdf += `${String(off).padStart(10, '0')} 00000 n \n`;
        }

        pdf += `trailer\n<<\n/Size ${this.objects.length + 1}\n/Root ${catalogIndex} 0 R\n>>\nstartxref\n${xrefOffset}\n%%EOF\n`;

        fs.writeFileSync(outputPath, pdf, 'latin1');
        console.log(`[PDFBuilder] PDF generato con successo: ${outputPath} (${this.pages.length} pagine, ${Buffer.byteLength(pdf, 'latin1')} byte)`);
    }
}

// ===========================================================================
// GENERAZIONE DEL DOCUMENTO STRATEGICO (SPECIFICA 16 + 16 STANZE)
// ===========================================================================

function generateStrategyDoc() {
    const doc = new PDFBuilder();

    // -----------------------------------------------------------------------
    // PAGINA 1: Frontespizio e Architettura Simmetrica 16 + 16
    // -----------------------------------------------------------------------
    doc.addPage();

    // Banner Principale
    doc.drawRect(40, doc.cursorY - 60, 515, 62, [0.06, 0.12, 0.24], null);
    doc.drawRect(40, doc.cursorY - 63.5, 515, 3.5, [0.1, 0.58, 0.88], null);
    doc.drawText("MSX MANIC MINER - PIANO ARCHITETTURALE 16 + 16 STANZE", 50, doc.cursorY - 22, '/F2', 12.5, [1, 1, 1]);
    doc.drawText("Integrazione Simmetrica: 16 Caverne Classiche MM vs 16 Caverne Inedite Lost in the Cavern", 50, doc.cursorY - 37, '/F1', 9.5, [0.75, 0.85, 0.98]);
    doc.drawText("Cartuccia MegaROM 64KB ASCII-16 | Banchi Speculari da 16 KB a $8000 | Zero Spreco di Memoria", 50, doc.cursorY - 50, '/F2', 7.5, [0.2, 0.75, 0.95]);
    doc.cursorY -= 76;

    doc.addHeading2("1. L'Intento Progettuale: Due Mondi Paralleli da 16 Stanze");
    doc.addParagraph(
        "L'obiettivo confermato e' la creazione di due modalita' di gioco distinte, perfettamente bilanciate e speculari da 16 stanze ciascuna: da un lato le 16 caverne storiche della versione classica di Manic Miner (da Central Cavern fino a The Sixteenth Cavern), dall'altro un set completamente inedito di 16 caverne per 'Lost in The Cavern' (o 'Lost in the Mine')."
    );
    doc.addParagraph(
        "Questa impostazione rappresenta la soluzione architetturale piu' elegante, pulita ed efficiente possibile su architettura Z80 e cartucce MSX MegaROM ASCII-16. 16 stanze da 1024 byte corrispondono esattamente a 16.384 byte (16 KB), ovvero la dimensione nativa di un intero banco hardware swappabile."
    );

    doc.addCallout(
        "La Bellezza della Simmetria a 16 Stanze",
        "16 stanze x 1024 Byte = 16.384 Byte (16 KB esatti per banco). Banco 1 accoglie le 16 stanze classiche, Banco 3 accoglie le 16 stanze inedite. Entrambi i banchi si affacciano sulla stessa finestra di memoria Z80 ($8000..$BFFF). Gli indirizzi di memoria di ogni stanza sono IDENTICI in entrambe le modalita'!",
        "tip"
    );

    doc.addHeading2("2. Mappa di Memoria della Cartuccia 64 KB Ottimizzata");
    doc.addParagraph(
        "Grazie a questa architettura, l'intero progetto resta saldamente racchiuso nei 64 KB standard della cartuccia ASCII-16, con una saturazione della ROM vicina al 100% e zero frammentazione:"
    );

    const memTableHeaders = ["Banco", "Indirizzo Pagina", "Dimensione", "Contenuto Assegnato", "Allineamento Z80"];
    const memTableRows = [
        ["Banco 0", "Pag. 1: $4000..$7FFF", "16 KB (Fisso)", "Header ROM, Driver Mapper, Engine Z80, Physics, VDP SCREEN 2, Sprites Willy, Audio, Menu Selezione", "Residente fisso in Pagina 1"],
        ["Banco 1", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "MANIC MINER CLASSICO: 16 Stanze storiche (Room 00..15, da Central Cavern a The Sixteenth Cavern)", "Stanza N = $8000 + (N * $0400)"],
        ["Banco 2", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "Dati Paesaggio The Final Barrier + Riserva grafiche speciali / Schermate di vittoria", "Dati ausiliari e bitmap estese"],
        ["Banco 3", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "LOST IN THE CAVERN: 16 Stanze inedite (Room 00..15, da The Forgotten Outpost a The Abyssal Rift)", "Stanza N = $8000 + (N * $0400) (SPECULARE!)"]
    ];
    doc.addTable(memTableHeaders, memTableRows, [60, 110, 85, 175, 85]);

    // -----------------------------------------------------------------------
    // PAGINA 2: Il Principio dell'Indirizzamento Speculare
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("IL PRINCIPIO DELL'INDIRIZZAMENTO SPECULARE (MIRROR MEMORY)");

    doc.addHeading2("3. Come Funziona l'Indirizzamento Speculare");
    doc.addParagraph(
        "Poiche' sia le 16 stanze classiche (Banco 1) sia le 16 stanze inedite (Banco 3) sono compilate con origine logica a $8000 in Pagina 2, la stanza N (con N da 0 a 15) condivide esattamente lo stesso puntatore a 16 bit in memoria RAM:"
    );

    const mirrorTableHeaders = ["ID Stanza", "Indirizzo Z80 in Pagina 2", "Contenuto se Banco 1 (Manic Miner)", "Contenuto se Banco 3 (Lost in The Cavern)"];
    const mirrorTableRows = [
        ["Room 00", "$8000..$83FF (1024B)", "Central Cavern", "Lost 00: The Forgotten Outpost (o Caverna Inedita 00)"],
        ["Room 01", "$8400..$87FF (1024B)", "The Cold Room", "Lost 01: Crystal Grotto"],
        ["Room 02", "$8800..$8BFF (1024B)", "The Menagerie", "Lost 02: Deep Magma Chamber"],
        ["Room 03", "$8C00..$8FFF (1024B)", "Abandoned Uranium Workings", "Lost 03: The Flooded Gallery"],
        ["Room 04", "$9000..$93FF (1024B)", "Eugene's Lair", "Lost 04: Ancient Dwarven Forge"],
        ["Room 05", "$9400..$97FF (1024B)", "Processing Plant", "Lost 05: The Fungus Labyrinth"],
        ["Room 06", "$9800..$9BFF (1024B)", "The Vat", "Lost 06: Crumbling Aqueduct"],
        ["Room 07", "$9C00..$9FFF (1024B)", "Miner Willy meets the Kong Beast", "Lost 07: The Clockwork Core"],
        ["Room 08", "$A000..$A3FF (1024B)", "Wacky Amoebatrons", "Lost 08: Echoing Catacombs"],
        ["Room 09", "$A400..$A7FF (1024B)", "The Endorian Forest", "Lost 09: The Lost Laboratory"],
        ["Room 10", "$A800..$ABFF (1024B)", "Attack of the Mutant Telephones", "Lost 10: Toxic Steam Vents"],
        ["Room 11", "$AC00..$AFFF (1024B)", "Return of the Alien Kong Beast", "Lost 11: The Subterranean Vault"],
        ["Room 12", "$B000..$B3FF (1024B)", "Ore Refinery", "Lost 12: Chasm of Despair"],
        ["Room 13", "$B400..$B7FF (1024B)", "Skylab Landing Bay", "Lost 13: The Emerald Cavern"],
        ["Room 14", "$B800..$BBFF (1024B)", "The Bank", "Lost 14: Forgotten Train Station"],
        ["Room 15", "$BC00..$BFFF (1024B)", "The Sixteenth Cavern", "Lost 15: The Abyssal Rift (Finale)"]
    ];
    doc.addTable(mirrorTableHeaders, mirrorTableRows, [50, 115, 175, 175]);

    doc.addHeading2("4. Semplificazione Radicale dell'Engine Z80");
    doc.addParagraph(
        "Cosa comporta questo straordinario allineamento per il codice sorgente Z80? Semplificazione massima:"
    );
    doc.addBullet("Tabelle Puntatori Unificate: La tabella degli indirizzi 'RoomsListTable' resta una sola (16 word: $8000, $8400, $8800...). Nessuna duplicazione di puntatori!");
    doc.addBullet("Commutazione del Banco a Costo Zero: Il driver Mapper_SelectRoomBank deve unicamente decidere se caricare il Banco 1 o il Banco 3 in base a selected_game_mode:");

    doc.addCodeBlock([
        "; Selezione Banco per Pagina 2 ultra-semplificata e fulminea:",
        "Mapper_SelectRoomBank:",
        "    ld   a, (selected_game_mode)   ; 0 = Lost in the Cavern, 1 = Manic Miner",
        "    or   a",
        "    jr   nz, .load_bank1_classic   ; Se 1 -> Banco 1",
        ".load_bank3_lost:",
        "    ld   a, 3                      ; Se 0 -> Banco 3",
        "    jp   Mapper_SetBankPage2",
        ".load_bank1_classic:",
        "    ld   a, 1",
        "    jp   Mapper_SetBankPage2"
    ]);

    // -----------------------------------------------------------------------
    // PAGINA 3: Flusso di Gioco, Sequenza e Vittoria
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("SEQUENZA DI GIOCO, PORTALI E CONDIZIONE DI VITTORIA");

    doc.addHeading2("5. Il Ciclo di Vita delle 16 Stanze");
    doc.addParagraph(
        "Nel set di 16 caverne, il flusso da un livello al successivo e' governato dal portale di uscita. Ciascuna stanza definisce l'ID della stanza di destinazione (da 0 a 15). Quando Willy raccoglie l'ultimo item e tocca il portale lampeggiante:"
    );
    doc.addBullet("Caverne 00..14: Il portale incrementa current_room di 1 e ricarica la stanza successiva (con transizione visiva istantanea e rigenerazione dell'aria).");
    doc.addBullet("Caverna 15 (La 16a Caverna): Rappresenta il culmine dell'avventura. Il portale della stanza 15 non conduce a una stanza 16, ma attiva la routine di vittoria TriggerVictory!");

    doc.addHeading2("6. Schermata di Vittoria Personalizzata");
    doc.addParagraph(
        "All'ingresso nel portale della Stanza 15, l'engine puo' differenziare il messaggio finale e la melodia in base a selected_game_mode:"
    );
    doc.addBullet("Vittoria Manic Miner Classico: 'CONGRATULATIONS! WILLY HAS ESCAPED THE MINES!' (oppure l'approdo al meritato riposo).");
    doc.addBullet("Vittoria Lost in The Cavern: 'HEROIC MINER! YOU HAVE CONQUERED THE LOST CAVERNS! WILLY HAS FOUND THE SURFACE!'");

    doc.addHeading2("7. Gestione degli High Score Separati");
    doc.addParagraph(
        "Avendo due giochi distinti all'interno della stessa cartuccia, e' fondamentale che i punteggi record non si sovrascrivano:"
    );
    doc.addCodeBlock([
        "; Variabili RAM in vars.asm per High Score indipendenti:",
        "high_score_manic:       EQU player_score + 3 ; 3 byte BCD per record Manic Miner",
        "high_score_lost:        EQU high_score_manic + 3 ; 3 byte BCD per record Lost in the Cavern",
        "",
        "; All'avvio e al Game Over, visualizza e aggiorna il record corrispondente alla modalita' attiva."
    ]);

    doc.addCallout(
        "Nomenclatura nel Menu Iniziale",
        "Nel menu iniziale possiamo visualizzare a tua scelta: 'MODE: < LOST IN THE CAVERN >' oppure 'MODE: < LOST IN THE MINE >'. Entrambe le diciture sono suggestive e si adattano con eleganza alla griglia a 32 colonne.",
        "tip"
    );

    // -----------------------------------------------------------------------
    // PAGINA 4: Specifiche Tecniche e Creazione dei Nuovi Livelli
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("SPECIFICHE TECNICHE PER LA CREAZIONE DELLE 16 CAVERNE");

    doc.addHeading2("8. Struttura del File Stanza in 'rooms_lost/'");
    doc.addParagraph(
        "Ciascuna delle 16 nuove stanze sara' un file assembly autonomo posizionato nella cartella 'rooms_lost/' (es. 'Lost00_TheCrystalCavern.asm', 'Lost01_TheSunkenShaft.asm', ... fino a 'Lost15_TheAbyssalRift.asm'). Ciascun file compila esattamente a 1024 byte, suddivisi come segue:"
    );

    const specHeaders = ["Sezione Dati", "Bytes", "Descrizione e Note di Configurazione MSX"];
    const specRows = [
        ["Layout Griglia", "512 B", "16 righe x 32 colonne di attributi (Tile ID 0..7 combinato con colore Spectrum per conversione SCREEN 2)"],
        ["Nome Stanza", "32 B", "Stringa ASCII centrata visualizzata nella status line durante il gioco"],
        ["Definizione 8 Tile", "72 B", "8 tile grafici (8B bitmap + 1B colore MSX ciascuno): Sfondo, Pavimento, Sgretolabile, Muro, Nastro, Nasty1, Nasty2, Extra"],
        ["Spawn Willy", "7 B", "Coordinata Y (pixel), Coordinata X (pixel), Direzione iniziale (1=Sinistra, 2=Destra), Frame camminata"],
        ["Conveyor Data", "4 B", "Riga Y (0..15), Colonna X (0..31), Lunghezza nastro (tile), Direzione scorrimento (1=SX, 2=DX)"],
        ["Bordo & Apex", "2 B", "Border Color MSX (0..15) e Apex Pause (frame di sospensione controllata all'apice del salto)"],
        ["Items Collezionabili", "26 B", "Fino a 5 oggetti raccoglibili (5B per item: Y, X, Colore, Flag stato + terminatore $FF)"],
        ["Portale di Uscita", "37 B", "Coordinate portale, frame animazione e ID della stanza successiva (0..15)"],
        ["Grafica Item 8x8", "8 B", "Bitmap monocromatica 8x8 per la forma degli oggetti collezionabili della stanza"],
        ["Aria & Clock", "2 B", "Pixel iniziali riserva d'aria (tempo limite del livello) e divisore velocita' orologio"],
        ["Guardiani Orizzontali", "29 B", "Fino a 4 nemici di pattuglia orizzontale (7B per nemico: coordinate min/max, velocita', colore + terminatore $FF)"],
        ["Fisica Speciale", "5 B", "Air speed preset (curva parabola salto), consumo aria, flag guardiani verticali"],
        ["Grafica Extra", "32 B", "Elemento grafico opzionale o sprite ornamentale speciale"],
        ["Sprite Nemici", "256 B", "8 frame di animazione 16x16 pixel per i guardiani della stanza (32 byte per frame = 256 byte)"]
    ];
    doc.addTable(specHeaders, specRows, [110, 55, 350]);

    doc.addCallout(
        "Regola d'Oro di Compilazione",
        "La somma di tutte le 16 stanze incluse in 'inc/rooms_lost_bank3.asm' deve dare ESATTAMENTE 16.384 Byte (16 x 1024). Questo garantisce che il Banco 3 combaci al singolo byte con la memoria fisica della MegaROM.",
        "warn"
    );

    // -----------------------------------------------------------------------
    // PAGINA 5: Piano di Lavoro Operativo
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("PIANO DI LAVORO OPERATIVO STEP-BY-STEP");

    doc.addHeading2("9. Roadmap di Realizzazione in Fasi");
    doc.addParagraph(
        "Avendo definito con precisione l'architettura simmetrica a 16 stanze, il piano di sviluppo si snoda attraverso tappe logiche e sicure:"
    );

    const stepsHeaders = ["Step", "Nome Fase", "Descrizione Attivita'", "Verifica Tecnica"];
    const stepsRows = [
        [
            "Step 1",
            "Banco 3 & Driver Mapper",
            "Configurazione di Banco 3 in main.asm con include di 'inc/rooms_lost_bank3.asm'. Semplificazione di Mapper_SelectRoomBank per commutare Banco 1 o Banco 3 in base a selected_game_mode.",
            "Compilazione ROM 64KB con 0 errori; test di switch nel menu."
        ],
        [
            "Step 2",
            "Stanza Pilota (Room 00)",
            "Creazione della cartella 'rooms_lost/' e del primo livello 'Lost00_TheForgottenOutpost.asm'. Inserimento come placeholder iniziale nel Banco 3.",
            "Avviando 'Lost in The Cavern' dal menu, Willy appare nella nuova caverna con i suoi tile e guardiani dedicati."
        ],
        [
            "Step 3",
            "Produzione Livelli 01..07",
            "Creazione della prima meta' delle caverne (primi 8 livelli). Calibrazione progressiva di difficolta', pavimenti sgretolabili e nastri.",
            "Navigazione fluida tra le stanze tramite portali e tasti di debug Q/A."
        ],
        [
            "Step 4",
            "Produzione Livelli 08..15",
            "Creazione della seconda meta' delle caverne (livelli 8..15). Progettazione del gran finale con 'The Abyssal Rift' alla Stanza 15.",
            "Il Banco 3 raggiunge esattamente i 16.384 byte nominali."
        ],
        [
            "Step 5",
            "Vittoria & Polishing",
            "Collegamento del portale della Stanza 15 alla schermata di vittoria; separazione degli High Score in RAM; verifica finale su hardware reale ed emulatori.",
            "Playthrough completo di entrambe le modalita' da 16 stanze ciascuna."
        ]
    ];
    doc.addTable(stepsHeaders, stepsRows, [45, 115, 230, 125]);

    doc.addHeading2("10. Conclusioni");
    doc.addParagraph(
        "La tua scelta di adottare 16 stanze distinte per ciascuna modalita' e' impeccabile dal punto di vista ingegneristico: sfrutta la natura dell'hardware MSX ASCII-16 nel modo piu' naturale possibile, regalando ai giocatori due avventure complete, bilanciate e distinte in un'unica cartuccia da 64 KB."
    );
    doc.addParagraph(
        "Non appena desideri iniziare, procederemo con lo STEP 1 (impostazione del Banco 3 e del mapper a specchio) per poi passare alla progettazione grafica e logica della Stanza Pilota!"
    );

    // Salva il documento PDF
    const outputPath = path.join(__dirname, 'Piano_Strategico_Nuovi_Livelli_Lost_in_the_Mine.pdf');
    doc.buildPDF(outputPath);
}

generateStrategyDoc();
