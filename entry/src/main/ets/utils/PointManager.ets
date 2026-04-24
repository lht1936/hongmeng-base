import { mockUser } from '../data/MockData';

export class PointManager {
  static getLevelName(level: number): string {
    if (level <= 1) return '初探索者';
    if (level <= 3) return '城市旅人';
    if (level <= 5) return '探索达人';
    if (level <= 8) return '城市探险家';
    return '传奇探索者';
  }

  static getProgressForNextLevel(): number {
    const currentLevel = mockUser.level;
    const pointsInCurrentLevel = mockUser.totalPoints - (currentLevel - 1) * 100;
    const pointsNeeded = 100;
    return Math.min(pointsInCurrentLevel / pointsNeeded, 1);
  }

  static getPointsToNextLevel(): number {
    const currentLevel = mockUser.level;
    const pointsNeeded = currentLevel * 100;
    return Math.max(pointsNeeded - mockUser.totalPoints, 0);
  }
}
