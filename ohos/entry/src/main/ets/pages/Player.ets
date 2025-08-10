import { Video, Button, Text, Column, Row, Stack, Image } from '@kit.ArkUI';
import { Movie } from '../models/Movie';
import { VideoController } from '../controllers/VideoController';

@Entry
@Component
struct Player {
  @State currentMovie: Movie | null = null;
  @State isPlaying: boolean = false;
  @State currentTime: number = 0;
  @State duration: number = 0;
  @State showControls: boolean = true;
  
  private videoController: VideoController = new VideoController();
  private videoRef: VideoController = new VideoController();

  aboutToAppear() {
    // 获取传递的电影参数
    const params = router.getParams();
    if (params && params['movie']) {
      this.currentMovie = params['movie'] as Movie;
    }
  }

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Button('←')
          .width(40)
          .height(40)
          .fontSize(20)
          .onClick(() => {
            router.back();
          })
        
        Text(this.currentMovie?.title || '播放器')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .height(60)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#000')

      // 视频播放器
      Video({
        src: this.currentMovie?.playUrl || '',
        controller: this.videoController
      })
        .width('100%')
        .height('60%')
        .objectFit(ImageFit.Contain)
        .onStart(() => {
          this.isPlaying = true;
        })
        .onPause(() => {
          this.isPlaying = false;
        })
        .onFinish(() => {
          this.isPlaying = false;
        })
        .onUpdate((event) => {
          this.currentTime = event.time;
        })
        .onPrepared((event) => {
          this.duration = event.duration;
        })

      // 播放控制按钮
      Row() {
        Button(this.isPlaying ? '暂停' : '播放')
          .width(80)
          .height(40)
          .onClick(() => {
            if (this.isPlaying) {
              this.videoController.pause();
            } else {
              this.videoController.start();
            }
          })
        
        Button('全屏')
          .width(80)
          .height(40)
          .onClick(() => {
            this.videoController.requestFullscreen();
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceEvenly)
      .margin({ top: 20 })

      // 进度条
      Column() {
        Text(`进度: ${this.formatTime(this.currentTime)} / ${this.formatTime(this.duration)}`)
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 8 })
        
        // 这里可以添加自定义进度条组件
      }
      .width('100%')
      .padding(16)

      // 电影信息
      if (this.currentMovie) {
        Column() {
          Text('影片信息')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 16 })
          
          Row() {
            Image(this.currentMovie.poster || '')
              .width(100)
              .height(150)
              .borderRadius(8)
              .alt('电影海报')
            
            Column() {
              Text(this.currentMovie.title)
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .margin({ bottom: 8 })
              
              Text(`年份: ${this.currentMovie.year || '未知'}`)
                .fontSize(14)
                .margin({ bottom: 4 })
              
              Text(`类型: ${this.currentMovie.type || '未知'}`)
                .fontSize(14)
                .margin({ bottom: 8 })
              
              Text(this.currentMovie.description || '暂无简介')
                .fontSize(14)
                .fontColor('#666')
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Start)
            .margin({ left: 16 })
          }
        }
        .width('100%')
        .padding(16)
        .backgroundColor('#f5f5f5')
        .margin({ top: 20 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000')
  }

  private formatTime(seconds: number): string {
    const minutes = Math.floor(seconds / 60);
    const remainingSeconds = Math.floor(seconds % 60);
    return `${minutes.toString().padStart(2, '0')}:${remainingSeconds.toString().padStart(2, '0')}`;
  }
}