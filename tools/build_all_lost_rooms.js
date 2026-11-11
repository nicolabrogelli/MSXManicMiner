const fs = require('fs');
const path = require('path');
const { parseAsciiGrid, generateRoomAsm } = require('./room_generator_core');
const roomsPart1 = require('./rooms_data_part1');
const roomsPart2 = require('./rooms_data_part2');

const allRooms = [...roomsPart1, ...roomsPart2];

console.log(`Caricamento di ${allRooms.length} stanze...`);

const outDir = path.join(__dirname, '../rooms_lost');
if (!fs.existsSync(outDir)) {
    fs.mkdirSync(outDir, { recursive: true });
}

let totalSuccess = 0;

for (const r of allRooms) {
    console.log(`\nElaborazione Stanza ${r.id}: ${r.name.trim()} (${r.file})...`);

    // Build token map from tile attributes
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

    // Parse ASCII grid
    r.layoutGrid = parseAsciiGrid(r.art, tokenMap);

    // Validation checks
    // 1. Willy spawn: foot must be on row+1, which should be Floor (or Conveyor/Crumble)
    const footTile = r.layoutGrid[r.willy.row + 1][r.willy.col];
    const isFootSolid = (footTile === r.tiles.floor.attr || footTile === r.tiles.conveyor.attr || footTile === r.tiles.crumble.attr);
    if (!isFootSolid) {
        console.warn(`[WARN] Stanza ${r.id}: Willy spawn a (Row ${r.willy.row}, Col ${r.willy.col}) non sembra avere un blocco solido sotto i piedi (trovato attr ${footTile})!`);
    }

    // 2. Portal platform: row+2 or row+1 should have solid base
    const portalBase = r.layoutGrid[r.portal.row + 2] ? r.layoutGrid[r.portal.row + 2][r.portal.col] : 0;
    console.log(`  - Spawn Willy: Row ${r.willy.row}, Col ${r.willy.col} | Base attr: ${footTile}`);
    console.log(`  - Portale: Row ${r.portal.row}, Col ${r.portal.col} | Base attr: ${portalBase}`);
    console.log(`  - Conveyor: Row ${r.conveyor ? r.conveyor.row : 'None'}, Col ${r.conveyor ? r.conveyor.col : 'None'}, Len ${r.conveyor ? r.conveyor.len : 0}`);
    console.log(`  - Items: ${r.items.length} items posizionati`);
    console.log(`  - Guardiano: Row ${r.guardian ? r.guardian.row : 'None'}, Patrol ${r.guardian ? r.guardian.minCol + '..' + r.guardian.maxCol : 'None'}`);

    // Generate ASM
    const asmContent = generateRoomAsm(r);
    const destPath = path.join(outDir, r.file);
    fs.writeFileSync(destPath, asmContent, 'utf8');

    console.log(`  -> File ${r.file} generato con successo!`);
    totalSuccess++;
}

console.log(`\n=======================================================`);
console.log(`Completato! ${totalSuccess} stanze su ${allRooms.length} generate con successo.`);
console.log(`=======================================================`);
