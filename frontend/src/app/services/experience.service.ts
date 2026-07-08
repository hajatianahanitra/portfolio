import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Experience } from '../models/experience.model';
import { environment } from '../../environments/environment';

@Injectable({ providedIn: 'root' })
export class ExperienceService {
  private readonly apiUrl = `${environment.apiUrl}/experiences`;

  constructor(private http: HttpClient) {}

  getAll(): Observable<Experience[]> {
    return this.http.get<Experience[]>(this.apiUrl);
  }
}
