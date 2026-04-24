export enum ChallengeType {
  PHOTO = 'photo',
  ARRIVAL = 'arrival',
  QUESTION = 'question',
  FEELING = 'feeling'
}

export function getChallengeTypeName(type: ChallengeType): string {
  switch (type) {
    case ChallengeType.PHOTO:
      return '拍照打卡';
    case ChallengeType.ARRIVAL:
      return '到达地点';
    case ChallengeType.QUESTION:
      return '回答问题';
    case ChallengeType.FEELING:
      return '记录感受';
    default:
      return '未知';
  }
}

export function getChallengeTypeIcon(type: ChallengeType): string {
  switch (type) {
    case ChallengeType.PHOTO:
      return '📷';
    case ChallengeType.ARRIVAL:
      return '📍';
    case ChallengeType.QUESTION:
      return '❓';
    case ChallengeType.FEELING:
      return '💭';
    default:
      return '📋';
  }
}
