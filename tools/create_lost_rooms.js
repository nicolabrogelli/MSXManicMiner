const fs = require('fs');
const path = require('path');

const rooms = [
    { id: '00', file: 'Lost00_TheForgottenOutpost.asm', prefix: 'Lost00_TheForgottenOutpost', name: '     The Forgotten Outpost      ' },
    { id: '01', file: 'Lost01_CrystalGrotto.asm', prefix: 'Lost01_CrystalGrotto', name: '         Crystal Grotto         ' },
    { id: '02', file: 'Lost02_DeepMagmaChamber.asm', prefix: 'Lost02_DeepMagmaChamber', name: '       Deep Magma Chamber       ' },
    { id: '03', file: 'Lost03_TheFloodedGallery.asm', prefix: 'Lost03_TheFloodedGallery', name: '      The Flooded Gallery       ' },
    { id: '04', file: 'Lost04_AncientDwarvenForge.asm', prefix: 'Lost04_AncientDwarvenForge', name: '     Ancient Dwarven Forge      ' },
    { id: '05', file: 'Lost05_TheFungusLabyrinth.asm', prefix: 'Lost05_TheFungusLabyrinth', name: '      The Fungus Labyrinth      ' },
    { id: '06', file: 'Lost06_CrumblingAqueduct.asm', prefix: 'Lost06_CrumblingAqueduct', name: '       Crumbling Aqueduct       ' },
    { id: '07', file: 'Lost07_TheClockworkCore.asm', prefix: 'Lost07_TheClockworkCore', name: '       The Clockwork Core       ' },
    { id: '08', file: 'Lost08_EchoingCatacombs.asm', prefix: 'Lost08_EchoingCatacombs', name: '       Echoing Catacombs        ' },
    { id: '09', file: 'Lost09_TheLostLaboratory.asm', prefix: 'Lost09_TheLostLaboratory', name: '      The Lost Laboratory       ' },
    { id: '10', file: 'Lost10_ToxicSteamVents.asm', prefix: 'Lost10_ToxicSteamVents', name: '       Toxic Steam Vents        ' },
    { id: '11', file: 'Lost11_TheSubterraneanVault.asm', prefix: 'Lost11_TheSubterraneanVault', name: '     The Subterranean Vault     ' },
    { id: '12', file: 'Lost12_ChasmOfDespair.asm', prefix: 'Lost12_ChasmOfDespair', name: '        Chasm of Despair        ' },
    { id: '13', file: 'Lost13_TheEmeraldCavern.asm', prefix: 'Lost13_TheEmeraldCavern', name: '       The Emerald Cavern       ' },
    { id: '14', file: 'Lost14_ForgottenTrainStation.asm', prefix: 'Lost14_ForgottenTrainStation', name: '    Forgotten Train Station     ' },
    { id: '15', file: 'Lost15_TheAbyssalRift.asm', prefix: 'Lost15_TheAbyssalRift', name: '        The Abyssal Rift        ' }
];

const templatePath = path.join(__dirname, '../rooms/CentralCavern.asm');
const template = fs.readFileSync(templatePath, 'utf8');

const outDir = path.join(__dirname, '../rooms_lost');
if (!fs.existsSync(outDir)) {
    fs.mkdirSync(outDir, { recursive: true });
}

for (const r of rooms) {
    let content = template.replace(/CentralCavern/g, r.prefix);
    content = content.replace(/CentralCaver/g, r.prefix);
    content = content.replace(/\tDEFM "         Central Cavern         "/, `\tDEFM "${r.name}"`);
    const filePath = path.join(outDir, r.file);
    fs.writeFileSync(filePath, content, 'utf8');
    console.log(`Created ${r.file}`);
}

// Genera inc/rooms_lost_bank3.asm
const bank3Path = path.join(__dirname, '../inc/rooms_lost_bank3.asm');
let bank3Content = `;===========================================================================
; rooms_lost_bank3.asm - Lost in the Mine Rooms 00..15 (Bank 3)
; Address range: $8000..$BFFF (16 KB)
; Each room is exactly 1024 bytes. 16 rooms * 1024 = 16384 bytes.
;===========================================================================

`;

for (const r of rooms) {
    const hexAddr = (0x8000 + parseInt(r.id, 10) * 0x400).toString(16).toUpperCase();
    bank3Content += `    include "../rooms_lost/${r.file}" ; ID ${r.id} ($${hexAddr})\n`;
}

fs.writeFileSync(bank3Path, bank3Content, 'utf8');
console.log('Created inc/rooms_lost_bank3.asm');
