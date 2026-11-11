// rooms_data_part1.js - Rooms 00 to 07
const { build8Frames } = require('./sprite_helpers');

// Helper to expand right-facing sprite frames to 8 frames
function makeFrames(f0, f1, f2, f3) {
    return build8Frames(f0, f1, f2, f3);
}

// Common knight guardian frames (Outpost)
const knightF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x0C, 0x30, 0x1F, 0xF8, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0,
    0x0B, 0xD0, 0x1B, 0xD8, 0x3B, 0xDC, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x30, 0x0C, 0x70, 0x0E
];
const knightF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x0C, 0x30, 0x1F, 0xF8, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0,
    0x0B, 0xD0, 0x1B, 0xD8, 0x3B, 0xDC, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18
];
const knightF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x0C, 0x30, 0x1F, 0xF8, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0,
    0x0B, 0xD0, 0x1B, 0xD8, 0x3B, 0xDC, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x0C, 0x30, 0x0E, 0x70
];
const knightF3 = knightF1;

// Crystal spider frames (Room 01)
const spiderF0 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x81, 0x42, 0x00, 0x24
];
const spiderF1 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x42, 0x81, 0x24, 0x81, 0x18, 0x00
];
const spiderF2 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x81, 0x42, 0x81, 0x24, 0x00
];
const spiderF3 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x7D, 0xBE, 0xFB, 0xDF, 0xFF, 0xFF,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x42, 0x81, 0x24, 0x00, 0x18
];

// Lava salamander frames (Room 02)
const salamanderF0 = [
    0x00, 0x00, 0x01, 0xC0, 0x03, 0xE0, 0x07, 0xF0, 0x0E, 0x70, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1A, 0x58, 0x22, 0x44, 0x42, 0x42, 0x40, 0x02
];
const salamanderF1 = [
    0x00, 0x00, 0x01, 0xC0, 0x03, 0xE0, 0x07, 0xF0, 0x0E, 0x70, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1A, 0x58, 0x22, 0x44, 0x22, 0x44, 0x02, 0x40
];
const salamanderF2 = [
    0x00, 0x00, 0x01, 0xC0, 0x03, 0xE0, 0x07, 0xF0, 0x0E, 0x70, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1A, 0x58, 0x42, 0x42, 0x42, 0x42, 0x20, 0x04
];
const salamanderF3 = salamanderF1;

// Water sprite / diver frames (Room 03)
const diverF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1C, 0x38, 0x1C, 0x38, 0x0F, 0xF0, 0x07, 0xE0, 0x0B, 0xD0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x70, 0x0E
];
const diverF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1C, 0x38, 0x1C, 0x38, 0x0F, 0xF0, 0x07, 0xE0, 0x0B, 0xD0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x1C, 0x38, 0x1C, 0x38
];
const diverF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1C, 0x38, 0x1C, 0x38, 0x0F, 0xF0, 0x07, 0xE0, 0x0B, 0xD0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x0E, 0x70, 0x07, 0xE0
];
const diverF3 = diverF1;

// Dwarven golem frames (Room 04)
const golemF0 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x39, 0x9C, 0x3F, 0xFC, 0x1F, 0xF8, 0x7F, 0xFE, 0x7F, 0xFE,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x38, 0x1C, 0x70, 0x0E
];
const golemF1 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x39, 0x9C, 0x3F, 0xFC, 0x1F, 0xF8, 0x7F, 0xFE, 0x7F, 0xFE,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x1C, 0x38, 0x1C, 0x38
];
const golemF2 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x39, 0x9C, 0x3F, 0xFC, 0x1F, 0xF8, 0x7F, 0xFE, 0x7F, 0xFE,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x0E, 0x70, 0x07, 0xE0
];
const golemF3 = golemF1;

// Caterpillar / Centipede frames (Room 05)
const caterpillarF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1B, 0xD8, 0x3F, 0xFC, 0x7F, 0xFE, 0xFF, 0xFF, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x44, 0x44, 0x88, 0x88, 0x80, 0x08
];
const caterpillarF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1B, 0xD8, 0x3F, 0xFC, 0x7F, 0xFE, 0xFF, 0xFF, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x22, 0x22, 0x44, 0x44, 0x08, 0x80
];
const caterpillarF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1B, 0xD8, 0x3F, 0xFC, 0x7F, 0xFE, 0xFF, 0xFF, 0x7F, 0xFE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x44, 0x44, 0x22, 0x22, 0x40, 0x04
];
const caterpillarF3 = caterpillarF1;

// Gargoyle frames (Room 06)
const gargoyleF0 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3B, 0xDC, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x30, 0x0C, 0x60, 0x06, 0x40, 0x02
];
const gargoyleF1 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3B, 0xDC, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x10, 0x08
];
const gargoyleF2 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3B, 0xDC, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x0C, 0x30, 0x06, 0x60, 0x02, 0x40
];
const gargoyleF3 = gargoyleF1;

// Clockwork automaton frames (Room 07)
const clockworkF0 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x18, 0x18, 0x1B, 0xD8, 0x1B, 0xD8, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x30, 0x0C, 0x70, 0x0E
];
const clockworkF1 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x18, 0x18, 0x1B, 0xD8, 0x1B, 0xD8, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18
];
const clockworkF2 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x18, 0x18, 0x1B, 0xD8, 0x1B, 0xD8, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE, 0x3F, 0xFC, 0x1E, 0x78, 0x18, 0x18, 0x0C, 0x30, 0x0E, 0x70
];
const clockworkF3 = clockworkF1;

const roomsPart1 = [
    // -------------------------------------------------------------------------
    // ROOM 00: The Forgotten Outpost
    // -------------------------------------------------------------------------
    {
        id: '00',
        file: 'Lost00_TheForgottenOutpost.asm',
        prefix: 'Lost00_TheForgottenOutpost',
        name: '     The Forgotten Outpost      ',
        borderColor: 4, // Dark Blue
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 71 },
        conveyor: { row: 8, col: 13, len: 6, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 15, attr: 69 },
            { row: 7, col: 10, attr: 67 },
            { row: 13, col: 15, attr: 71 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 7,   // Walks on Row 9
            startCol: 10,
            minCol: 4,
            maxCol: 27,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(knightF0, knightF1, knightF2, knightF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 189, 189, 255, 219, 219, 255, 0] },     // Flagstones
            crumble: { attr: 67, bitmap: [255, 129, 189, 165, 129, 66, 36, 0] },    // Cracked wooden bridge
            wall: { attr: 22, bitmap: [255, 129, 129, 255, 145, 145, 145, 255] },     // Fort stone blocks
            conveyor: { attr: 68, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },     // Supply chain
            nasty1: { attr: 66, bitmap: [16, 40, 40, 68, 68, 130, 255, 255] },        // Moat spikes
            nasty2: { attr: 71, bitmap: [255, 255, 130, 68, 68, 40, 40, 16] },        // Arrow slits
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [56, 68, 68, 56, 16, 24, 16, 24], // Outpost Key
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWW................WWWWWWWW",
            "W...W..W................W..W...W",
            "W.F.F.FW................WF.F.F.W",
            "W......W................W......W",
            "WFFFFF.W...FFFFFFFFFF...W.FFFFFW",
            "W......W...^........^...W......W",
            "W......FFFFCCCC..CCCCFFFF......W",
            "W..............................W",
            "W...........FVVVVVVF...........W",
            "W...FFFFFFFFFFFFFFFFFFFFFFFF...W",
            "W..............................W",
            "WFFFF.....WW........WW.....FFFFW",
            "W..........W..........W........W",
            "WFFFFFF...W..........W...FFFFFFW",
            "WFFFFFF...W..........W...FFFFFFW",
            "WFFFFFF!!!WFFFFFFFFFFW!!!FFFFFFW"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 01: Crystal Grotto
    // -------------------------------------------------------------------------
    {
        id: '01',
        file: 'Lost01_CrystalGrotto.asm',
        prefix: 'Lost01_CrystalGrotto',
        name: '         Crystal Grotto         ',
        borderColor: 4,
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 71 },
        conveyor: { row: 6, col: 8, len: 13, dir: 0 },
        items: [
            { row: 1, col: 4, attr: 69 },
            { row: 1, col: 27, attr: 70 },
            { row: 5, col: 16, attr: 67 },
            { row: 7, col: 8, attr: 71 },
            { row: 11, col: 26, attr: 69 }
        ],
        guardian: {
            attr: 70,
            row: 7,
            startCol: 10,
            minCol: 7,
            maxCol: 23,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(spiderF0, spiderF1, spiderF2, spiderF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 69, bitmap: [255, 189, 219, 231, 219, 189, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 219, 165, 90, 165, 66, 36, 0] },
            wall: { attr: 79, bitmap: [170, 213, 186, 237, 186, 87, 170, 213] },
            conveyor: { attr: 68, bitmap: [231, 126, 60, 24, 24, 60, 126, 231] },
            nasty1: { attr: 70, bitmap: [24, 24, 60, 60, 126, 126, 255, 255] },
            nasty2: { attr: 71, bitmap: [255, 255, 126, 126, 60, 60, 24, 24] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 255, 255, 126, 60, 24, 0],
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWW^WWWWW^WWWWW^WWWWWWWWWWW",
            "W..............................W",
            "W.FFFFF......FFFFFF......FFFFF.W",
            "W............^....^............W",
            "W....FFFFF............FFFFF....W",
            "W..............................W",
            "W......FVVVVVVVVVVVVVVF........W",
            "W.FFFFCCCCC...............FFFF.W",
            "W..............................W",
            "W......FFFFFFFFFFFFFFFFFFF.....W",
            "W..............................W",
            "W.FFFFFF....CCCCCC....FFFFFF...W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 02: Deep Magma Chamber
    // -------------------------------------------------------------------------
    {
        id: '02',
        file: 'Lost02_DeepMagmaChamber.asm',
        prefix: 'Lost02_DeepMagmaChamber',
        name: '       Deep Magma Chamber       ',
        borderColor: 2, // Red
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 9, len: 13, dir: 1 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 15, attr: 66 },
            { row: 10, col: 11, attr: 67 },
            { row: 10, col: 21, attr: 71 }
        ],
        guardian: {
            attr: 66, // Bright Red
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 5,
            maxCol: 24,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(salamanderF0, salamanderF1, salamanderF2, salamanderF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 231, 195, 195, 231, 255, 0, 0] },
            crumble: { attr: 67, bitmap: [255, 189, 165, 90, 66, 36, 24, 0] },
            wall: { attr: 18, bitmap: [170, 85, 170, 85, 170, 85, 170, 85] },
            conveyor: { attr: 68, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 66, bitmap: [0, 36, 90, 165, 219, 255, 255, 255] },
            nasty2: { attr: 71, bitmap: [255, 126, 60, 24, 24, 0, 24, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [24, 60, 126, 255, 255, 126, 60, 24],
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFFF......FFFFFFFF......FFFFW",
            "W............^......^..........W",
            "W...FFFFF................FFFFF.W",
            "W..............................W",
            "W.......FVVVVVVVVVVVVVVF.......W",
            "W.FFFF...............CCCC..FFFFW",
            "W..............................W",
            "W....FFFFFFFFFFFFFFFFFFFFF.....W",
            "W..............................W",
            "W.FFFFF...CCC........CCC..FFFFFW",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 03: The Flooded Gallery
    // -------------------------------------------------------------------------
    {
        id: '03',
        file: 'Lost03_TheFloodedGallery.asm',
        prefix: 'Lost03_TheFloodedGallery',
        name: '      The Flooded Gallery       ',
        borderColor: 5, // Cyan
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 71 },
        conveyor: { row: 6, col: 8, len: 13, dir: 0 },
        items: [
            { row: 1, col: 2, attr: 71 },
            { row: 1, col: 29, attr: 71 },
            { row: 5, col: 16, attr: 69 },
            { row: 10, col: 12, attr: 67 },
            { row: 10, col: 19, attr: 70 }
        ],
        guardian: {
            attr: 69, // Cyan bright
            row: 7,   // Walks on Row 9
            startCol: 11,
            minCol: 9,
            maxCol: 22,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(diverF0, diverF1, diverF2, diverF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 71, bitmap: [255, 129, 189, 189, 189, 129, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 129, 66, 36, 24, 16, 0, 0] },
            wall: { attr: 21, bitmap: [219, 219, 219, 219, 219, 219, 219, 219] },
            conveyor: { attr: 69, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 65, bitmap: [0, 66, 165, 129, 66, 165, 255, 255] },
            nasty2: { attr: 70, bitmap: [24, 60, 126, 126, 60, 24, 24, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [24, 60, 90, 126, 126, 60, 60, 126], // Amphora
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF......FFFFFFFFFFFF......FW",
            "W...........^..........^.......W",
            "W....FFFFF................FFFF.W",
            "W..............................W",
            "W......FVVVVVVVVVVVVVVF........W",
            "W.FFFFCCCC................CCCCFW",
            "W.......W..............W.......W",
            "W...FFFFWFFFFFFFFFFFFFFWFFFF...W",
            "W.......W..............W.......W",
            "W.FFFF..W...CCCC.CCCC..W..FFFFFW",
            "W.......W..............W.......W",
            "W.FFFFF.W..............W.FFFFFFW",
            "W.FFFFF.W..............W.FFFFFFW",
            "W.FFFFF!W!!!!!!!!!!!!!!W!FFFFFFW"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 04: Ancient Dwarven Forge (GIANT ANVIL SHAPE)
    // -------------------------------------------------------------------------
    {
        id: '04',
        file: 'Lost04_AncientDwarvenForge.asm',
        prefix: 'Lost04_AncientDwarvenForge',
        name: '     Ancient Dwarven Forge      ',
        borderColor: 2,
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 12, len: 6, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 15, attr: 68 },
            { row: 11, col: 7, attr: 67 },
            { row: 11, col: 24, attr: 71 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 5,   // Walks on Row 7 (Anvil top!)
            startCol: 13,
            minCol: 9,
            maxCol: 22,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(golemF0, golemF1, golemF2, golemF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 219, 255, 219, 255, 219, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 165, 90, 36, 24, 16, 8, 0] },
            wall: { attr: 71, bitmap: [255, 130, 186, 186, 186, 186, 130, 255] },
            conveyor: { attr: 68, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 66, bitmap: [24, 90, 165, 255, 126, 255, 255, 255] },
            nasty2: { attr: 69, bitmap: [255, 126, 60, 24, 0, 24, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 126, 60, 24, 24, 24, 24], // Dwarven Hammer
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFFF..................FFFFF.W",
            "W........................^.....W",
            "W...FFFFF..............FFFFF...W",
            "W..............................W",
            "W..........FVVVVVVVF...........W",
            "W.FFFF..FFFFFFFFFFFFFFFF...FFFFW",
            "W.......FFF....................W",
            "W...FFF......WWWWWW......FFF...W",
            "W............WWWWWW............W",
            "W.FFF......WWWWWWWWWW......FFFFW",
            "W.....CCCC.WWWWWWWWWW.CCCC.....W",
            "W.FFFFF....WWWWWWWWWW....FFFFFFW",
            "W.FFFFF....WWWWWWWWWW....FFFFFFW",
            "W.FFFFF!!!!WWWWWWWWWW!!!!FFFFFFW"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 05: The Fungus Labyrinth
    // -------------------------------------------------------------------------
    {
        id: '05',
        file: 'Lost05_TheFungusLabyrinth.asm',
        prefix: 'Lost05_TheFungusLabyrinth',
        name: '      The Fungus Labyrinth      ',
        borderColor: 3, // Green
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 9, len: 8, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 68 },
            { row: 1, col: 28, attr: 68 },
            { row: 5, col: 15, attr: 70 },
            { row: 10, col: 11, attr: 67 },
            { row: 10, col: 19, attr: 71 }
        ],
        guardian: {
            attr: 68, // Green bright
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 6,
            maxCol: 20,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(caterpillarF0, caterpillarF1, caterpillarF2, caterpillarF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 68, bitmap: [60, 126, 255, 255, 255, 255, 0, 0] },
            crumble: { attr: 67, bitmap: [255, 219, 126, 60, 24, 0, 0, 0] },
            wall: { attr: 20, bitmap: [102, 102, 153, 153, 102, 102, 153, 153] },
            conveyor: { attr: 69, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 66, bitmap: [36, 90, 165, 231, 126, 255, 255, 255] },
            nasty2: { attr: 71, bitmap: [126, 255, 255, 126, 60, 24, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 255, 255, 24, 24, 24, 60], // Magic Mushroom
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFFF....FFFFFF....FFFFFF...FW",
            "W...W........W..........W......W",
            "W...W..FFFF..W...FFFF...W..FFFFW",
            "W...W........W..........W......W",
            "W...W...FVVVVVVVVF......W......W",
            "W.FFW...CCCC..CCCC......W..FF..W",
            "W...W...................W......W",
            "W...W.FFFFFFFFFFFFFFFF..W......W",
            "W...W...................W......W",
            "W.FFFFF...FFFF....FFFF...FFFFF.W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 06: Crumbling Aqueduct
    // -------------------------------------------------------------------------
    {
        id: '06',
        file: 'Lost06_CrumblingAqueduct.asm',
        prefix: 'Lost06_CrumblingAqueduct',
        name: '       Crumbling Aqueduct       ',
        borderColor: 4,
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 4, col: 8, len: 15, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 3, col: 16, attr: 69 },
            { row: 11, col: 13, attr: 67 },
            { row: 11, col: 26, attr: 71 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 7,   // Walks on Row 9
            startCol: 11,
            minCol: 11,
            maxCol: 16,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(gargoyleF0, gargoyleF1, gargoyleF2, gargoyleF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 255, 129, 129, 129, 255, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 219, 165, 90, 66, 36, 16, 0] },
            wall: { attr: 22, bitmap: [255, 131, 131, 255, 248, 248, 248, 255] },
            conveyor: { attr: 69, bitmap: [255, 126, 60, 24, 24, 60, 126, 255] },
            nasty1: { attr: 65, bitmap: [16, 40, 68, 130, 254, 255, 255, 255] },
            nasty2: { attr: 71, bitmap: [255, 126, 90, 36, 24, 0, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 153, 165, 165, 153, 126, 60], // Roman Coin
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF....................FFFF.W",
            "W..............................W",
            "W.FFCCCCVVVVVVVVVVVVVVVCCCCFF..W",
            "W...FF....................FF...W",
            "W.....FFFF............FFFF.....W",
            "W..............................W",
            "W.FFF...WW....WW....WW....FFF..W",
            "W.......WW.FFFFFFWW.WW.........W",
            "W.FFFFF.WW.FFFFFFWW.WW...FFFFFFW",
            "W.......WW........WW.WW........W",
            "W...CCCCWW..CCCC..WW.WW.CCCC...W",
            "W.FFFFFFWW........WW.WW.FFFFFF.W",
            "W.FFFFFFWW........WW.WW.FFFFFF.W",
            "W.FFFFFFWW!!!!!!!!WW!WW!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 07: The Clockwork Core
    // -------------------------------------------------------------------------
    {
        id: '07',
        file: 'Lost07_TheClockworkCore.asm',
        prefix: 'Lost07_TheClockworkCore',
        name: '       The Clockwork Core       ',
        borderColor: 1, // Black/Dark
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 8, len: 13, dir: 0 },
        items: [
            { row: 1, col: 4, attr: 70 },
            { row: 1, col: 27, attr: 70 },
            { row: 5, col: 15, attr: 68 },
            { row: 9, col: 12, attr: 67 },
            { row: 9, col: 20, attr: 71 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 6,   // Walks on Row 8
            startCol: 10,
            minCol: 6,
            maxCol: 26,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(clockworkF0, clockworkF1, clockworkF2, clockworkF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 195, 195, 255, 231, 231, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 129, 189, 165, 90, 36, 24, 0] },
            wall: { attr: 19, bitmap: [255, 129, 165, 129, 129, 165, 129, 255] },
            conveyor: { attr: 68, bitmap: [255, 0, 255, 0, 255, 0, 255, 0] },
            nasty1: { attr: 66, bitmap: [129, 66, 36, 24, 24, 36, 66, 129] },
            nasty2: { attr: 71, bitmap: [255, 126, 60, 24, 24, 60, 126, 255] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 219, 255, 219, 126, 60, 0], // Brass Cog
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W...FFF........FFFF........FFF.W",
            "W..............^..^............W",
            "W.FFF....FFFFFFFFFFFFFFFF....FFW",
            "W..............................W",
            "W......FVVVVVVVVVVVVVVF........W",
            "W..FFFF....................FFFFW",
            "W.....FFFFFFFFFFFFFFFFFFFFFF...W",
            "W..............................W",
            "W.FFF......CCCC....CCCC......FFW",
            "W....FFFFF..............FFFFF..W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    }
];

module.exports = roomsPart1;
