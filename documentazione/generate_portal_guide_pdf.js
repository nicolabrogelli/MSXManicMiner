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
(MANIC MINER MSX - GUIDA ALLA CONFIGURAZIONE E POSIZIONAMENTO DEL PORTALE) Tj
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
(Architettura Z80 / TMS9918A Screen 2 - Documentazione Tecnica Motore Manic Miner MSX) Tj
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
            } else if (trimmed.startsWith('call') || trimmed.startsWith('ld') || trimmed.startsWith('cp') || trimmed.startsWith('jr') || trimmed.startsWith('jp') || trimmed.startsWith('ret') || trimmed.startsWith('out') || trimmed.startsWith('sub') || trimmed.startsWith('add') || trimmed.startsWith('inc') || trimmed.startsWith('dec')) {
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
                const font = (c === 0 || c === 2) ? '/F2' : '/F1';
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
// PAGINA 1: FRONTESPIZIO & RUOLO DEL PORTALE NELL'ARCHITETTURA MSX
// =========================================================================
doc.addPage();

// Hero Header Banner
doc.drawRect(40, 696, 515, 104, [0.06, 0.13, 0.26], [0.08, 0.58, 0.86], 1.8);
doc.drawRect(40, 696, 515, 4.5, [0.08, 0.65, 0.92], null);
doc.drawText("MANIC MINER MSX - GUIDA TECNICA E OPERATIVA", 58, 772, '/F2', 17, [1, 1, 1]);
doc.drawText("Configurazione e Posizionamento del Portale nella Caverna", 58, 751, '/F2', 10.5, [0.2, 0.82, 1.0]);
doc.drawText("Struttura a 37 Byte (Offset 655), Coordinate Griglia, Rendering TMS9918A Screen 2 e Logica Z80", 58, 733, '/F1', 7.8, [0.85, 0.90, 0.96]);
doc.drawText("Piattaforma target: MSX1 (Z80 @ 3.58 MHz, VDP TMS9918A / V9938, MegaROM ASCII-16)", 58, 717, '/F1', 7.2, [0.65, 0.78, 0.92]);

doc.cursorY = 682;

doc.addTitle("1. Il Portale nel Motore di Gioco: Ruolo e Significato Architetturale");
doc.addParagraph("Nel videogioco Manic Miner, il Portale (Portal o Exit Door) costituisce il culmine e l'obiettivo fondamentale di ciascuna delle 20 Caverne storiche (e dei nuovi livelli dell'espansione Lost in the Mine). Il portale e' un elemento interattivo bidimensionale da 16x16 pixel (equivalente a 2x2 blocchi da 8x8) che funge da soglia di uscita verso la caverna successiva o verso la sequenza conclusiva di vittoria.");

doc.addHeading2("1.1 Il Ciclo di Funzionamento: Dalla Raccolta degli Oggetti alla Vittoria");
doc.addParagraph("Il comportamento logico e visivo del portale e' governato da una rigorosa macchina a stati finiti implementata in assembly Z80:");
doc.addBullet("Stato Inattivo / Spento: All'inizio della stanza, il portale e' visibile a schermo ma graficamente statico. Se Miner Willy entra in collisione con esso prima di aver completato gli obiettivi, la routine CheckPortalTransition restituisce Carry = 0 e non si verifica alcun effetto.");
doc.addBullet("Apertura del Portale: Nel momento esatto in cui Miner Willy raccoglie l'ultimo item presente nella caverna, il flag di sistema game_objective_completed viene impostato a 1 da Items_CollectItem (in inc/items.asm).");
doc.addBullet("Animazione FLASH Sincronizzata: Quando game_objective_completed e' attivo, la routine Gfx_AnimatePortal (eseguita a ogni frame) inverte ciclicamente Ink e Paper dei colori del portale a una frequenza hardware identica allo ZX Spectrum (ogni 16 frame VDP, ovvero ~320 ms a 50 Hz), segnalando visivamente che la via d'uscita e' aperta.");
doc.addBullet("Rilevamento Collisione Hitbox: Se Willy tocca il portale mentre e' attivo, CheckPortalTransition rileva la sovrapposizione geometrica (|DeltaX| < 12 e |DeltaY| < 14 pixel) e scatena TriggerPortalTransition.");
doc.addBullet("Countdown dell'Aria e Avanzamento: L'audio di gioco viene interrotto, l'ossigeno rimanente nella barra dell'aria viene convertito in punti con un rapido countdown sonoro a colpi di beep, viene incrementato il numero della stanza, commutato il banco MegaROM e caricata la nuova caverna.");

doc.addHeading2("1.2 Tabella degli Stati Operativi del Portale");
const stateHeaders = ["Stato Motore", "Condizione di Ingresso", "Aspetto Visivo a Schermo", "Comportamento Fisico Z80"];
const stateWidths = [85, 125, 135, 170];
const stateRows = [
    ["1. Inattivo", "Avvio stanza, item non raccolti", "Colori normali statici da byte 0", "Nessuna collisione: Willy puo' attraversarlo."],
    ["2. Attivo / Aperto", "game_objective_completed = 1", "Lampeggio FLASH (inversione nibble)", "Hitbox attiva: contatto provoca cambio stanza."],
    ["3. Transizione", "Willy tocca il portale attivo", "Willy bloccato, portale lampeggiante", "Audio mutato, Air_DepleteCountdown converte aria in punti."],
    ["4. Caricamento", "Fine scarico aria (Air = 0)", "Schermo oscurato / ridisegnato", "Mapper commuta banco MegaROM, caricata caverna successiva."]
];
doc.addTable(stateHeaders, stateRows, stateWidths);

doc.addHeading2("1.3 Collocazione Deterministica nella Stanza a 1024 Byte (OFFSET_PORTAL = 655)");
doc.addParagraph("Ogni caverna di Manic Miner risiede in un blocco monolitico di esattamente 1024 byte (1 KB). All'interno di questa struttura, i dati del portale occupano una regione riservata di 37 byte situata all'offset fisso 655 ($028F):");

const portalOffsetHeaders = ["Offset (Dec)", "Offset (Hex)", "Dimensione", "Campo Funzionale", "Ruolo nel Motore MSX"];
const portalOffsetWidths = [70, 70, 60, 140, 175];
const portalOffsetRows = [
    ["655", "$028F", "1 Byte", "Portal Attribute", "Colore Spectrum (Flash, Bright, Paper, Ink)"],
    ["656..687", "$0290..$02AF", "32 Byte", "Portal Graphic Bitmap", "Matrice bitmap 16x16 pixel (2 colonne x 16 linee)"],
    ["688..689", "$02B0..$02B1", "2 Byte (Word)", "Portal AttrAddress", "Indirizzo buffer Spectrum 23552 -> Determina (Row, Col)"],
    ["690..691", "$02B2..$02B3", "2 Byte (Word)", "Portal ScreenAddress", "Indirizzo video buffer Spectrum 24576 (retrocompatibilita')"]
];
doc.addTable(portalOffsetHeaders, portalOffsetRows, portalOffsetWidths);

doc.addCallout("COMPATIBILITA' BINARIA TOTALE",
    "La struttura a 37 byte garantisce la perfetta compatibilita' con i file originali dello ZX Spectrum di Matthew Smith. Il porting MSX legge direttamente AttrAddress (offset 655+33) per derivare le coordinate di riga e colonna della caverna e sintetizzare al volo gli indirizzi VRAM di Screen 2 (Pattern Generator Table a $0000 e Pattern Color Table a $2000).",
    "tip"
);

// =========================================================================
// PAGINA 2: ANATOMIA DEI 37 BYTE: DALLO SPECTRUM AL CHIP TMS9918A
// =========================================================================
doc.addPage();

doc.addTitle("2. Anatomia dei 37 Byte: Dal Byte Spectrum all'Hardware MSX");
doc.addParagraph("Per comprendere a fondo come configurare un portale, e' necessario esaminare nel dettaglio ciascuno dei 37 byte memorizzati all'offset 655 della stanza e scoprire come lo Z80 li traduce nelle strutture video del chip TMS9918A.");

doc.addHeading2("2.1 Byte 0 (Offset 655): Attributo Colore Spectrum e Conversione MSX");
doc.addParagraph("Il primo byte specifica l'attributo cromatico originale dello ZX Spectrum, codificato a 8 bit:");
doc.addBullet("Bit 7 (FLASH): Se impostato a 1, indica il lampeggio (normalmente 0 per i portali, poiche' il lampeggio viene attivato dinamicamente a gioco inoltrato).");
doc.addBullet("Bit 6 (BRIGHT): Livello di luminosita' (0 = Normale, 1 = Luminoso).");
doc.addBullet("Bits 5..3 (PAPER): Colore di sfondo dello Spectrum (0..7: 0=Nero, 1=Blu, 2=Rosso, 3=Magenta, 4=Verde, 5=Ciano, 6=Giallo, 7=Bianco).");
doc.addBullet("Bits 2..0 (INK): Colore di primo piano dei pixel attivi (0..7).");

doc.addParagraph("Conversione Hardware MSX (VDP_SpectrumAttrToMSXColor): Il chip grafico MSX TMS9918A in SCREEN 2 gestisce il colore per ciascuna linea di scansione con un byte dove il nibble alto (bit 7..4) e' l'Ink e il nibble basso (bit 3..0) e' il Paper, mappati sulla palette fissa MSX a 16 colori:");

const colorMapHeaders = ["Codice Spectrum", "Colore Standard (Bright 0)", "Colore Bright (Bright 1)", "Equivalente Palette MSX TMS9918A"];
const colorMapWidths = [85, 125, 125, 180];
const colorMapRows = [
    ["0 (Black)", "Nero standard", "Nero standard", "1 (MSX_BLACK: #000000)"],
    ["1 (Blue)", "Blu scuro", "Blu brillante", "4 (MSX_DARK_BLUE) / 5 (MSX_LIGHT_BLUE)"],
    ["2 (Red)", "Rosso cupo", "Rosso chiaro", "6 (MSX_DARK_RED) / 8 (MSX_MEDIUM_RED)"],
    ["3 (Magenta)", "Magenta", "Magenta brillante", "13 (MSX_MAGENTA)"],
    ["4 (Green)", "Verde scuro", "Verde brillante", "2 (MSX_MEDIUM_GREEN) / 3 (MSX_LIGHT_GREEN)"],
    ["5 (Cyan)", "Ciano", "Ciano brillante", "7 (MSX_CYAN) / 11 (MSX_LIGHT_YELLOW)"],
    ["6 (Yellow)", "Giallo scuro", "Giallo brillante", "10 (MSX_DARK_YELLOW) / 11 (MSX_LIGHT_YELLOW)"],
    ["7 (White)", "Grigio chiaro", "Bianco assoluto", "14 (MSX_GRAY) / 15 (MSX_WHITE)"]
];
doc.addTable(colorMapHeaders, colorMapRows, colorMapWidths);

doc.addHeading2("2.2 Byte 1..32 (Offset 656..687): Matrice Bitmap 16x16 Interleaved");
doc.addParagraph("Il portale misura esattamente 16 pixel in larghezza per 16 pixel in altezza. Questa area corrisponde a un blocco 2x2 celle da 8x8 pixel. La memoria grafica e' memorizzata a coppie di byte per ciascuna riga di scansione orizzontale (Interleaved Scanline):");
doc.addBullet("Righe 0..7 (Metà Superiore - Row): 16 byte complessivi. Per ciascuna linea di scansione c (0..7), il byte 2*c rappresenta la colonna sinistra (Col) e il byte 2*c + 1 rappresenta la colonna destra (Col + 1).");
doc.addBullet("Righe 8..15 (Metà Inferiore - Row + 1): Altri 16 byte complessivi (da offset 16 a 31). Organizzati nello stesso modo: per ciascuna linea c (0..7), il byte 16 + 2*c e' la colonna sinistra e il byte 16 + 2*c + 1 e' la colonna destra.");

const cellLayoutHeaders = ["Cella 8x8", "Coordinate Griglia", "Linee di Scansione", "Sequenza Byte di Bitmap (Offset da 656)"];
const cellLayoutWidths = [95, 95, 105, 220];
const cellLayoutRows = [
    ["Alto a Sinistra", "(Row, Col)", "Scanline 0..7", "Byte 0, 2, 4, 6, 8, 10, 12, 14 (Passo 2)"],
    ["Alto a Destra", "(Row, Col + 1)", "Scanline 0..7", "Byte 1, 3, 5, 7, 9, 11, 13, 15 (Passo 2)"],
    ["Basso a Sinistra", "(Row + 1, Col)", "Scanline 8..15", "Byte 16, 18, 20, 22, 24, 26, 28, 30 (Passo 2)"],
    ["Basso a Destra", "(Row + 1, Col + 1)", "Scanline 8..15", "Byte 17, 19, 21, 23, 25, 27, 29, 31 (Passo 2)"]
];
doc.addTable(cellLayoutHeaders, cellLayoutRows, cellLayoutWidths);

doc.addCallout("FORMULA GENERALE DI INDICIZZAZIONE GRAFICA",
    "Dato un pixel appartenente al portale con riga relativa DeltaRow (0 o 1), colonna relativa DeltaCol (0 o 1) e scanline locale c (0..7), l'offset esatto nei dati della stanza e':\nOffset = OFFSET_PORTAL + 1 + (DeltaRow * 16) + (c * 2) + DeltaCol\nQuesta formula e' implementata direttamente in inc/vdp.asm alle etichette .chk_portal e .c8_portal_loop.",
    "info"
);

doc.addHeading2("2.3 Byte 33..36: Indirizzi di Posizionamento (AttrAddress e ScreenAddress)");
doc.addParagraph("Gli ultimi 4 byte definiscono le coordinate fisiche del portale all'interno della caverna:");
doc.addBullet("Byte 33..34 (AttrAddress - Little Endian): Rappresenta l'indirizzo nel buffer attributi Spectrum a 23552 ($5C00). La formula e': AttrAddr = 23552 + (Row * 32) + Col. Lo Z80 all'avvio della caverna sottrae 23552 da questo valore per estrarre istantaneamente portal_col = HL & 31 e portal_row = HL >> 5.");
doc.addBullet("Byte 35..36 (ScreenAddress - Little Endian): Rappresenta l'indirizzo nel buffer video Spectrum a 24576 ($6000). Nel porting MSX questo campo e' preservato per compatibilita' ma ignorato, in quanto il chip video TMS9918A calcola gli indirizzi VRAM PGT e PCT direttamente da portal_row e portal_col.");

// =========================================================================
// PAGINA 3: REGOLE GEOMETRICHE, COLLISIONI E LEVEL DESIGN
// =========================================================================
doc.addPage();

doc.addTitle("3. Regole Geometriche, Collisioni e Level Design");
doc.addParagraph("Posizionare correttamente il portale nella caverna richiede il rispetto di vincoli geometrici precisi per evitare anomalie di visualizzazione, crash di memoria VRAM o livelli impossibili da completare.");

doc.addHeading2("3.1 Limiti di Griglia e Coordinate Valide");
doc.addParagraph("La schermata di gioco di Manic Miner e' suddivisa in una matrice di 16 righe (da Row 0 in alto a Row 15 in basso) e 32 colonne (da Col 0 a sinistra a Col 31 a destra). Poiche' il portale occupa 2 celle in larghezza e 2 celle in altezza, le sue coordinate angolari superiori sinistre (Row, Col) devono rispettare tassativamente i seguenti intervalli:");

const gridLimitsHeaders = ["Parametro Coordinata", "Intervallo Valido", "Celle Effettive Occupate a Schermo", "Rischio in Caso di Errore Fuori Limite"];
const gridLimitsWidths = [105, 80, 140, 190];
const gridLimitsRows = [
    ["Riga (Row)", "0 <= Row <= 14", "Righe Row e Row + 1", "Se Row = 15, la seconda riga finisce nella riga 16 dell'HUD (Nome Stanza) corrompendolo!"],
    ["Colonna (Col)", "0 <= Col <= 30", "Colonne Col e Col + 1", "Se Col = 31, la seconda colonna va a capo alla riga successiva creando un portale spezzato!"],
    ["AttrAddress", "23552..24030", "Offset 0..478 nella griglia", "Valori > 24063 sforano nel buffer delle variabili di sistema e bloccano il gioco."]
];
doc.addTable(gridLimitsHeaders, gridLimitsRows, gridLimitsWidths);

doc.addHeading2("3.2 La Piattaforma di Supporto (portalBase)");
doc.addParagraph("Nella quasi totalita' delle caverne, Miner Willy deve poter raggiungere ed entrare nel portale camminando a piedi. La fisica del motore Manic Miner impone quanto segue:");
doc.addBullet("La Base Solida a Row + 2: Se il portale e' posizionato a Row 13, esso occupa le righe 13 e 14. Pertanto, la piattaforma su cui Willy poggia i piedi deve trovarsi esattamente a Row 15, in corrispondenza delle colonne Col e Col + 1 (o immediatamente adiacenti).");
doc.addBullet("Tipologie di Base Valide: La base puo' essere costituita da Floor (Tile 1), Wall (Tile 3) o Conveyor (Tile 4). E' possibile usare anche Crumbling Floor (Tile 2), ma in tal caso il giocatore avra' un tempo limitatissimo per entrare prima che il pavimento crolli nel vuoto!");
doc.addBullet("Portali Sospesi a Mezz'Aria: In livelli speciali (come Wacky Amoebatrons o Skylab Landing Bay, situati a Row 0), il portale non ha una piattaforma sotto i piedi ma deve essere intercettato al volo al culmine di un salto o durante una caduta libera calcolata al millimetro.");

doc.addHeading2("3.3 Rilevamento Collisione e Hitbox (CheckPortalTransition)");
doc.addParagraph("A ogni ciclo di gioco principale (in inc/game.asm), il motore invoca CheckPortalTransition. La routine esegue i seguenti passaggi matematici:");

doc.addCodeBlock([
    "; Calcolo posizione portale in coordinate pixel assolute",
    "ld   a, (portal_col)",
    "add  a, a : add a, a : add a, a   ; E = PortalX = portal_col * 8",
    "ld   e, a",
    "ld   a, (portal_row)",
    "add  a, a : add a, a : add a, a   ; D = PortalY = portal_row * 8",
    "ld   d, a",
    "ld   bc, (PlayerPos)                  ; C = WillyX, B = WillyY",
    "",
    "; Controllo asse X: |WillyX - PortalX| < 12",
    "ld   a, e : sub c : jr nc, .x_diff : neg",
    ".x_diff: cp 12 : jr nc, .no_portal",
    "",
    "; Controllo asse Y: |WillyY - PortalY| < 14",
    "ld   a, d : sub b : jr nc, .y_diff : neg",
    ".y_diff: cp 14 : jr nc, .no_portal",
    "scf : ret                             ; Carry Set = Transizione attivata!",
    ".no_portal: or a : ret                ; Carry Clear = Nessun contatto"
]);

const hitboxHeaders = ["Asse Geometrico", "Centroide di Riferimento", "Raggio di Tolleranza", "Finestra di Contatto Willy (Pixel)"];
const hitboxWidths = [85, 125, 115, 190];
const hitboxRows = [
    ["Orizzontale (X)", "PortalX = portal_col * 8", "|DeltaX| < 12 pixel", "[PortalX - 11, PortalX + 11] (Larghezza totale 23 pixel)"],
    ["Verticale (Y)", "PortalY = portal_row * 8", "|DeltaY| < 14 pixel", "[PortalY - 13, PortalY + 13] (Altezza totale 27 pixel)"]
];
doc.addTable(hitboxHeaders, hitboxRows, hitboxWidths);

doc.addCallout("DIMENSIONI DELLA HITBOX DI CONTATTO",
    "L'ampiezza di tolleranza orizzontale e' di 12 pixel, mentre quella verticale e' di 14 pixel. Questa ampia finestra garantisce un ingresso morbido e reattivo: Willy non e' costretto ad allinearsi perfettamente al pixel per completare la caverna.",
    "tip"
);

// =========================================================================
// PAGINA 4: IL CICLO DI VITA NEL MOTORE Z80 E TMS9918A (SCREEN 2)
// =========================================================================
doc.addPage();

doc.addTitle("4. Il Ciclo di Vita nel Motore Z80 e TMS9918A (SCREEN 2)");
doc.addParagraph("L'architettura video dell'MSX TMS9918A in SCREEN 2 presenta caratteristiche tecniche uniche rispetto allo ZX Spectrum: pattern e colori risiedono in banchi separati di VRAM e richiedono una sincronizzazione precisa.");

doc.addHeading2("4.1 Inizializzazione della Caverna: VDP_DrawPortal");
doc.addParagraph("Quando una nuova stanza viene caricata da LoadRoomAndRestart, il motore chiama VDP_DrawRoom che, al termine del layout, invoca VDP_DrawPortal (in inc/vdp.asm):");
doc.addBullet("1. Lettura Coordinate: Decodifica AttrAddress da OFFSET_PORTAL + 33, ricavando portal_row e portal_col.");
doc.addBullet("2. Conversione Colore Statico: Converte il byte 0 con VDP_SpectrumAttrToMSXColor e salva il risultato in portal_static_color.");
doc.addBullet("3. Scrittura in VRAM PGT ($0000..$17FF): Calcola l'indirizzo VRAM come Row * 256 + Col * 8. Invia alla porta $98 gli 8 byte di bitmap per ciascuna delle 4 celle (0,0), (0,1), (1,0) e (1,1) prelevandoli con passo 2 (stride 2).");
doc.addBullet("4. Scrittura in VRAM PCT ($2000..$37FF): Aggiunge $2000 all'indirizzo PGT (settando il bit 5 del registro H: 'set 5, h') e scrive per 8 volte il byte colore in memoria video.");
doc.addBullet("5. Memorizzazione nella Cache RAM: Aggiorna il buffer room_cell_colors (512 byte) alla posizione Row * 32 + Col, elemento vitale per ripristinare il portale quando Willy vi passa davanti.");

const vramMapHeaders = ["Area di Memoria", "Spazio Indirizzi", "Formula di Calcolo Indirizzo", "Contenuto Scritto dal Motore Portale"];
const vramMapWidths = [105, 95, 145, 170];
const vramMapRows = [
    ["VRAM PGT (Pattern)", "$0000..$17FF", "(Row * 256) + (Col * 8)", "32 byte bitmap (4 celle x 8 scanline monocromatiche)"],
    ["VRAM PCT (Color)", "$2000..$37FF", "((Row | $20) * 256) + (Col * 8)", "Byte colore MSX replicato su 8 scanline per cella"],
    ["RAM Cache Colori", "room_cell_colors", "room_cell_colors + Row*32 + Col", "Copia del colore per ripristino rapido post-passaggio Willy"]
];
doc.addTable(vramMapHeaders, vramMapRows, vramMapWidths);

doc.addHeading2("4.2 L'Effetto Animato FLASH all'Apertura: Gfx_AnimatePortal");
doc.addParagraph("Durante il loop principale di gioco a 50Hz, viene eseguita costantemente la routine Gfx_AnimatePortal:");

doc.addCodeBlock([
    "Gfx_AnimatePortal:",
    "    ; 1. Se gli item non sono ancora tutti raccolti, colore normale",
    "    ld   a, (game_objective_completed)",
    "    or   a : jr z, .gap_check_color",
    "",
    "    ; 2. FLASH: il bit 4 del contatore interrupt commuta ogni 16 frame (~320ms)",
    "    ld   a, (counter) : and 16 : jr z, .gap_check_color",
    "",
    "    ; 3. Fase Invertita: scambia i nibble Ink e Paper (effetto Spectrum FLASH)",
    "    ld   a, d : rlca : rlca : rlca : rlca : ld d, a",
    "",
    ".gap_check_color:",
    "    ; Evita scritture VRAM ridondanti se il colore attivo non e' cambiato",
    "    ld   a, (portal_static_color) : cp d : jr z, .gap_done",
    "    ld   (portal_static_color), a",
    "    ; Scrive il nuovo colore nelle 4 celle (Row, Col)..(Row+1, Col+1) in PCT",
    "    call .write_portal_cell_col ...",
    ".gap_done: ret"
]);

doc.addHeading2("4.3 Ripristino dello Sfondo durante il Passaggio di Willy (.chk_portal)");
doc.addParagraph("In Manic Miner Willy e i guardiani vengono disegnati sovrascrivendo direttamente la memoria caratteri PGT. Quando Willy si sposta, il motore deve ripristinare i pixel originali del fondale. Nelle routine Gfx_DrawCellLine e RestoreBackgroundCell:");
doc.addBullet("La routine controlla se la cella appartiene all'area del portale: calcola DeltaRow = Row - portal_row e DeltaCol = Col - portal_col.");
doc.addBullet("Se sia DeltaRow che DeltaCol sono strettamente minori di 2 (0 o 1), la scanline viene ricostruita direttamente dai dati originali a OFFSET_PORTAL + 1 invece che da unpacked_layout, garantendo che il portale rimanga graficamente integro e privo di difetti grafici!");

doc.addHeading2("4.4 Sequenza di Transizione: TriggerPortalTransition");
doc.addParagraph("Al contatto con il portale attivo, TriggerPortalTransition silenzia all'istante l'audio PSG (Audio_SilenceAll), avvia lo scarico dell'Air Bar con Air_DepleteCountdown assegnando 100 punti per ogni tacca di ossigeno residuo, e controlla se si e' conclusa l'ultima caverna del gioco per avviare la sequenza di vittoria.");

// =========================================================================
// PAGINA 5: CASI ICONICI, NUOVI LIVELLI E GUIDA PRATICA PASSO-PASSO
// =========================================================================
doc.addPage();

doc.addTitle("5. Casi Iconici, Nuovi Livelli e Guida Pratica per lo Sviluppatore");
doc.addParagraph("L'architettura del portale di Manic Miner si adatta con flessibilita' a contesti di level design molto differenti, dai puzzle storici del 1983 fino alle espansioni moderne.");

doc.addHeading2("5.1 Il Caso Speciale di Eugene's Lair (Caverna 04)");
doc.addParagraph("In Eugene's Lair il portale possiede coordinate (Row 13, Col 15) ed e' disegnato con la celebre forma umoristica di un gabinetto / water closet (WC):");
doc.addBullet("Il Guardiano Bloccante: Il mostro boss Eugene effettua una ronda verticale continua tra Y=0 e Y=88 proprio sulla colonna del portale, impedendone fisicamente l'accesso.");
doc.addBullet("La Discesa di Eugene: Solo quando tutti gli oggetti sono stati raccolti (game_objective_completed = 1), il codice di intelligenza artificiale .eugene_descend_to_portal (in inc/enemy.asm) forza Eugene a scendere in fondo al gabinetto (Y=88) e ad assumere una palette arcobaleno lampeggiante sincronizzata con counter, aprendo finalmente il passaggio per Miner Willy!");

doc.addHeading2("5.2 Il Portale di Fuga in The Final Barrier (Caverna 19)");
doc.addParagraph("In The Final Barrier il portale si trova a Row 5, Col 19, sulla sommita' della caverna. Entrando in questo portale, il controllo TriggerPortalTransition rileva che current_room ha raggiunto NUM_ROOMS_CLASSIC (20) e devia il flusso su ShowVictoryScreen, visualizzando la sequenza conclusiva in cui Miner Willy riemerge trionfante all'aria aperta sotto le montagne.");

doc.addHeading2("5.3 Come Configurare un Nuovo Portale in Assembly Z80");
doc.addParagraph("Per inserire un portale funzionante in un file caverna .asm, posizionarsi esattamente a Offset 655 e inserire il seguente blocco strutturato:");

doc.addCodeBlock([
    "; Offset 655..691: Definizione Portale di Uscita (37 Byte totali)",
    "MiaCavernaPortal:",
    "    DEFB 14              ; Byte 0: Attributo Spectrum (Paper 1 Blu, Ink 6 Giallo)",
    "    ; 32 Byte di grafica 16x16 (8 righe x 2 byte per la meta' superiore,",
    "    ; seguite da 8 righe x 2 byte per la meta' inferiore)",
    "    DEFB 255,255, 146, 73, 182,219, 255,255   ; Linee 0..3 (Metà Superiore)",
    "    DEFB 146, 73, 182,219, 255,255, 146, 73   ; Linee 4..7",
    "    DEFB 182,219, 255,255, 146, 73, 182,219   ; Linee 8..11 (Metà Inferiore)",
    "    DEFB 255,255, 146, 73, 182,219, 255,255   ; Linee 12..15",
    "    DEFW 23997           ; Byte 33..34: AttrAddr = 23552 + (13 * 32) + 29 = (Row 13, Col 29)",
    "    DEFW 26813           ; Byte 35..36: ScrAddr Spectrum (24576 + 2048 + 5*32 + 29)"
]);

doc.addHeading2("5.4 Configurazione nei File Toolchain JavaScript (Lost in the Mine)");
doc.addParagraph("Nei tool di generazione automatica dei livelli (rooms_data_part1.js e rooms_data_part2.js), il portale si dichiara tramite un oggetto compatto:");

doc.addCodeBlock([
    "portal: {",
    "    row: 13,             // Coordinata riga (0..14)",
    "    col: 28,             // Coordinata colonna (0..30)",
    "    attr: 71,            // Attributo Spectrum (es. 71 = Bright 1, Paper 0, Ink 7 Bianco)",
    "    graphic: [ ... ]     // Opzionale: array 32 numeri (se omesso usa il portale classico)",
    "}"
]);

doc.addCallout("ATTENZIONE AI MURI NELLA MATRICE LAYOUT",
    "Nelle celle della matrice di layout corrispondenti alle posizioni del portale [Row, Col], [Row, Col+1], [Row+1, Col], [Row+1, Col+1], e' fondamentale inserire il carattere '.' (Tile 0 = Sfondo). NON inserire muri solidi (W) in quelle 4 celle, altrimenti la fisica delle collisioni impedira' a Willy di camminare dentro il portale!",
    "warn"
);

// =========================================================================
// PAGINA 6: TABELLE DI RIFERIMENTO RAPIDO E CHECKLIST DI COLLAUDO
// =========================================================================
doc.addPage();

doc.addTitle("6. Tabelle di Riferimento Rapido e Checklist Finale");
doc.addParagraph("Di seguito viene riportato il censimento tecnico completo e verificato di tutti i portali presenti nelle 20 Caverne storiche del gioco originale Manic Miner.");

doc.addHeading2("6.1 Censimento Ufficiale dei Portali nelle 20 Caverne Storiche");

const censusHeaders = ["ID", "Nome Caverna", "Coord (R, C)", "AttrAddr (Dec/Hex)", "Attr", "Colori Spectrum / MSX"];
const censusWidths = [24, 150, 68, 98, 35, 140];
const censusRows = [
    ["00", "Central Cavern", "(13, 29)", "23997 ($5DC5)", "14", "Paper Blu, Ink Giallo (Normale)"],
    ["01", "The Cold Room", "(13, 29)", "23997 ($5DC5)", "83", "Bright, Paper Rosso, Ink Magenta"],
    ["02", "The Menagerie", "(11, 29)", "23933 ($5D7D)", "14", "Paper Blu, Ink Giallo (Normale)"],
    ["03", "Abandoned Uranium", "( 1, 29)", "23613 ($5C3D)", "14", "Paper Blu, Ink Giallo (Normale)"],
    ["04", "Eugene's Lair", "(13, 15)", "23983 ($5DB7)", "87", "Bright, Paper Rosso, Ink Bianco (WC)"],
    ["05", "Processing Plant", "( 0, 29)", "23581 ($5C1D)", "14", "Paper Blu, Ink Giallo (Normale)"],
    ["06", "The Vat", "(13, 15)", "23983 ($5DB7)", "11", "Paper Blu, Ink Ciano (Normale)"],
    ["07", "Miner Willy Kong Beast", "(13, 15)", "23983 ($5DB7)", "14", "Paper Blu, Ink Giallo (Normale)"],
    ["08", "Wacky Amoebatrons", "( 0,  1)", "23553 ($5C01)", "14", "Paper Blu, Ink Giallo (Sospeso)"],
    ["09", "The Endorian Forest", "(13, 12)", "23980 ($5DB4)", "30", "Paper Verde, Ink Giallo (Normale)"],
    ["10", "Mutant Telephones", "( 1,  1)", "23585 ($5C21)", "86", "Bright, Paper Rosso, Ink Giallo"],
    ["11", "Return Kong Beast", "(13, 15)", "23983 ($5DB7)", "94", "Bright, Paper Magenta, Ink Giallo"],
    ["12", "Ore Refinery", "(13,  1)", "23969 ($5DA1)", "79", "Bright, Paper Verde, Ink Bianco"],
    ["13", "Skylab Landing Bay", "( 0, 15)", "23567 ($5C0F)", "30", "Paper Verde, Ink Giallo (Sospeso)"],
    ["14", "The Bank", "( 3,  1)", "23649 ($5C61)", "86", "Bright, Paper Rosso, Ink Giallo"],
    ["15", "The Sixteenth Cavern", "( 5, 12)", "23724 ($5CAC)", "94", "Bright, Paper Magenta, Ink Giallo"],
    ["16", "The Warehouse", "( 1, 29)", "23613 ($5C3D)", "76", "Bright, Paper Verde, Ink Verde Chiaro"],
    ["17", "Amoebatrons' Revenge", "( 0, 29)", "23581 ($5C1D)", "14", "Paper Blu, Ink Giallo (Sospeso)"],
    ["18", "Solar Power Generator", "( 1,  1)", "23585 ($5C21)", "78", "Bright, Paper Verde, Ink Giallo"],
    ["19", "The Final Barrier", "( 5, 19)", "23731 ($5CB3)", "30", "Paper Verde, Ink Giallo (Uscita Finale)"]
];
doc.addTable(censusHeaders, censusRows, censusWidths);

doc.addHeading2("6.2 Checklist di Collaudo per il Level Designer");
doc.addParagraph("Prima di finalizzare una nuova caverna o modificare una stanza esistente, verificare attentamente i seguenti 7 punti di controllo:");
doc.addBullet("1. Rispetto Limiti: Verificare che Row sia compreso tra 0 e 14 e Col tra 0 e 30.");
doc.addBullet("2. Calcolo Esatto di AttrAddr: Calcolare AttrAddr con la formula 23552 + (Row * 32) + Col e memorizzarlo in Little Endian (prima byte basso, poi byte alto).");
doc.addBullet("3. Spazio Vuoto nel Layout: Accertarsi che le 4 celle (Row, Col), (Row, Col+1), (Row+1, Col) e (Row+1, Col+1) nella matrice a 512 byte contengano Tile 0 (Sfondo) o corridoio calpestabile, mai blocchi solidi (Wall).");
doc.addBullet("4. Piattaforma Solida di Appoggio: Salvo il caso di portali sospesi in aria, assicurarsi che a Row + 2 vi sia una piattaforma solida (Floor, Conveyor) su cui Willy possa atterrare o camminare.");
doc.addBullet("5. Raggiungibilita' del Percorso: Testare che il portale sia fisicamente raggiungibile con la parabola di salto standard dopo la raccolta dell'ultimo item, senza finire intrappolati in vicoli ciechi.");
doc.addBullet("6. Assenza di Conflitti Guardiani: Verificare che la traiettoria di un guardiano orizzontale o verticale non blocchi permanentemente l'ingresso al portale (a meno di un comportamento programmato come Eugene).");
doc.addBullet("7. Test su Emulatore MSX: Eseguire la ROM su OpenMSX o Emulicious, raccogliere tutti gli item e confermare che: (a) l'animazione FLASH si attivi regolarmente, (b) la hitbox scatti al tocco di Willy, (c) il countdown dell'aria funzioni e la stanza successiva venga caricata senza glitch.");

doc.addCallout("GUIDA DI RIFERIMENTO TECNICO UFFICIALE",
    "Questo documento rappresenta la guida definitiva per la configurazione, la manipolazione binaria e il posizionamento del portale in Manic Miner per MSX. Conservare come riferimento per la creazione di nuovi livelli e il modding della MegaROM.",
    "tip"
);

// =========================================================================
// SALVATAGGIO PDF SUL DISCO
// =========================================================================
const outputPath = path.join(__dirname, 'Guida_Configurazione_e_Posizionamento_Portale_Manic_Miner.pdf');
doc.buildPDF(outputPath);
