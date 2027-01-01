import { cp, mkdir } from 'node:fs/promises';

await mkdir('public/documents', { recursive: true });
await cp('documents', 'public/documents', { recursive: true });
