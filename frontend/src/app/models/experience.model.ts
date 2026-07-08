export interface Experience {
  id?: number;
  position: string;
  company: string;
  location?: string;
  description?: string;
  startDate: string; // format ISO yyyy-MM-dd
  endDate?: string | null;
  current: boolean;
}
