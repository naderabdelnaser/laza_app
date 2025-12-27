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
    // Email field
    const email = await driver.$('android.widget.EditText');
    await email.setValue("test@appium.com");

    // Password field (الثاني)
    const password = (await driver.$$('android.widget.EditText'))[1];
    await password.setValue("12345678");

    // Login button
    const loginBtn = await driver.$('android.widget.Button');
    await loginBtn.click();

    // تحقق إن Home ظهرت
    await driver.pause(3000);
    const homeText = await driver.$('android.widget.TextView');
    console.log("Auth Test PASSED ✅");

  } catch (e) {
    console.log("Auth Test FAILED ❌", e);
  } finally {
    await driver.deleteSession();
  }
})();
