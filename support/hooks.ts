import { Before, After, BeforeAll, AfterAll, setDefaultTimeout } from '@cucumber/cucumber';
import { chromium, Browser, BrowserContext } from '@playwright/test';

let browser: Browser;
setDefaultTimeout(60000);

BeforeAll(async function () {
    browser = await chromium.launch({ headless: false }); // Ponlo en true si no quieres ver la ventana
});

Before(async function () {
  // En tu Before(async function...)
this.context = await browser.newContext({
    permissions: ['geolocation'], // Evita que aparezca el pop-up de ubicación
    geolocation: { latitude: -33.4489, longitude: -70.6693 } // Santiago, Chile
});
    this.page = await this.context.newPage();
});

After(async function () {
    if (this.page) await this.page.close();
    if (this.context) await this.context.close();
});

AfterAll(async function () {
    if (browser) await browser.close();
});