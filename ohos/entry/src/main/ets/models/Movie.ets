export interface Movie {
  id: string;
  title: string;
  year?: string;
  type?: string;
  description?: string;
  poster?: string;
  playUrl?: string;
  duration?: string;
  director?: string;
  actors?: string[];
  rating?: number;
  episodes?: Episode[];
}

export interface Episode {
  id: string;
  title: string;
  playUrl: string;
  duration?: string;
}

export interface SearchResult {
  movies: Movie[];
  total: number;
  page: number;
  pageSize: number;
}