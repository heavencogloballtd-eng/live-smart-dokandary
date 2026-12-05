const { app, BrowserWindow } = require('electron');
const path = require('path');
function createWindow(){
 const win = new BrowserWindow({
  width: 1280, height: 850, show: false, autoHideMenuBar: true,
  icon: path.join(__dirname,'app-icon.ico'),
  webPreferences:{ contextIsolation:true, nodeIntegration:false }
 });
 win.maximize();
 win.setFullScreen(true);
 win.loadFile(path.join(__dirname,'www','index.html'));
 win.once('ready-to-show',()=>win.show());
}
app.whenReady().then(createWindow);
app.on('window-all-closed',()=>{if(process.platform!=='darwin')app.quit();});
