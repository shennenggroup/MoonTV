import UIAbility from '@kit.AbilityKit';
import window from '@kit.ArkUI';
import Want from '@kit.AbilityKit';
import AbilityConstant from '@kit.AbilityKit';

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam) {
    console.log('[Lifecycle] onCreate');
  }

  onDestroy() {
    console.log('[Lifecycle] onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage) {
    console.log('[Lifecycle] onWindowStageCreate');

    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        console.error('Failed to load content. Cause: ' + JSON.stringify(err));
        return;
      }
      console.log('Succeeded in loading content.');
    });
  }

  onWindowStageDestroy() {
    console.log('[Lifecycle] onWindowStageDestroy');
  }

  onForeground() {
    console.log('[Lifecycle] onForeground');
  }

  onBackground() {
    console.log('[Lifecycle] onBackground');
  }
}