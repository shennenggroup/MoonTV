import { Movie, SearchResult } from '../models/Movie';
import http from '@kit.NetworkKit';

export class MovieService {
  private baseUrl: string = 'https://api.example.com'; // 替换为实际的API地址
  private apiKey: string = 'your_api_key'; // 替换为实际的API密钥

  /**
   * 搜索电影
   */
  async searchMovies(keyword: string, page: number = 1, pageSize: number = 20): Promise<Movie[]> {
    try {
      const response = await http.request(`${this.baseUrl}/search`, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${this.apiKey}`
        },
        extraData: {
          keyword: keyword,
          page: page,
          pageSize: pageSize
        }
      });

      if (response.responseCode === 200) {
        const data = JSON.parse(response.result as string);
        return data.movies || [];
      } else {
        console.error('搜索失败:', response.responseCode);
        return [];
      }
    } catch (error) {
      console.error('搜索请求异常:', error);
      // 返回模拟数据用于测试
      return this.getMockMovies(keyword);
    }
  }

  /**
   * 获取电影详情
   */
  async getMovieDetail(movieId: string): Promise<Movie | null> {
    try {
      const response = await http.request(`${this.baseUrl}/movie/${movieId}`, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${this.apiKey}`
        }
      });

      if (response.responseCode === 200) {
        return JSON.parse(response.result as string);
      }
    } catch (error) {
      console.error('获取电影详情失败:', error);
    }
    return null;
  }

  /**
   * 获取热门电影
   */
  async getPopularMovies(): Promise<Movie[]> {
    try {
      const response = await http.request(`${this.baseUrl}/popular`, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${this.apiKey}`
        }
      });

      if (response.responseCode === 200) {
        const data = JSON.parse(response.result as string);
        return data.movies || [];
      }
    } catch (error) {
      console.error('获取热门电影失败:', error);
    }
    return [];
  }

  /**
   * 获取模拟数据（用于测试）
   */
  private getMockMovies(keyword: string): Movie[] {
    const mockMovies: Movie[] = [
      {
        id: '1',
        title: '肖申克的救赎',
        year: '1994',
        type: '剧情',
        description: '两个被囚禁的人找到慰藉和最终的救赎，通过多年的友谊。',
        poster: 'https://example.com/poster1.jpg',
        playUrl: 'https://example.com/movie1.mp4',
        duration: '142分钟',
        director: '弗兰克·德拉邦特',
        actors: ['蒂姆·罗宾斯', '摩根·弗里曼'],
        rating: 9.7
      },
      {
        id: '2',
        title: '教父',
        year: '1972',
        type: '犯罪/剧情',
        description: '一个黑手党家族的故事，讲述了科里昂家族在美国的兴衰。',
        poster: 'https://example.com/poster2.jpg',
        playUrl: 'https://example.com/movie2.mp4',
        duration: '175分钟',
        director: '弗朗西斯·福特·科波拉',
        actors: ['马龙·白兰度', '阿尔·帕西诺'],
        rating: 9.2
      },
      {
        id: '3',
        title: '黑暗骑士',
        year: '2008',
        type: '动作/犯罪',
        description: '蝙蝠侠与哥谭市的犯罪作斗争，面对小丑的挑战。',
        poster: 'https://example.com/poster3.jpg',
        playUrl: 'https://example.com/movie3.mp4',
        duration: '152分钟',
        director: '克里斯托弗·诺兰',
        actors: ['克里斯蒂安·贝尔', '希斯·莱杰'],
        rating: 9.0
      }
    ];

    // 根据关键词过滤
    if (keyword) {
      return mockMovies.filter(movie => 
        movie.title.toLowerCase().includes(keyword.toLowerCase()) ||
        movie.description?.toLowerCase().includes(keyword.toLowerCase())
      );
    }

    return mockMovies;
  }
}