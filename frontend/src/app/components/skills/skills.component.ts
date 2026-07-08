import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Skill } from '../../models/skill.model';
import { SkillService } from '../../services/skill.service';

@Component({
  selector: 'app-skills',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './skills.component.html',
  styleUrl: './skills.component.css',
})
export class SkillsComponent implements OnInit {
  skills: Skill[] = [];
  loading = true;
  error = false;

  constructor(private skillService: SkillService) {}

  ngOnInit(): void {
    this.skillService.getAll().subscribe({
      next: (data) => {
        this.skills = data;
        this.loading = false;
      },
      error: () => {
        this.error = true;
        this.loading = false;
      },
    });
  }

  // Regroupe les compétences par catégorie pour l'affichage
  get categories(): string[] {
    return [...new Set(this.skills.map((s) => s.category))];
  }

  skillsFor(category: string): Skill[] {
    return this.skills.filter((s) => s.category === category);
  }
}
