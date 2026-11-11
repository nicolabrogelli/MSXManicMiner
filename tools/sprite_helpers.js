const fs = require('fs');
const path = require('path');

function reverse8Bits(b) {
    let res = 0;
    for (let i = 0; i < 8; i++) {
        if ((b >> i) & 1) {
            res |= (1 << (7 - i));
        }
    }
    return res;
}

function flipFrameX(frame16x16) {
    const flipped = [];
    for (let row = 0; row < 16; row++) {
        const leftByte = frame16x16[row * 2];
        const rightByte = frame16x16[row * 2 + 1];
        flipped.push(reverse8Bits(rightByte));
        flipped.push(reverse8Bits(leftByte));
    }
    return flipped;
}

function build8Frames(f0, f1, f2, f3) {
    const f4 = flipFrameX(f0);
    const f5 = flipFrameX(f1);
    const f6 = flipFrameX(f2);
    const f7 = flipFrameX(f3);
    return [...f0, ...f1, ...f2, ...f3, ...f4, ...f5, ...f6, ...f7];
}

function formatBytes(arr) {
    let res = "";
    for (let i = 0; i < arr.length; i += 8) {
        const slice = arr.slice(i, i + 8);
        res += `\tDEFB ${slice.join(',')}\n`;
    }
    return res;
}

// Export helpers
module.exports = {
    reverse8Bits,
    flipFrameX,
    build8Frames,
    formatBytes
};
