export interface CompletedChallenge {
  challengeId: number;
  completedAt: number;
  userAnswer?: string;
  userFeeling?: string;
  photoUri?: string;
  pointsEarned: number;
}
