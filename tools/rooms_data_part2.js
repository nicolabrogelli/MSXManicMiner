// rooms_data_part2.js - Rooms 08 to 15
const { build8Frames } = require('./sprite_helpers');

function makeFrames(f0, f1, f2, f3) {
    return build8Frames(f0, f1, f2, f3);
}

// Skeleton guardian frames (Room 08)
const skeletonF0 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x09, 0x90, 0x0F, 0xF0, 0x07, 0xE0, 0x03, 0xC0, 0x0F, 0xF0, 0x1F, 0xF8,
    0x1B, 0xD8, 0x03, 0xC0, 0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x70, 0x0E
];
const skeletonF1 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x09, 0x90, 0x0F, 0xF0, 0x07, 0xE0, 0x03, 0xC0, 0x0F, 0xF0, 0x1F, 0xF8,
    0x1B, 0xD8, 0x03, 0xC0, 0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x1C, 0x38, 0x1C, 0x38
];
const skeletonF2 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x09, 0x90, 0x0F, 0xF0, 0x07, 0xE0, 0x03, 0xC0, 0x0F, 0xF0, 0x1F, 0xF8,
    0x1B, 0xD8, 0x03, 0xC0, 0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x0E, 0x70, 0x07, 0xE0
];
const skeletonF3 = skeletonF1;

// Homunculus / Lab creature frames (Room 09)
const homunculusF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x1A, 0x58, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x42, 0x81, 0x81, 0x42
];
const homunculusF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x1A, 0x58, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x24, 0x24, 0x18, 0x18, 0x18, 0x18
];
const homunculusF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x1A, 0x58, 0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC,
    0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x24, 0x24, 0x42, 0x42, 0x81, 0x42, 0x42, 0x81
];
const homunculusF3 = homunculusF1;

// Steam elemental frames (Room 10)
const steamF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x78, 0x1E, 0x7E, 0x7E, 0x7F, 0xFE,
    0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x78, 0x1E, 0x30, 0x0C, 0x60, 0x06, 0x40, 0x02
];
const steamF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x78, 0x1E, 0x7E, 0x7E, 0x7F, 0xFE,
    0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x78, 0x1E, 0x18, 0x18, 0x18, 0x18, 0x10, 0x08
];
const steamF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x78, 0x1E, 0x7E, 0x7E, 0x7F, 0xFE,
    0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x7E, 0x7E, 0x78, 0x1E, 0x0C, 0x30, 0x06, 0x60, 0x02, 0x40
];
const steamF3 = steamF1;

// Security drone frames (Room 11)
const droneF0 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7F, 0xFE, 0x71, 0x8E, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC, 0x7F, 0xFE, 0x66, 0x66, 0x42, 0x42, 0x81, 0x81, 0x81, 0x81
];
const droneF1 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7F, 0xFE, 0x71, 0x8E, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC, 0x7F, 0xFE, 0x66, 0x66, 0x24, 0x24, 0x42, 0x42, 0x42, 0x42
];
const droneF2 = [
    0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7F, 0xFE, 0x71, 0x8E, 0x7F, 0xFE, 0x7F, 0xFE, 0x3F, 0xFC,
    0x1F, 0xF8, 0x0F, 0xF0, 0x3F, 0xFC, 0x7F, 0xFE, 0x66, 0x66, 0x42, 0x42, 0x24, 0x24, 0x18, 0x18
];
const droneF3 = droneF1;

// Abyss demon frames (Room 12)
const demonF0 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7D, 0xBE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8,
    0x3F, 0xFC, 0x7F, 0xFE, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x30, 0x0C, 0x60, 0x06, 0x40, 0x02
];
const demonF1 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7D, 0xBE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8,
    0x3F, 0xFC, 0x7F, 0xFE, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x10, 0x08
];
const demonF2 = [
    0x06, 0x60, 0x0F, 0xF0, 0x1F, 0xF8, 0x3F, 0xFC, 0x7D, 0xBE, 0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8,
    0x3F, 0xFC, 0x7F, 0xFE, 0x7E, 0x7E, 0x3C, 0x3C, 0x18, 0x18, 0x0C, 0x30, 0x06, 0x60, 0x02, 0x40
];
const demonF3 = demonF1;

// Emerald beetle frames (Room 13)
const beetleF0 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x44, 0x44, 0x88, 0x88, 0x80, 0x08
];
const beetleF1 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x22, 0x22, 0x44, 0x44, 0x08, 0x80
];
const beetleF2 = [
    0x03, 0xC0, 0x07, 0xE0, 0x0F, 0xF0, 0x1E, 0x78, 0x3F, 0xFC, 0x7F, 0xFE, 0x7B, 0xDE, 0x7B, 0xDE,
    0x7F, 0xFE, 0x3F, 0xFC, 0x1F, 0xF8, 0x3F, 0xFC, 0x66, 0x66, 0x44, 0x44, 0x22, 0x22, 0x40, 0x04
];
const beetleF3 = beetleF1;

// Station master frames (Room 14)
const stationMasterF0 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x1C, 0x38, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0, 0x0F, 0xF0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x38, 0x1C, 0x70, 0x0E
];
const stationMasterF1 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x1C, 0x38, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0, 0x0F, 0xF0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x1C, 0x38, 0x1C, 0x38
];
const stationMasterF2 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x1C, 0x38, 0x1F, 0xF8, 0x0F, 0xF0, 0x07, 0xE0, 0x0F, 0xF0,
    0x1F, 0xF8, 0x3F, 0xFC, 0x3F, 0xFC, 0x1F, 0xF8, 0x0E, 0x70, 0x1C, 0x38, 0x0E, 0x70, 0x07, 0xE0
];
const stationMasterF3 = stationMasterF1;

// Abyssal Titan frames (Room 15)
const titanF0 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x39, 0x9C, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0xFF, 0xFF,
    0xFF, 0xFF, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x38, 0x1C, 0x70, 0x0E
];
const titanF1 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x39, 0x9C, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0xFF, 0xFF,
    0xFF, 0xFF, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x1C, 0x38, 0x1C, 0x38
];
const titanF2 = [
    0x07, 0xE0, 0x0F, 0xF0, 0x1F, 0xF8, 0x39, 0x9C, 0x3F, 0xFC, 0x7F, 0xFE, 0x7F, 0xFE, 0xFF, 0xFF,
    0xFF, 0xFF, 0x7F, 0xFE, 0x3F, 0xFC, 0x1E, 0x78, 0x3C, 0x3C, 0x3C, 0x3C, 0x0E, 0x70, 0x07, 0xE0
];
const titanF3 = titanF1;

const roomsPart2 = [
    // -------------------------------------------------------------------------
    // ROOM 08: Echoing Catacombs
    // -------------------------------------------------------------------------
    {
        id: '08',
        file: 'Lost08_EchoingCatacombs.asm',
        prefix: 'Lost08_EchoingCatacombs',
        name: '       Echoing Catacombs        ',
        borderColor: 1, // Black
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 71 },
        conveyor: { row: 6, col: 12, len: 8, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 71 },
            { row: 1, col: 28, attr: 71 },
            { row: 5, col: 15, attr: 68 },
            { row: 10, col: 11, attr: 67 },
            { row: 10, col: 19, attr: 70 }
        ],
        guardian: {
            attr: 71, // White bright
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 5,
            maxCol: 25,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(skeletonF0, skeletonF1, skeletonF2, skeletonF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 71, bitmap: [255, 255, 129, 129, 129, 129, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 219, 165, 90, 66, 36, 18, 0] },
            wall: { attr: 22, bitmap: [255, 129, 165, 129, 153, 129, 129, 255] },
            conveyor: { attr: 68, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 70, bitmap: [36, 36, 90, 90, 165, 165, 255, 255] },
            nasty2: { attr: 69, bitmap: [255, 126, 60, 24, 0, 16, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 153, 255, 126, 90, 60, 0], // Skull
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF......FFFF...FFFF......FFW",
            "W.......W..............W.......W",
            "W...FFFFW.FFFFFFFFFFFF.WFFFF...W",
            "W.......W..............W.......W",
            "W.......W..FVVVVVVVVF..W.......W",
            "W.FFFF..W..CCCC..CCCC..W..FFFFFW",
            "W.......W..............W.......W",
            "W...FFFFFFFFFFFFFFFFFFFFFFFF...W",
            "W..............................W",
            "W.FFFFF...FFFF....FFFF...FFFFF.W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 09: The Lost Laboratory (ERLENMEYER FLASK SHAPE)
    // -------------------------------------------------------------------------
    {
        id: '09',
        file: 'Lost09_TheLostLaboratory.asm',
        prefix: 'Lost09_TheLostLaboratory',
        name: '      The Lost Laboratory       ',
        borderColor: 5, // Cyan
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 69 },
        conveyor: { row: 6, col: 9, len: 5, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 69 },
            { row: 1, col: 28, attr: 69 },
            { row: 7, col: 15, attr: 68 }, // Inside the flask belly!
            { row: 10, col: 12, attr: 67 },
            { row: 10, col: 19, attr: 70 }
        ],
        guardian: {
            attr: 68, // Green bright
            row: 7,   // Walks on Row 9
            startCol: 11,
            minCol: 10,
            maxCol: 21,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(homunculusF0, homunculusF1, homunculusF2, homunculusF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 69, bitmap: [255, 255, 195, 195, 195, 255, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 165, 165, 90, 90, 36, 24, 0] },
            wall: { attr: 21, bitmap: [255, 137, 137, 255, 145, 145, 145, 255] },
            conveyor: { attr: 68, bitmap: [240, 102, 240, 102, 0, 153, 255, 0] },
            nasty1: { attr: 66, bitmap: [0, 36, 90, 189, 126, 255, 255, 255] },
            nasty2: { attr: 70, bitmap: [24, 24, 60, 60, 24, 24, 0, 24] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [24, 24, 60, 60, 126, 255, 255, 126], // Erlenmeyer Flask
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
            "W...FFFFF.....W..W.....FFFFF...W",
            "W.............W..W.............W",
            "W.......FVVVVVW..WVVVVVF.......W",
            "W.FFFF.....W........W.....FFFF.W",
            "W........W............W........W",
            "W...FFFFFWFFFFFFFFFFFFWFFFFF...W",
            "W..............................W",
            "W.FFFFF....CCCC..CCCC....FFFFF.W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 10: Toxic Steam Vents
    // -------------------------------------------------------------------------
    {
        id: '10',
        file: 'Lost10_ToxicSteamVents.asm',
        prefix: 'Lost10_ToxicSteamVents',
        name: '       Toxic Steam Vents        ',
        borderColor: 3, // Green
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 13, len: 7, dir: 1 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 16, attr: 68 },
            { row: 10, col: 15, attr: 67 },
            { row: 11, col: 27, attr: 71 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 7,   // Walks on Row 9
            startCol: 12,
            minCol: 9,
            maxCol: 20,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(steamF0, steamF1, steamF2, steamF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 170, 255, 85, 255, 170, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 129, 165, 90, 66, 36, 24, 0] },
            wall: { attr: 19, bitmap: [219, 219, 255, 219, 219, 255, 219, 219] },
            conveyor: { attr: 68, bitmap: [255, 126, 60, 24, 24, 60, 126, 255] },
            nasty1: { attr: 66, bitmap: [36, 90, 165, 255, 126, 255, 255, 255] },
            nasty2: { attr: 71, bitmap: [126, 255, 219, 126, 60, 24, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 157, 185, 185, 157, 126, 60], // Pressure Gauge
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF.......FFFFFFFF.......FFFW",
            "W.......^...............^......W",
            "W...FFFFWW...FFFFFFFF...WWFFFF.W",
            "W.......WW..............WW.....W",
            "W.......WW..FVVVVVVVF...WW.....W",
            "W.FFFF..WW..CCCC.CCCC...WW.FFFFW",
            "W.......WW..............WW.....W",
            "W...FFFFWWFFFFFFFFFFFFFFWWFFFF.W",
            "W.......WW..............WW.....W",
            "W.FFFF..WW...CCCCCCCCC..WW.FFFFW",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 11: The Subterranean Vault
    // -------------------------------------------------------------------------
    {
        id: '11',
        file: 'Lost11_TheSubterraneanVault.asm',
        prefix: 'Lost11_TheSubterraneanVault',
        name: '     The Subterranean Vault     ',
        borderColor: 4, // Blue
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 9, len: 14, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 15, attr: 68 },
            { row: 10, col: 12, attr: 67 },
            { row: 10, col: 19, attr: 71 }
        ],
        guardian: {
            attr: 71, // White bright
            row: 7,   // Walks on Row 9
            startCol: 12,
            minCol: 10,
            maxCol: 21,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(droneF0, droneF1, droneF2, droneF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 71, bitmap: [255, 255, 219, 219, 219, 255, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 129, 66, 36, 24, 16, 8, 0] },
            wall: { attr: 22, bitmap: [255, 129, 165, 165, 165, 165, 129, 255] },
            conveyor: { attr: 68, bitmap: [255, 153, 153, 255, 153, 153, 255, 0] },
            nasty1: { attr: 69, bitmap: [66, 165, 90, 36, 90, 165, 255, 255] },
            nasty2: { attr: 66, bitmap: [255, 255, 24, 24, 24, 24, 24, 24] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [126, 255, 219, 255, 126, 255, 219, 255], // Gold Bullion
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
            "W.FFFF.......CCCCCCCC......FFFFW",
            "W.......WW..............WW.....W",
            "W...FFFFWWFFFFFFFFFFFFFFWWFFFF.W",
            "W.......WW..............WW.....W",
            "W.FFFF..WW...CCCC.CCCC..WW.FFFFW",
            "W.......WW..............WW.....W",
            "W.FFFFFFWW..............WW.FFFFW",
            "W.FFFFFFWW..............WW.FFFFW",
            "W.FFFFFFWW!!!!!!!!!!!!!!WW!FFFFW"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 12: Chasm of Despair
    // -------------------------------------------------------------------------
    {
        id: '12',
        file: 'Lost12_ChasmOfDespair.asm',
        prefix: 'Lost12_ChasmOfDespair',
        name: '        Chasm of Despair        ',
        borderColor: 1, // Black
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 12, len: 9, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 15, attr: 68 },
            { row: 10, col: 12, attr: 67 },
            { row: 10, col: 20, attr: 71 }
        ],
        guardian: {
            attr: 66, // Bright Red
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 4,
            maxCol: 26,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(demonF0, demonF1, demonF2, demonF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 231, 129, 129, 129, 231, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 189, 90, 36, 24, 16, 0, 0] },
            wall: { attr: 18, bitmap: [170, 85, 195, 60, 170, 85, 195, 60] },
            conveyor: { attr: 68, bitmap: [255, 129, 66, 36, 36, 66, 129, 255] },
            nasty1: { attr: 66, bitmap: [16, 40, 68, 130, 68, 130, 255, 255] },
            nasty2: { attr: 71, bitmap: [255, 255, 126, 60, 24, 24, 0, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [24, 60, 126, 255, 255, 126, 60, 24], // Dark Soul Tear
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
            "W...^......................^...W",
            "W.FFFF....................FFFF.W",
            "W..............................W",
            "W..........FVVVVVVVVVF.........W",
            "W.FFFF....................FFFF.W",
            "W.......CC....CC....CC....CC...W",
            "W..FFFFFFFFFFFFFFFFFFFFFFFFFF..W",
            "W..............................W",
            "W.FFFF.....CCC........CCC..FFFFW",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 13: The Emerald Cavern
    // -------------------------------------------------------------------------
    {
        id: '13',
        file: 'Lost13_TheEmeraldCavern.asm',
        prefix: 'Lost13_TheEmeraldCavern',
        name: '       The Emerald Cavern       ',
        borderColor: 3, // Green
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 6, col: 8, len: 13, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 68 },
            { row: 1, col: 28, attr: 68 },
            { row: 5, col: 15, attr: 69 },
            { row: 10, col: 11, attr: 70 },
            { row: 10, col: 20, attr: 71 }
        ],
        guardian: {
            attr: 68, // Green bright
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 5,
            maxCol: 24,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(beetleF0, beetleF1, beetleF2, beetleF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 68, bitmap: [255, 189, 219, 231, 219, 189, 255, 0] },
            crumble: { attr: 70, bitmap: [255, 219, 165, 90, 66, 36, 24, 0] },
            wall: { attr: 20, bitmap: [186, 219, 170, 85, 186, 219, 170, 85] },
            conveyor: { attr: 69, bitmap: [231, 126, 60, 24, 24, 60, 126, 231] },
            nasty1: { attr: 67, bitmap: [24, 60, 126, 255, 126, 255, 255, 255] },
            nasty2: { attr: 71, bitmap: [255, 255, 126, 60, 60, 24, 24, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 255, 255, 126, 60, 24, 0], // Faceted Emerald
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF......FFFFFFFF......FFFF.W",
            "W...........^......^...........W",
            "W....FFFFF............FFFFF....W",
            "W..............................W",
            "W......FVVVVVVVVVVVVVVF........W",
            "W.FFFF....CCCC....CCCC....FFFF.W",
            "W..............................W",
            "W....FFFFFFFFFFFFFFFFFFFFF.....W",
            "W..............................W",
            "W.FFFFF...CCCC....CCCC...FFFFF.W",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 14: Forgotten Train Station
    // -------------------------------------------------------------------------
    {
        id: '14',
        file: 'Lost14_ForgottenTrainStation.asm',
        prefix: 'Lost14_ForgottenTrainStation',
        name: '    Forgotten Train Station     ',
        borderColor: 2, // Dark Red
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 70 },
        conveyor: { row: 11, col: 4, len: 24, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 70 },
            { row: 1, col: 28, attr: 70 },
            { row: 5, col: 16, attr: 71 },
            { row: 10, col: 12, attr: 67 },
            { row: 10, col: 20, attr: 69 }
        ],
        guardian: {
            attr: 70, // Yellow bright
            row: 4,   // Walks on Row 6 passenger platform!
            startCol: 10,
            minCol: 4,
            maxCol: 26,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(stationMasterF0, stationMasterF1, stationMasterF2, stationMasterF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 70, bitmap: [255, 255, 189, 189, 189, 255, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 129, 165, 90, 66, 36, 24, 0] },
            wall: { attr: 22, bitmap: [255, 130, 130, 255, 244, 244, 244, 255] },
            conveyor: { attr: 71, bitmap: [255, 0, 255, 126, 126, 255, 0, 255] },
            nasty1: { attr: 69, bitmap: [129, 66, 36, 24, 24, 36, 66, 255] },
            nasty2: { attr: 66, bitmap: [255, 60, 126, 153, 153, 126, 60, 24] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [60, 126, 157, 185, 185, 157, 126, 60], // Pocket Watch
        graphicElement: [
            24, 60, 126, 255, 255, 126, 60, 24,
            24, 60, 126, 255, 255, 126, 60, 24,
            0, 24, 60, 126, 126, 60, 24, 0,
            0, 0, 24, 60, 60, 24, 0, 0
        ],
        art: [
            "WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW",
            "W..............................W",
            "W.FFFF...FFFFFFFFFFFFFF...FFFF.W",
            "W........^............^........W",
            "W...FFFF................FFFF...W",
            "W..............................W",
            "W.FFFFFFFFFFFFFFFFFFFFFFFFFFFFFW",
            "W.......CCCC........CCCC.......W",
            "W.......W..............W.......W",
            "W.FFFF..W..............W..FFFF.W",
            "W.......W..............W.......W",
            "W.FFVVVVVVVVVVVVVVVVVVVVVVVVFF.W",
            "W.FF........................FF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    },

    // -------------------------------------------------------------------------
    // ROOM 15: The Abyssal Rift (FINALE)
    // -------------------------------------------------------------------------
    {
        id: '15',
        file: 'Lost15_TheAbyssalRift.asm',
        prefix: 'Lost15_TheAbyssalRift',
        name: '        The Abyssal Rift        ',
        borderColor: 1, // Black
        initialAir: 60,
        gameClock: 252,
        willy: { row: 13, col: 2, dir: 0 },
        portal: { row: 13, col: 28, attr: 71 }, // Glowing final portal!
        conveyor: { row: 6, col: 9, len: 13, dir: 0 },
        items: [
            { row: 1, col: 3, attr: 71 },
            { row: 1, col: 28, attr: 71 },
            { row: 5, col: 15, attr: 69 },
            { row: 10, col: 11, attr: 67 },
            { row: 10, col: 21, attr: 70 }
        ],
        guardian: {
            attr: 71, // White bright
            row: 7,   // Walks on Row 9
            startCol: 8,
            minCol: 5,
            maxCol: 24,
            animMask: 96,
            initialFrame: 0
        },
        guardianFrames: makeFrames(titanF0, titanF1, titanF2, titanF3),
        tiles: {
            background: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] },
            floor: { attr: 71, bitmap: [255, 255, 129, 129, 129, 255, 255, 0] },
            crumble: { attr: 67, bitmap: [255, 189, 90, 36, 24, 16, 0, 0] },
            wall: { attr: 17, bitmap: [195, 231, 126, 60, 60, 126, 231, 195] },
            conveyor: { attr: 69, bitmap: [255, 126, 60, 24, 24, 60, 126, 255] },
            nasty1: { attr: 65, bitmap: [0, 66, 129, 189, 126, 255, 255, 255] },
            nasty2: { attr: 70, bitmap: [24, 60, 126, 255, 126, 60, 24, 0] },
            extra: { attr: 0, bitmap: [0, 0, 0, 0, 0, 0, 0, 0] }
        },
        itemGraphic: [24, 60, 126, 255, 255, 126, 60, 24], // Cosmic Stellar Crystal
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
            "W.FFFF.......CCCC..CCCC....FFFFW",
            "W..............................W",
            "W....FFFFFFFFFFFFFFFFFFFFF.....W",
            "W..............................W",
            "W.FFFFF...CCC........CCC..FFFFFW",
            "W..............................W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF................FFFFFF.W",
            "W.FFFFFF!!!!!!!!!!!!!!!!FFFFFF.W"
        ]
    }
];

module.exports = roomsPart2;
