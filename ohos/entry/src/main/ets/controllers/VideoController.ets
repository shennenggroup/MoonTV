import media from '@kit.MediaKit';

export class VideoController {
  private avPlayer: media.AVPlayer | null = null;
  private isInitialized: boolean = false;

  constructor() {
    this.initPlayer();
  }

  private async initPlayer() {
    try {
      this.avPlayer = await media.createAVPlayer();
      this.isInitialized = true;
      console.log('视频播放器初始化成功');
    } catch (error) {
      console.error('视频播放器初始化失败:', error);
    }
  }

  /**
   * 设置视频源
   */
  setSource(url: string) {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.url = url;
      console.log('设置视频源:', url);
    } catch (error) {
      console.error('设置视频源失败:', error);
    }
  }

  /**
   * 开始播放
   */
  start() {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.play();
      console.log('开始播放视频');
    } catch (error) {
      console.error('开始播放失败:', error);
    }
  }

  /**
   * 暂停播放
   */
  pause() {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.pause();
      console.log('暂停播放视频');
    } catch (error) {
      console.error('暂停播放失败:', error);
    }
  }

  /**
   * 停止播放
   */
  stop() {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.stop();
      console.log('停止播放视频');
    } catch (error) {
      console.error('停止播放失败:', error);
    }
  }

  /**
   * 跳转到指定时间
   */
  seekTo(time: number) {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.seek(time);
      console.log('跳转到时间:', time);
    } catch (error) {
      console.error('跳转失败:', error);
    }
  }

  /**
   * 设置播放速度
   */
  setPlaybackSpeed(speed: number) {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.rate = speed;
      console.log('设置播放速度:', speed);
    } catch (error) {
      console.error('设置播放速度失败:', error);
    }
  }

  /**
   * 设置音量
   */
  setVolume(volume: number) {
    if (!this.isInitialized || !this.avPlayer) {
      console.error('播放器未初始化');
      return;
    }

    try {
      this.avPlayer.volume = volume;
      console.log('设置音量:', volume);
    } catch (error) {
      console.error('设置音量失败:', error);
    }
  }

  /**
   * 请求全屏
   */
  requestFullscreen() {
    // 鸿蒙系统的全屏控制需要通过系统API实现
    console.log('请求全屏播放');
  }

  /**
   * 释放资源
   */
  release() {
    if (this.avPlayer) {
      try {
        this.avPlayer.release();
        this.avPlayer = null;
        this.isInitialized = false;
        console.log('释放播放器资源');
      } catch (error) {
        console.error('释放播放器资源失败:', error);
      }
    }
  }

  /**
   * 获取当前播放状态
   */
  getPlaybackState(): string {
    if (!this.isInitialized || !this.avPlayer) {
      return '未初始化';
    }

    try {
      const state = this.avPlayer.state;
      switch (state) {
        case 'idle':
          return '空闲';
        case 'prepared':
          return '已准备';
        case 'playing':
          return '播放中';
        case 'paused':
          return '已暂停';
        case 'completed':
          return '播放完成';
        case 'stopped':
          return '已停止';
        case 'error':
          return '错误';
        default:
          return '未知状态';
      }
    } catch (error) {
      console.error('获取播放状态失败:', error);
      return '未知状态';
    }
  }
}