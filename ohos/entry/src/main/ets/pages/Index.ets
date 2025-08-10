import { SearchBar, List, ListItem, Button, Text, Image, Column, Row, Stack, LoadingProgress } from '@kit.ArkUI';
import { MovieService } from '../services/MovieService';
import { Movie } from '../models/Movie';

@Entry
@Component
struct Index {
  @State searchText: string = '';
  @State searchResults: Movie[] = [];
  @State isLoading: boolean = false;
  @State selectedMovie: Movie | null = null;
  
  private movieService: MovieService = new MovieService();

  build() {
    Column() {
      // 顶部搜索栏
      SearchBar({ placeholder: '搜索影视剧...', value: this.searchText })
        .onChange((value: string) => {
          this.searchText = value;
        })
        .onSubmit((value: string) => {
          this.searchMovies(value);
        })
        .width('100%')
        .height(50)
        .margin({ top: 20, bottom: 20 })

      // 搜索结果列表
      if (this.isLoading) {
        LoadingProgress()
          .width(50)
          .height(50)
      } else if (this.searchResults.length > 0) {
        List() {
          ForEach(this.searchResults, (movie: Movie) => {
            ListItem() {
              this.MovieItem(movie)
            }
            .onClick(() => {
              this.selectedMovie = movie;
            })
          })
        }
        .width('100%')
        .height('100%')
      } else if (this.searchText) {
        Text('未找到相关影视剧')
          .fontSize(16)
          .fontColor('#666')
      }

      // 电影详情弹窗
      if (this.selectedMovie) {
        this.MovieDetailDialog(this.selectedMovie)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }

  @Builder
  MovieItem(movie: Movie) {
    Row() {
      Image(movie.poster || '')
        .width(80)
        .height(120)
        .borderRadius(8)
        .alt('电影海报')
      
      Column() {
        Text(movie.title)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 8 })
        
        Text(movie.year || '')
          .fontSize(14)
          .fontColor('#666')
          .margin({ bottom: 4 })
        
        Text(movie.type || '')
          .fontSize(14)
          .fontColor('#666')
      }
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 16 })
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(8)
    .margin({ bottom: 8 })
  }

  @Builder
  MovieDetailDialog(movie: Movie) {
    Stack() {
      Column() {
        // 电影海报
        Image(movie.poster || '')
          .width('100%')
          .height(200)
          .alt('电影海报')
        
        // 电影信息
        Column() {
          Text(movie.title)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 16 })
          
          Text(`年份: ${movie.year || '未知'}`)
            .fontSize(16)
            .margin({ bottom: 8 })
          
          Text(`类型: ${movie.type || '未知'}`)
            .fontSize(16)
            .margin({ bottom: 8 })
          
          Text(movie.description || '暂无简介')
            .fontSize(16)
            .margin({ bottom: 24 })
          
          // 播放按钮
          Button('立即播放')
            .width('100%')
            .height(50)
            .onClick(() => {
              this.playMovie(movie);
            })
        }
        .padding(24)
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.White)
      .borderRadius({ topLeft: 20, topRight: 20 })
      
      // 关闭按钮
      Button('×')
        .width(40)
        .height(40)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .backgroundColor('#f0f0f0')
        .borderRadius(20)
        .position({ x: '90%', y: 20 })
        .onClick(() => {
          this.selectedMovie = null;
        })
    }
    .width('100%')
    .height('80%')
    .position({ x: 0, y: '20%' })
    .backgroundColor('rgba(0,0,0,0.5)')
  }

  private searchMovies(keyword: string) {
    if (!keyword.trim()) return;
    
    this.isLoading = true;
    this.movieService.searchMovies(keyword)
      .then((movies) => {
        this.searchResults = movies;
      })
      .catch((error) => {
        console.error('搜索失败:', error);
      })
      .finally(() => {
        this.isLoading = false;
      });
  }

  private playMovie(movie: Movie) {
    // 跳转到播放页面
    router.pushUrl({
      url: 'pages/Player',
      params: { movie: movie }
    });
  }
}