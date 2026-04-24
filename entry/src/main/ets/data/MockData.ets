import { City } from '../model/City';
import { Challenge } from '../model/Challenge';
import { ChallengeType } from '../model/ChallengeType';
import { User } from '../model/User';
import { CompletedChallenge } from '../model/CompletedChallenge';

export const mockCities: City[] = [
  {
    id: 1,
    name: '北京',
    nameEn: 'Beijing',
    description: '中国首都，历史文化名城，拥有丰富的古迹和现代建筑',
    imageUrl: 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Beijing%20city%20skyline%20with%20ancient%20temples%20and%20modern%20skyscrapers%20at%20sunset&image_size=landscape_16_9',
    totalChallenges: 5,
    completedChallenges: 0
  },
  {
    id: 2,
    name: '上海',
    nameEn: 'Shanghai',
    description: '国际化大都市，东方巴黎，拥有繁华的外滩和陆家嘴',
    imageUrl: 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Shanghai%20skyline%20with%20Oriental%20Pearl%20Tower%20and%20Bund%20at%20night&image_size=landscape_16_9',
    totalChallenges: 5,
    completedChallenges: 0
  },
  {
    id: 3,
    name: '西安',
    nameEn: 'Xi\'an',
    description: '十三朝古都，丝绸之路起点，兵马俑所在地',
    imageUrl: 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Xi%27an%20ancient%20city%20wall%20with%20historical%20architecture%20at%20sunrise&image_size=landscape_16_9',
    totalChallenges: 5,
    completedChallenges: 0
  },
  {
    id: 4,
    name: '杭州',
    nameEn: 'Hangzhou',
    description: '人间天堂，西湖美景，江南水乡',
    imageUrl: 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Hangzhou%20West%20Lake%20with%20traditional%20Chinese%20gardens%20and%20misty%20mountains&image_size=landscape_16_9',
    totalChallenges: 4,
    completedChallenges: 0
  },
  {
    id: 5,
    name: '成都',
    nameEn: 'Chengdu',
    description: '天府之国，熊猫故乡，美食天堂',
    imageUrl: 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=Chengdu%20Jinli%20ancient%20street%20with%20traditional%20Sichuan%20architecture%20and%20lanterns&image_size=landscape_16_9',
    totalChallenges: 4,
    completedChallenges: 0
  }
];

export const mockChallenges: Challenge[] = [
  {
    id: 101,
    cityId: 1,
    title: '天安门广场拍照',
    description: '在天安门广场拍摄一张照片，记录这个神圣的地方',
    type: ChallengeType.PHOTO,
    points: 20,
    completed: false,
    location: {
      latitude: 39.9055,
      longitude: 116.4074,
      address: '北京市东城区天安门广场'
    },
    tips: ['尝试不同角度', '可以与国旗合影', '注意安全']
  },
  {
    id: 102,
    cityId: 1,
    title: '到达故宫博物院',
    description: '到达故宫博物院，感受皇家宫殿的宏伟',
    type: ChallengeType.ARRIVAL,
    points: 15,
    completed: false,
    location: {
      latitude: 39.9163,
      longitude: 116.3972,
      address: '北京市东城区景山前街4号'
    }
  },
  {
    id: 103,
    cityId: 1,
    title: '北京历史知识问答',
    description: '回答关于北京历史的问题',
    type: ChallengeType.QUESTION,
    points: 25,
    completed: false,
    questionData: {
      question: '北京故宫始建于哪个朝代？',
      options: ['唐朝', '宋朝', '明朝', '清朝'],
      correctIndex: 2,
      explanation: '故宫又称紫禁城，始建于明朝永乐年间（1406年-1420年），是明清两代的皇宫。'
    }
  },
  {
    id: 104,
    cityId: 1,
    title: '记录北京印象',
    description: '用文字记录你对北京的感受',
    type: ChallengeType.FEELING,
    points: 10,
    completed: false
  },
  {
    id: 105,
    cityId: 1,
    title: '长城拍照',
    description: '在万里长城上拍照留念',
    type: ChallengeType.PHOTO,
    points: 30,
    completed: false,
    location: {
      latitude: 40.4319,
      longitude: 116.5704,
      address: '北京市延庆区八达岭长城'
    },
    tips: ['选择天气好的日子', '可以选择不同的长城段', '注意安全']
  },
  {
    id: 201,
    cityId: 2,
    title: '外滩夜景拍照',
    description: '在外滩拍摄夜景，感受上海的繁华',
    type: ChallengeType.PHOTO,
    points: 25,
    completed: false,
    location: {
      latitude: 31.2397,
      longitude: 121.4909,
      address: '上海市黄浦区中山东一路'
    },
    tips: ['傍晚时分最佳', '可以拍摄陆家嘴天际线', '注意人流']
  },
  {
    id: 202,
    cityId: 2,
    title: '到达东方明珠',
    description: '到达东方明珠塔，俯瞰上海全景',
    type: ChallengeType.ARRIVAL,
    points: 15,
    completed: false,
    location: {
      latitude: 31.2397,
      longitude: 121.4998,
      address: '上海市浦东新区世纪大道1号'
    }
  },
  {
    id: 203,
    cityId: 2,
    title: '上海知识问答',
    description: '回答关于上海的问题',
    type: ChallengeType.QUESTION,
    points: 20,
    completed: false,
    questionData: {
      question: '上海被称为？',
      options: ['东方明珠', '东方巴黎', '东方之珠', '东方威尼斯'],
      correctIndex: 1,
      explanation: '上海因其国际化和繁华，被称为"东方巴黎"。'
    }
  },
  {
    id: 204,
    cityId: 2,
    title: '豫园拍照',
    description: '在豫园拍摄传统园林照片',
    type: ChallengeType.PHOTO,
    points: 20,
    completed: false,
    location: {
      latitude: 31.2270,
      longitude: 121.4925,
      address: '上海市黄浦区安仁街132号'
    }
  },
  {
    id: 205,
    cityId: 2,
    title: '记录上海印象',
    description: '记录你对上海这座国际化大都市的感受',
    type: ChallengeType.FEELING,
    points: 10,
    completed: false
  },
  {
    id: 301,
    cityId: 3,
    title: '兵马俑拍照',
    description: '在秦始皇兵马俑博物馆拍照',
    type: ChallengeType.PHOTO,
    points: 30,
    completed: false,
    location: {
      latitude: 34.3847,
      longitude: 109.2780,
      address: '陕西省西安市临潼区秦陵北路'
    },
    tips: ['遵守博物馆规定', '可以与兵马俑合影', '注意光线']
  },
  {
    id: 302,
    cityId: 3,
    title: '到达西安城墙',
    description: '到达西安古城墙，可以骑行一圈',
    type: ChallengeType.ARRIVAL,
    points: 15,
    completed: false,
    location: {
      latitude: 34.2583,
      longitude: 108.9480,
      address: '陕西省西安市碑林区南门'
    }
  },
  {
    id: 303,
    cityId: 3,
    title: '西安历史问答',
    description: '回答关于西安历史的问题',
    type: ChallengeType.QUESTION,
    points: 25,
    completed: false,
    questionData: {
      question: '西安曾是多少个朝代的都城？',
      options: ['10个', '11个', '12个', '13个'],
      correctIndex: 3,
      explanation: '西安被称为"十三朝古都"，历史上有13个王朝在此建都。'
    }
  },
  {
    id: 304,
    cityId: 3,
    title: '回民街拍照',
    description: '在回民街拍摄美食和街景',
    type: ChallengeType.PHOTO,
    points: 20,
    completed: false,
    location: {
      latitude: 34.2614,
      longitude: 108.9500,
      address: '陕西省西安市莲湖区回民街'
    }
  },
  {
    id: 305,
    cityId: 3,
    title: '记录西安印象',
    description: '记录你对这座古都的感受',
    type: ChallengeType.FEELING,
    points: 10,
    completed: false
  },
  {
    id: 401,
    cityId: 4,
    title: '西湖拍照',
    description: '在西湖边拍摄美景',
    type: ChallengeType.PHOTO,
    points: 25,
    completed: false,
    location: {
      latitude: 30.2430,
      longitude: 120.1446,
      address: '浙江省杭州市西湖区'
    },
    tips: ['不同时间不同韵味', '可以拍摄断桥、苏堤', '注意天气']
  },
  {
    id: 402,
    cityId: 4,
    title: '到达灵隐寺',
    description: '到达灵隐寺，感受佛教文化',
    type: ChallengeType.ARRIVAL,
    points: 15,
    completed: false,
    location: {
      latitude: 30.2385,
      longitude: 120.1018,
      address: '浙江省杭州市西湖区灵隐路法云弄1号'
    }
  },
  {
    id: 403,
    cityId: 4,
    title: '杭州知识问答',
    description: '回答关于杭州的问题',
    type: ChallengeType.QUESTION,
    points: 20,
    completed: false,
    questionData: {
      question: '西湖十景中，哪个是"断桥残雪"？',
      options: ['春天的断桥', '夏天的断桥', '秋天的断桥', '冬天的断桥'],
      correctIndex: 3,
      explanation: '断桥残雪是西湖十景之一，指的是冬日雪后，桥面积雪消融呈现的独特景观。'
    }
  },
  {
    id: 404,
    cityId: 4,
    title: '记录杭州印象',
    description: '记录你对杭州的感受',
    type: ChallengeType.FEELING,
    points: 10,
    completed: false
  },
  {
    id: 501,
    cityId: 5,
    title: '熊猫基地拍照',
    description: '在成都大熊猫繁育研究基地拍摄可爱的熊猫',
    type: ChallengeType.PHOTO,
    points: 30,
    completed: false,
    location: {
      latitude: 30.7209,
      longitude: 104.1057,
      address: '四川省成都市成华区熊猫大道1375号'
    },
    tips: ['早上熊猫最活跃', '不要打扰熊猫', '可以拍摄熊猫进食']
  },
  {
    id: 502,
    cityId: 5,
    title: '到达锦里古街',
    description: '到达锦里古街，感受三国文化',
    type: ChallengeType.ARRIVAL,
    points: 15,
    completed: false,
    location: {
      latitude: 30.6465,
      longitude: 104.0490,
      address: '四川省成都市武侯区武侯祠大街231号'
    }
  },
  {
    id: 503,
    cityId: 5,
    title: '成都知识问答',
    description: '回答关于成都的问题',
    type: ChallengeType.QUESTION,
    points: 20,
    completed: false,
    questionData: {
      question: '成都被称为？',
      options: ['天府之国', '花城', '春城', '泉城'],
      correctIndex: 0,
      explanation: '成都因其物产丰富、气候宜人，被誉为"天府之国"。'
    }
  },
  {
    id: 504,
    cityId: 5,
    title: '记录成都印象',
    description: '记录你对成都这座休闲城市的感受',
    type: ChallengeType.FEELING,
    points: 10,
    completed: false
  }
];

export const mockUser: User = {
  id: 1,
  name: '探索者',
  avatar: '',
  totalPoints: 0,
  level: 1,
  completedChallenges: 0,
  visitedCities: 0
};

export let mockCompletedChallenges: CompletedChallenge[] = [];

export function getChallengesByCityId(cityId: number): Challenge[] {
  return mockChallenges.filter(c => c.cityId === cityId);
}

export function getCityById(cityId: number): City | undefined {
  return mockCities.find(c => c.id === cityId);
}

export function getChallengeById(challengeId: number): Challenge | undefined {
  return mockChallenges.find(c => c.id === challengeId);
}

export function completeChallenge(challengeId: number, data?: {
  userAnswer?: string,
  userFeeling?: string,
  photoUri?: string
}): CompletedChallenge | null {
  const challenge = getChallengeById(challengeId);
  if (!challenge || challenge.completed) {
    return null;
  }
  challenge.completed = true;
  const completed: CompletedChallenge = {
    challengeId,
    completedAt: Date.now(),
    pointsEarned: challenge.points,
    ...data
  };
  mockCompletedChallenges.push(completed);
  mockUser.totalPoints += challenge.points;
  mockUser.completedChallenges += 1;
  const city = getCityById(challenge.cityId);
  if (city) {
    city.completedChallenges += 1;
  }
  const citiesWithCompleted = mockCities.filter(c => c.completedChallenges > 0);
  mockUser.visitedCities = citiesWithCompleted.length;
  mockUser.level = Math.floor(mockUser.totalPoints / 100) + 1;
  return completed;
}
