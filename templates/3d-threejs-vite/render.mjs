import {mkdir} from 'node:fs/promises';
import {spawn} from 'node:child_process';
import puppeteer from 'puppeteer';

const PORT = 5173;
const BASE = `http://localhost:${PORT}`;

const server = spawn('npx', ['vite', '--port', String(PORT), '--strictPort'], {stdio: 'inherit'});
const wait = (ms) => new Promise((r) => setTimeout(r, ms));

async function waitForServer() {
  for (let i = 0; i < 50; i++) {
    try { const r = await fetch(BASE); if (r.ok) return; } catch {}
    await wait(200);
  }
  throw new Error('Vite server did not start');
}

try {
  await waitForServer();
  await mkdir('frames', {recursive: true});
  const browser = await puppeteer.launch({headless: 'new'});
  const page = await browser.newPage();
  await page.goto(BASE, {waitUntil: 'networkidle0'});
  const {fps, duration, width, height} = await page.evaluate(() => window.__RENDER__);
  await page.setViewport({width, height});

  const total = Math.floor(fps * duration);
  for (let i = 0; i < total; i++) {
    const t = i / fps;
    await page.evaluate((time) => window.__RENDER__.renderAtTime(time), t);
    const name = String(i).padStart(4, '0');
    await page.screenshot({path: `frames/frame_${name}.png`});
    if (i % fps === 0) console.log(`rendered ${i}/${total}`);
  }
  await browser.close();
  console.log('Frames ready. Run: npm run render:mp4');
} finally {
  server.kill('SIGTERM');
}
