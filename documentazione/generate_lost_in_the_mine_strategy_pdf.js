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
(MSX MANIC MINER - PIANO STRATEGICO SET LIVELLI "LOST IN THE MINE") Tj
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
(Architettura MegaROM Z80 / TMS9918A - Documento Strategico e Specifiche di Sviluppo) Tj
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
// GENERAZIONE DEL DOCUMENTO STRATEGICO
// ===========================================================================

function generateStrategyDoc() {
    const doc = new PDFBuilder();

    // -----------------------------------------------------------------------
    // PAGINA 1: Frontespizio e Executive Summary
    // -----------------------------------------------------------------------
    doc.addPage();

    // Banner Principale
    doc.drawRect(40, doc.cursorY - 60, 515, 62, [0.06, 0.12, 0.24], null);
    doc.drawRect(40, doc.cursorY - 63.5, 515, 3.5, [0.1, 0.58, 0.88], null);
    doc.drawText("MSX MANIC MINER - PIANO STRATEGICO DI IMPLEMENTAZIONE", 50, doc.cursorY - 22, '/F2', 12.5, [1, 1, 1]);
    doc.drawText("Progettazione e Integrazione del Set di Livelli Inediti \"Lost in the Mine\"", 50, doc.cursorY - 37, '/F1', 9.5, [0.75, 0.85, 0.98]);
    doc.drawText("Architettura Cartuccia Dual-Game | Motore Z80 & TMS9918A | Mapper ASCII-16", 50, doc.cursorY - 50, '/F2', 7.5, [0.2, 0.75, 0.95]);
    doc.cursorY -= 76;

    doc.addHeading2("1. Executive Summary & Visione del Progetto");
    doc.addParagraph(
        "Il progetto evolve Manic Miner per MSX1 in una cartuccia antologica \"2-in-1\". L'utente puo' selezionare direttamente dal menu iniziale tramite i tasti freccia Sinistra e Destra se vivere l'avventura originale (\"Manic Miner\") oppure immergersi in una serie inedita di caverne (\"Lost in the Mine\")."
    );
    doc.addParagraph(
        "L'obiettivo fondamentale e' mantenere inalterato e riutilizzare al 100% il robusto motore di gioco Z80 sviluppato (fisica, collisioni pixel-perfect a 25/50 FPS, routine di rendering VDP SCREEN 2 su TMS9918A, gestione audio PSG AY-3-8910 e tabelle di supporto), senza duplicare logica di calcolo ne' appesantire il game loop."
    );

    doc.addCallout(
        "Principio Guida di Architettura",
        "Disaccoppiare totalmente i dati dei livelli dal motore di esecuzione: l'engine deve rimanere puro e agnostico rispetto a 'quale' caverna stia renderizzando. La selezione nel menu determina esclusivamente i puntatori base ai banchi ROM e alle tabelle delle stanze.",
        "tip"
    );

    doc.addHeading2("2. Analisi della Situazione Attuale della Cartuccia ROM");
    doc.addParagraph(
        "Attualmente il progetto e' configurato come MegaROM da 64 KB (4 banchi da 16 KB) mappata con lo standard industriale ASCII-16. L'analisi della mappa memoria evidenzia una straordinaria opportunita' di espansione a costo zero:"
    );

    const memTableHeaders = ["Banco", "Indirizzo Pagina", "Dimensione", "Contenuto Attuale", "Stato Occupazione"];
    const memTableRows = [
        ["Banco 0", "Pag. 1: $4000..$7FFF", "16 KB (Fisso)", "Header ROM, Driver Mapper, Engine Z80, Physics, VDP, Sprites Willy, Audio, Menu", "Occupati ~12.5 KB (3.7 KB Liberi)"],
        ["Banco 1", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "Manic Miner: Stanze 00..15 (16 caverne x 1024 byte esatti)", "16.384 Byte (100% Saturo)"],
        ["Banco 2", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "Manic Miner: Stanze 16..19 (4 KB) + Dati Paesaggio The Final Barrier (2 KB)", "Occupati 6.144 B (10.240 B Liberi!)"],
        ["Banco 3", "Pag. 2: $8000..$BFFF", "16 KB (Swappabile)", "Banco di riserva (filler di zeri per completare i 64 KB nominali)", "16.384 Byte (100% LIBERO!)"]
    ];
    doc.addTable(memTableHeaders, memTableRows, [60, 110, 85, 175, 85]);

    doc.addParagraph(
        "Dalla tabella sopra emerge chiaramente che nell'attuale formato da 64 KB esistono gia' 26.624 Byte completamente liberi (16 KB in Banco 3 + 10.2 KB in Banco 2), sufficienti ad alloggiare fino a 26 stanze complete da 1024 byte senza modificare la dimensione della ROM!"
    );

    // -----------------------------------------------------------------------
    // PAGINA 2: Confronto Hardware (64KB vs 128KB)
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("ANALISI STRATEGICA: 64 KB COMPACT VS 128 KB EXPANDED");

    doc.addHeading2("3. Valutazione e Scelta dell'Architettura Hardware");
    doc.addParagraph(
        "Per supportare il nuovo set \"Lost in the Mine\" emergono due percorsi architetturali ben distinti. Entrambi sono solidi, ma presentano caratteristiche differenti in termini di eleganza del codice e flessibilita' futura:"
    );

    doc.addHeading3("Opzione A: Cartuccia Standard 64 KB (Zero Modifiche Hardware)");
    doc.addBullet("Sfrutta il Banco 3 per alloggiare le Stanze 00..15 di Lost in the Mine (16 stanze x 1024 byte = 16.384 byte esatti).");
    doc.addBullet("Sfrutta lo spazio libero di Banco 2 ($9800..$A7FF) per alloggiare le Stanze 16..19 di Lost in the Mine (4 stanze x 1024 byte = 4.096 byte).");
    doc.addBullet("Pro: Mantiene la ROM esattamente a 64 KB (65.536 byte). Compatibilita' totale con vecchie flashcard MSX da 64KB e cartucce fisiche a bassa capacita'.");
    doc.addBullet("Contro: Nel Banco 2 coesistono stanze di entrambe le modalita' e la grafica del paesaggio. Le stanze 16..19 di Lost in the Mine partono da offset $9800 anziche' $8000, richiedendo una tabella puntatori leggermente asimmetrica.");

    doc.addHeading3("Opzione B: Cartuccia Estesa 128 KB MegaROM (Consigliata per Eccellenza Tecnica)");
    doc.addBullet("Lo standard ASCII-16 supporta nativamente fino a 8 banchi da 16 KB (128 KB), 16 banchi (256 KB) o piu'. Gli emulatori (OpenMSX, Emulicious, WebMSX) riconoscono automaticamente la dimensione del file .rom.");
    doc.addBullet("Banco 0: Engine Z80 invariato, Banco 1: MM Stanze 00..15, Banco 2: MM Stanze 16..19 + Landscape.");
    doc.addBullet("Banco 3: Lost in the Mine Stanze 00..15 (16 stanze pulite da $8000 a $BFFF).");
    doc.addBullet("Banco 4: Lost in the Mine Stanze 16..19 (4 KB a $8000..$8FFF) + Spazio per nuove grafiche/landscape speciali dedicati.");
    doc.addBullet("Banchi 5, 6, 7: Riserva per future espansioni, musiche aggiuntive o scene animate.");
    doc.addBullet("Pro: Massima pulizia e simmetria. Nessuna frammentazione degli offset. Ogni set di 16 stanze mappa linearmente da $8000 a $BFFF con step costante di $0400.");

    doc.addCallout(
        "Raccomandazione Architetturale",
        "Si suggerisce di partire strutturando le prime 16 stanze di 'Lost in the Mine' interamente nel BANCO 3 (16 KB). In questo modo, l'implementazione funziona istantaneamente sia nel modello a 64 KB sia nell'eventuale passaggio a 128 KB, rimandando la scelta finale senza alcun impatto negativo sul codice.",
        "tip"
    );

    doc.addHeading2("4. Astrazione dell'Engine a Runtime (Zero Overhead)");
    doc.addParagraph(
        "Per commutare le modalita' in modo invisibile alle performance di gioco, si adotta il pattern 'Pointer Indirection'. L'engine dispone di puntatori dinamici in RAM che vengono inizializzati al boot o alla pressione di Enter:"
    );

    doc.addCodeBlock([
        "; Tabelle dedicate per ciascuna modalita' di gioco (in Banco 0)",
        "RoomsListTable_ManicMiner:     dw CentralCavernLayout, TheColdRoomLayout, ...",
        "RoomsBankTable_ManicMiner:     db 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2",
        "",
        "RoomsListTable_LostInTheMine:  dw Lost00_CrystalMineLayout, Lost01_DarkShaftLayout, ...",
        "RoomsBankTable_LostInTheMine:  db 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, ...",
        "",
        "; All'avvio della partita (ResetFullGameState):",
        "    ld   a, (selected_game_mode)",
        "    or   a",
        "    jr   nz, .setup_manic_miner",
        ".setup_lost_mine:",
        "    ld   hl, RoomsListTable_LostInTheMine",
        "    ld   de, RoomsBankTable_LostInTheMine",
        "    jr   .store_pointers",
        ".setup_manic_miner:",
        "    ld   hl, RoomsListTable_ManicMiner",
        "    ld   de, RoomsBankTable_ManicMiner",
        ".store_pointers:",
        "    ld   (active_rooms_list_ptr), hl",
        "    ld   (active_rooms_bank_ptr), de"
    ]);

    // -----------------------------------------------------------------------
    // PAGINA 3: Anatomia Tecnica della Stanza (1024 Byte)
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("ANATOMIA TECNICA DELLA STANZA (STANDARD 1024 BYTE)");

    doc.addHeading2("5. Struttura del File Stanza per 'Lost in the Mine'");
    doc.addParagraph(
        "Ciascun livello del nuovo set dovra' rispettare la rigorosa specifica di 1024 byte adottata da Manic Miner. Questa conformita' garantisce che collisioni, animazioni, guardiani e rendering funzionino immediatamente senza ritocchi all'engine:"
    );

    const roomStructHeaders = ["Offset Byte", "Lunghezza", "Componente", "Funzione e Specifiche MSX"];
    const roomStructRows = [
        ["0..511", "512 Byte", "Layout Griglia 16x32", "Matrice attributi video (Tile ID 0..7 e Colori Spectrum convertiti per TMS9918A)"],
        ["512..543", "32 Byte", "Nome della Caverna", "Stringa ASCII di 32 caratteri centrata mostrata nella status bar a fondo schermo"],
        ["544..615", "72 Byte", "Tabelle 8 Tile Grafici", "8 tile (8B bitmap + 1B colore ciascuno): Bg, Floor, Crumbling, Wall, Conveyor, Nasty 1, Nasty 2, Extra"],
        ["616..622", "7 Byte", "Spawn Willy", "Y iniziale (pixel), X iniziale (pixel), direzione (1=SX, 2=DX), frame iniziale camminata"],
        ["623..626", "4 Byte", "Configurazione Nastro", "Coordinate Conveyor: Riga Y (0..15), Colonna X (0..31), Lunghezza (tile), Direzione"],
        ["627", "1 Byte", "Border Color", "Colore MSX assegnato al bordo dello schermo (0..15) per la specifica caverna"],
        ["628", "1 Byte", "Apex Pause", "Pausa all'apice del salto verticale (frame di sospensione per il controllo a mezz'aria)"],
        ["629..654", "26 Byte", "Items Collezionabili", "Fino a 5 oggetti raccoglibili (5B ciascuno: Y, X, Colore, Flag stato + $FF terminatore)"],
        ["655..691", "37 Byte", "Portale di Uscita", "Coordinate portale lampeggiante, pattern grafico e ID stanza di destinazione"],
        ["692..699", "8 Byte", "Grafica Bitmap Item", "Matrice 8x8 pixel in bianco/nero per la forma degli oggetti collezionabili della stanza"],
        ["700", "1 Byte", "Riserva Aria Iniziale", "Numero di pixel della barra dell'ossigeno all'avvio del livello (tempo limite)"],
        ["701", "1 Byte", "Game Clock Speed", "Divisore temporale per la velocita' di scorrimento dell'orologio di gioco"],
        ["702..730", "29 Byte", "Guardiani Orizzontali", "Fino a 4 nemici di pattuglia (7B ciascuno: pos min/max, velocita', direzione, colore + $FF)"],
        ["731..735", "5 Byte", "Parametri Speciali", "Air speed preset (ampiezza parabola salto), Air deplete rate, flag guardiani verticali"],
        ["736..767", "32 Byte", "Grafica Extra Stanza", "Elemento grafico secondario o sprite ornamentale speciale per la caverna"],
        ["768..1023", "256 Byte", "Sprite Nemici (8 frame)", "Grafica dei guardiani: 8 frame da 16x16 pixel (32 byte per frame = 256 byte totali)"]
    ];
    doc.addTable(roomStructHeaders, roomStructRows, [55, 60, 120, 280]);

    doc.addCallout(
        "Vincolo di Dimensione Ferreo",
        "Ogni file di stanza in 'rooms_lost/' DEVE compilare esattamente a 1024 byte. Se un file fosse anche solo di 1 byte piu' lungo o piu' corto, l'allineamento delle stanze successive e i calcoli di indirizzamento dell'engine verrebbero irrimediabilmente corrotti.",
        "warn"
    );

    // -----------------------------------------------------------------------
    // PAGINA 4: Filosofia di Design e Temi Caverne
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("LEVEL DESIGN & AMBIENTAZIONI PER \"LOST IN THE MINE\"");

    doc.addHeading2("6. Temi Narrativi e Nuove Atmosfere");
    doc.addParagraph(
        "Mentre 'Manic Miner' e' caratterizzato da ambientazioni surreali e umoristiche tipicamente britanniche degli anni '80 (Amoebatrons, Mutant Telephones, Eugene's Lair), 'Lost in the Mine' puo' offrire un'identita' piu' misteriosa, sotterranea e suggestiva, pur mantenendo intatta la giocabilita' classica:"
    );

    const levelsTableHeaders = ["ID Stanza", "Nome Proposto", "Palette Suggerita", "Nemici Caratteristici / Meccanica Chiave"];
    const levelsTableRows = [
        ["Room 00", "The Forgotten Outpost", "Verde Muschio / Cyan", "Pipistrelli robotici. Livello introduttivo con salti di precisione e nastri base."],
        ["Room 01", "Crystal Grotto", "Magenta / Bianco Brillante", "Riflessi di cristallo. Stalattiti come Nasty tiles e piattaforme sgretolabili."],
        ["Room 02", "Deep Magma Chamber", "Rosso Scuro / Giallo Caldo", "Fiumi di lava sul fondo. Guardiani di fuoco rapidi e riserva d'aria ridotta."],
        ["Room 03", "The Flooded Gallery", "Blu Scuro / Cyan", "Piattaforme galleggianti su acqua radioattiva. Cadute proibite (> 40 pixel)."],
        ["Room 04", "Ancient Dwarven Forge", "Arancio / Grigio Pietra", "Magli e incudini pneumatiche. Percorso intricato con nastri contrapposti."],
        ["Room 05", "The Fungus Labyrinth", "Verde Acido / Giallo", "Funghi giganti allucinogeni. Pattern di rimbalzo ritmati e nemici verticali."],
        ["Room 06", "Crumbling Aqueduct", "Azzurro / Bianco", "Elevata concentrazione di pavimenti sgretolabili a caduta progressiva."],
        ["Room 07", "The Clockwork Core", "Oro / Ottone Scuro", "Ingranaggi semoventi. Richiede tempismo al singolo pixel su nastri veloci."],
        ["Room 08", "Echoing Catacombs", "Viola Cupo / Nero", "Fantasmi guardiani lenti ma con percorsi sovrapposti e salti ciechi."],
        ["Room 09", "The Lost Laboratory", "Verde Fosforo / Grigio", "Scintille elettriche, tubi al neon e terminali dismessi come ostacoli Nasty."],
        ["Room 10", "Toxic Steam Vents", "Giallo Zolfo / Verde", "Geyser di vapore a tempo. Willy deve muoversi a ritmo sincronizzato."],
        ["Room 11", "The Subterranean Vault", "Oro Lucido / Rosso", "Cassette di sicurezza antiche, chiavi d'oro e guardiani meccanizzati."],
        ["Room 12", "Chasm of Despair", "Nero / Cyan Ghiaccio", "Un immenso baratro centrale attraversabile solo tramite salti perfetti."],
        ["Room 13", "The Emerald Cavern", "Verde Smeraldo / Bianco", "Ricca di item da raccogliere, ma disseminata di trappole a spuntoni aguzzi."],
        ["Room 14", "Forgotten Train Station", "Grigio Ferro / Rosso", "Vagoncini da miniera su rotaie fungono da piattaforme e guardiani veloci."],
        ["Room 15", "The Abyssal Rift", "Blu Profondo / Viola", "Ultima stanza del Banco 3: prova di maestria su tutte le meccaniche di gioco."]
    ];
    doc.addTable(levelsTableHeaders, levelsTableRows, [50, 130, 110, 225]);

    doc.addHeading2("7. Curva di Difficolta' e Calibrazione dell'Aria");
    doc.addParagraph(
        "Uno dei segreti del successo di Manic Miner e' l'assoluta equita' della fisica: ogni morte e' causata da un errore del giocatore, mai dall'imprecisione del motore. Per 'Lost in the Mine' si consiglia:"
    );
    doc.addBullet("Primi 4 Livelli (00..03): Difficolta' accessibile, consentono al giocatore di prendere confidenza con i nuovi layout senza frustrazione.");
    doc.addBullet("Livelli Intermedi (04..11): Puzzle platforming complesso: l'ordine di raccolta degli item diventa cruciale per non rimanere bloccati o senza aria.");
    doc.addBullet("Livelli Avanzati (12..15+): Sfida per veterani: salti millimetrici all'apice della parabola, discese controllate con crumbling floor e guardiani serrati.");

    // -----------------------------------------------------------------------
    // PAGINA 5: Pipeline di Sviluppo, Tooling e Workflow
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("TOOLING, PIPELINE DI SVILUPPO & WORKFLOW");

    doc.addHeading2("8. Organizzazione dei File e Directory di Progetto");
    doc.addParagraph(
        "Per garantire la massima pulizia del repository e non toccare ne' rischiare di alterare i file storici di Manic Miner, si propone la seguente struttura a cartelle modulare:"
    );

    doc.addCodeBlock([
        "MSXManicMiner/",
        "  |-- src/main.asm              ; Entry point cartuccia, mappe e include banchi",
        "  |-- inc/                      ; Engine Z80, vdp, audio, player, physics",
        "  |    |-- resources.asm        ; Puntatori tabelle stanze Manic Miner & Lost in the Mine",
        "  |    |-- rooms_bank1.asm      ; Include stanze 00..15 originali (Banco 1)",
        "  |    |-- rooms_bank2.asm      ; Include stanze 16..19 originali + Landscape (Banco 2)",
        "  |    `-- rooms_lost_bank3.asm ; NUOVO: Include stanze 00..15 di Lost in the Mine (Banco 3)",
        "  |-- rooms/                    ; File .asm delle 20 stanze storiche di Manic Miner",
        "  |-- rooms_lost/               ; NUOVA CARTELLA: File .asm del nuovo set",
        "  |    |-- Lost00_ForgottenOutpost.asm",
        "  |    |-- Lost01_CrystalGrotto.asm",
        "  |    `-- ...",
        "  `-- tools/                    ; Script di supporto e validazione automatica",
        "       `-- validate_rooms.js    ; Controlla che ogni stanza sia esattamente di 1024B"
    ]);

    doc.addHeading2("9. Strumenti Consigliati per la Creazione delle Caverne");
    doc.addParagraph(
        "La creazione manuale in assembly di una matrice di 512 byte piu' gli sprite e' lunga e incline a errori. Si raccomanda di utilizzare un flusso semi-automatico:"
    );
    doc.addBullet("Editor Visuali Moderni (Manic Miner Room Editors): Esistono editor comunitari (es. Manic Miner Community Editor o Tiled con tileset 8x8) da cui esportare i dati binari o testo.");
    doc.addBullet("Convertitore Node.js / Python Dedicato: Uno script 'tools/convert_room.js' in grado di leggere un file di testo/JSON o immagine PNG 256x128 pixel e generare automaticamente il file assembly conforme a 1024 byte.");
    doc.addBullet("Script di Validazione Automatica: Un test di pre-compilazione che verifichi: lunghezza = 1024B, posizione Willy libera da collisioni iniziali, terminatore $FF presente negli item e nei guardiani.");

    doc.addHeading2("10. Testing Isolato e Debug delle Nuove Stanze");
    doc.addParagraph(
        "L'engine include gia' potenti funzionalita' di debug configurate nei sorgenti che renderanno il collaudo dei nuovi livelli rapido e piacevole:"
    );
    doc.addBullet("Tasti Skip Room (Q e A): Consentono di passare istantaneamente alla stanza successiva o precedente per testare il flusso dei livelli in tempo reale.");
    doc.addBullet("Teletrasporto Warp (Tasto W): Permette di saltare a qualsiasi livello digitando il codice a 2 cifre.");
    doc.addBullet("Bande Raster di Collisione (settings.asm): Evidenziano sul bordo dello schermo l'esatto frame in cui avviene una collisione con nemici o rampe.");

    // -----------------------------------------------------------------------
    // PAGINA 6: Roadmap Operativa in Fasi
    // -----------------------------------------------------------------------
    doc.addPage();
    doc.addTitle("ROADMAP STRATEGICA DI IMPLEMENTAZIONE IN 5 FASI");

    doc.addHeading2("11. Tabella di Marcia Operativa");
    doc.addParagraph(
        "Per procedere con metodo scientifico e sicurezza totale, lo sviluppo del nuovo set di livelli verra' articolato nelle seguenti fasi sequenziali:"
    );

    const roadmapHeaders = ["Fase", "Obiettivo Principale", "Azioni Chiave", "Criterio di Successo (DoD)"];
    const roadmapRows = [
        [
            "Fase 1",
            "Architettura Tabelle & Banco 3",
            "Configurare Banco 3 in main.asm con include dedicato; introdurre tabelle RoomsListTable_Lost e RoomsBankTable_Lost; collegare selected_game_mode al selettore puntatori.",
            "Compilazione con 0 errori; entrambe le opzioni del menu caricano regolarmente senza alterare il codice originale."
        ],
        [
            "Fase 2",
            "Stanza Pilota (Room 00)",
            "Creare 'rooms_lost/Lost00_ForgottenOutpost.asm' (1024B) con tile e nemici personalizzati; associarla come prima stanza di Lost in the Mine.",
            "Selezionando 'Lost in the Mine' nel menu, il gioco avvia la nuova caverna; fisica, items e portale funzionano al 100%."
        ],
        [
            "Fase 3",
            "Produzione Caverne 01..07",
            "Sviluppo progressivo della prima tranche di caverne (primo terzo di gioco); calibrazione curva di difficolta' e consumo aria.",
            "I livelli si susseguono regolarmente attraverso i portali; test con tasti Q/A per verifica immediata."
        ],
        [
            "Fase 4",
            "Produzione Caverne 08..15",
            "Completamento delle 16 stanze del Banco 3; introduzione di guardiani avanzati (movimento orizzontale e verticale combinato).",
            "Il Banco 3 raggiunge esattamente 16.384 byte; playthrough completo delle 16 nuove caverne."
        ],
        [
            "Fase 5",
            "Polishing & Differenziazione Finale",
            "High score separato in RAM (high_score_lost); schermata di vittoria dedicata; eventuale estensione a 20 caverne o banchi superiori.",
            "Cartuccia completa rifinita a regola d'arte, pronta per la pubblicazione su community MSX (MSXDev, MSX Resource Center)."
        ]
    ];
    doc.addTable(roadmapHeaders, roadmapRows, [55, 115, 210, 135]);

    doc.addCallout(
        "Stato Attuale del Codice: Conforme e Pronto",
        "Come richiesto, il codice sorgente attuale NON e' stato modificato in questa sessione. La variabile 'selected_game_mode' e la selezione con frecce gia' funzionano e sono pronte per accogliere l'attivazione della Fase 1 non appena darai il via libera.",
        "tip"
    );

    doc.addHeading2("12. Conclusioni e Prossimi Passi");
    doc.addParagraph(
        "La creazione di 'Lost in the Mine' rappresenta un'evoluzione straordinaria per questo progetto MSX: trasformare un fedele porting storico in una pubblicazione originale con contenuti esclusivi, sfruttando al massimo le potenzialita' grafiche e audio del TMS9918A e del PSG."
    );
    doc.addParagraph(
        "Quando desideri procedere, possiamo iniziare direttamente con la FASE 1 (predisposizione delle tabelle dinamiche e del Banco 3) per poi creare insieme la prima stanza pilota."
    );

    // Salva il documento PDF
    const outputPath = path.join(__dirname, 'Piano_Strategico_Nuovi_Livelli_Lost_in_the_Mine.pdf');
    doc.buildPDF(outputPath);
}

generateStrategyDoc();
