const fs = require('fs');
const path = require('path');
const roomsPart1 = require('./rooms_data_part1');
const roomsPart2 = require('./rooms_data_part2');

const allRooms = [...roomsPart1, ...roomsPart2];

const { parseAsciiGrid } = require('./room_generator_core');

console.log('Verifica integrità approfondita di tutte le 16 stanze...');
let errors = 0;
let warnings = 0;

for (const r of allRooms) {
    const tokenMap = {
        '.': r.tiles.background.attr,
        '_': r.tiles.background.attr,
        'F': r.tiles.floor.attr,
        'C': r.tiles.crumble.attr,
        'W': r.tiles.wall.attr,
        'V': r.tiles.conveyor.attr,
        '!': r.tiles.nasty1.attr,
        '^': r.tiles.nasty2.attr
    };
    r.layoutGrid = parseAsciiGrid(r.art, tokenMap);
    const asmPath = path.join(__dirname, '../rooms_lost', r.file);
    if (!fs.existsSync(asmPath)) {
        console.error(`[ERROR] File non trovato: ${asmPath}`);
        errors++;
        continue;
    }

    const content = fs.readFileSync(asmPath, 'utf8');

    // Check tile attribute uniqueness
    const tileNames = ['background', 'floor', 'crumble', 'wall', 'conveyor', 'nasty1', 'nasty2'];
    const seenAttrs = new Map();
    const validAttrs = new Set();
    for (const tn of tileNames) {
        const a = r.tiles[tn].attr;
        validAttrs.add(a);
        if (seenAttrs.has(a)) {
            console.error(`[ERROR] Stanza ${r.id}: Attributo duplicato ${a} tra '${seenAttrs.get(a)}' e '${tn}'!`);
            errors++;
        } else {
            seenAttrs.set(a, tn);
        }
    }

    // Check all attributes in layoutGrid
    for (let row = 0; row < 16; row++) {
        for (let col = 0; col < 32; col++) {
            const attr = r.layoutGrid[row][col];
            if (!validAttrs.has(attr)) {
                console.error(`[ERROR] Stanza ${r.id}: Attr sconosciuto ${attr} a Row ${row}, Col ${col}`);
                errors++;
            }
        }
    }

    // Check Willy spawn
    if (r.willy.row < 0 || r.willy.row > 14 || r.willy.col < 1 || r.willy.col > 30) {
        console.error(`[ERROR] Stanza ${r.id}: Willy spawn (${r.willy.row}, ${r.willy.col}) fuori limiti`);
        errors++;
    }
    const willyTile = r.layoutGrid[r.willy.row][r.willy.col];
    if (willyTile === r.tiles.wall.attr || willyTile === r.tiles.nasty1.attr || willyTile === r.tiles.nasty2.attr) {
        console.error(`[ERROR] Stanza ${r.id}: Willy spawna dentro un muro o pericolo! (attr: ${willyTile})`);
        errors++;
    }

    // Check items
    if (r.items.length !== 5) {
        console.warn(`[WARN] Stanza ${r.id}: ha ${r.items.length} items (attesi 5)`);
        warnings++;
    }
    for (let i = 0; i < r.items.length; i++) {
        const it = r.items[i];
        if (it.row < 0 || it.row > 15 || it.col < 0 || it.col > 31) {
            console.error(`[ERROR] Stanza ${r.id}: Item ${i + 1} (${it.row}, ${it.col}) fuori limiti`);
            errors++;
        }
        const itTile = r.layoutGrid[it.row][it.col];
        if (itTile === r.tiles.wall.attr) {
            console.error(`[ERROR] Stanza ${r.id}: Item ${i + 1} posizionato dentro un muro a (${it.row}, ${it.col})`);
            errors++;
        }
    }

    // Check portal
    if (r.portal.row < 0 || r.portal.row > 14 || r.portal.col < 0 || r.portal.col > 30) {
        console.error(`[ERROR] Stanza ${r.id}: Portale (${r.portal.row}, ${r.portal.col}) fuori limiti`);
        errors++;
    }

    // Check conveyor if present
    if (r.conveyor && r.conveyor.len > 0) {
        for (let c = r.conveyor.col; c < r.conveyor.col + r.conveyor.len; c++) {
            const tile = r.layoutGrid[r.conveyor.row][c];
            if (tile !== r.tiles.conveyor.attr) {
                console.error(`[ERROR] Stanza ${r.id}: Conveyor dichiarato a Row ${r.conveyor.row}, Col ${c} ma il layout ha attr ${tile} invece di ${r.tiles.conveyor.attr}`);
                errors++;
            }
        }
    }

    // Check guardian
    if (r.guardian) {
        if (r.guardian.minCol < 1 || r.guardian.maxCol > 30 || r.guardian.minCol > r.guardian.maxCol) {
            console.error(`[ERROR] Stanza ${r.id}: Limiti pattuglia guardiano non validi: ${r.guardian.minCol}..${r.guardian.maxCol}`);
            errors++;
        }
    }
}

console.log(`\nRisultato verifica: ${errors} errori, ${warnings} warning.`);
if (errors === 0) {
    console.log('TUTTI I TEST SUPERATI CON SUCCESSO! Tutte le 16 stanze sono conformi al 100%.');
}
