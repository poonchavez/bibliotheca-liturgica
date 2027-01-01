import { defineCollection, z } from 'astro:content';
import { glob } from 'astro/loaders';

const documents = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './_documents' }),
  schema: z.object({
    title: z.string(),
    category: z.string(),
    language: z.string(),
    languageName: z.string(),
    format: z.string(),
    file: z.string(),
    description: z.string(),
    order: z.number().default(0),
  }),
});

export const collections = { documents };
