import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';

test('valid user sees the products page', async ({ page }) => {
  const login = new LoginPage(page);
  await login.open();
  await login.login('standard_user', 'secret_sauce');
  await expect(page.getByText('Products')).toBeVisible();
});

test('locked user sees an error', async ({ page }) => {
  const login = new LoginPage(page);
  await login.open();
  await login.login('locked_out_user', 'secret_sauce');
  await expect(page.getByText('locked out')).toBeVisible();
});