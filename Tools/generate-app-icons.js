const fs = require("fs");
const path = require("path");
const zlib = require("zlib");

const outputDir = path.join("AppleSeilspringzaehlerWatchApp", "Assets.xcassets", "AppIcon.appiconset");
const specs = [
  ["icon-notification-48.png", 48],
  ["icon-notification-83.png", 83],
  ["icon-launcher-58.png", 58],
  ["icon-launcher-87.png", 87],
  ["icon-long-look-88.png", 88],
  ["icon-quick-look-172.png", 172],
  ["icon-quick-look-196.png", 196],
  ["icon-marketing-1024.png", 1024],
];

function crc32(buffer) {
  let crc = ~0;
  for (const byte of buffer) {
    crc ^= byte;
    for (let i = 0; i < 8; i += 1) {
      crc = (crc >>> 1) ^ (0xedb88320 & -(crc & 1));
    }
  }
  return ~crc >>> 0;
}

function chunk(type, data) {
  const typeBuffer = Buffer.from(type);
  const length = Buffer.alloc(4);
  const crc = Buffer.alloc(4);
  length.writeUInt32BE(data.length, 0);
  crc.writeUInt32BE(crc32(Buffer.concat([typeBuffer, data])), 0);
  return Buffer.concat([length, typeBuffer, data, crc]);
}

function pixelFor(size, x, y) {
  const cx = size / 2;
  const cy = size / 2;
  const dx = x - cx;
  const dy = y - cy;
  const radius = Math.sqrt(dx * dx + dy * dy);
  const ring = size * 0.31;
  const ringWidth = Math.max(2, size * 0.045);
  const handleTop = y > size * 0.18 && y < size * 0.43;
  const leftHandle = Math.abs(x - size * 0.28) < size * 0.045 && handleTop;
  const rightHandle = Math.abs(x - size * 0.72) < size * 0.045 && handleTop;

  if (Math.abs(radius - ring) < ringWidth || leftHandle || rightHandle) {
    return [42, 220, 102, 255];
  }

  return [2, 2, 3, 255];
}

function png(size) {
  const rows = [];
  for (let y = 0; y < size; y += 1) {
    const row = Buffer.alloc(1 + size * 4);
    row[0] = 0;
    for (let x = 0; x < size; x += 1) {
      const [r, g, b, a] = pixelFor(size, x, y);
      const offset = 1 + x * 4;
      row[offset] = r;
      row[offset + 1] = g;
      row[offset + 2] = b;
      row[offset + 3] = a;
    }
    rows.push(row);
  }

  const header = Buffer.alloc(13);
  header.writeUInt32BE(size, 0);
  header.writeUInt32BE(size, 4);
  header[8] = 8;
  header[9] = 6;
  header[10] = 0;
  header[11] = 0;
  header[12] = 0;

  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk("IHDR", header),
    chunk("IDAT", zlib.deflateSync(Buffer.concat(rows))),
    chunk("IEND", Buffer.alloc(0)),
  ]);
}

fs.mkdirSync(outputDir, { recursive: true });

for (const [filename, size] of specs) {
  fs.writeFileSync(path.join(outputDir, filename), png(size));
  console.log(`Wrote ${filename}`);
}
