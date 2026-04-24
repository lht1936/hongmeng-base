import { ChallengeType } from './ChallengeType';

export interface Challenge {
  id: number;
  cityId: number;
  title: string;
  description: string;
  type: ChallengeType;
  points: number;
  completed: boolean;
  location?: {
    latitude: number;
    longitude: number;
    address: string;
  };
  questionData?: QuestionData;
  tips?: string[];
  imageUrls?: string[];
}

export interface QuestionData {
  question: string;
  options: string[];
  correctIndex: number;
  explanation: string;
}
