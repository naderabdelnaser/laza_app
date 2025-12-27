const { remote } = require('webdriverio');

const caps = {
  platformName: "Android",
  deviceName: "Android Emulator",
  automationName: "UiAutomator2",
  app: process.cwd() + "/build/app/outputs/flutter-apk/app-debug.apk",
  appPackage: "com.example.laza_app",
  appActivity: ".MainActivity",
  autoGrantPermissions: true
};

(async () => {
  const driver = await remote({
    path: '/wd/hub',
    port: 4723,
    capabilities: caps
  });

  try {
    // فتح أول منتج
    const firstProduct = await driver.$('android.widget.ImageView');
    await firstProduct.click();

    // Add to Cart
    const addToCart = await driver.$('android.widget.Button');
    await addToCart.click();

    // رجوع
    await driver.back();

    // افتح Cart من Drawer
    await driver.$('android.widget.ImageButton').click();
    const cart = await driver.$('android.widget.TextView');
    await cart.click();

    console.log("Cart Test PASSED ✅");

  } catch (e) {
    console.log("Cart Test FAILED ❌", e);
  } finally {
    await driver.deleteSession();
  }
})();
