import { test, expect } from '@playwright/test';

// Replace this with a recording from: npx playwright codegen https://vodlix.com
// Then save the generated code here as a new spec file.

test('homepage loads', async ({ page }) => {
  await page.goto('/');
  await expect(page).toHaveTitle(/Vodlix/i);
});
