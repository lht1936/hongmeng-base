import router from '@ohos.router';
import { mockCities, mockUser } from '../data/MockData';
import { City } from '../model/City';
import { HeaderComponent } from '../components/HeaderComponent';
import { UserProfileCard } from '../components/UserProfileCard';
import { CityCard } from '../components/CityCard';
import prompt from '@ohos.prompt';

@Entry
@Component
struct HomePage {
  @State cities: City[] = [];
  @State pendingChallenges: number = 0;

  aboutToAppear() {
    this.loadData();
  }

  loadData() {
    this.cities = mockCities;
    let totalPending = 0;
    this.cities.forEach(city => {
      totalPending += (city.totalChallenges - city.completedChallenges);
    });
    this.pendingChallenges = totalPending;
  }

  build() {
    Column() {
      HeaderComponent({
        title: '城市探索'
      })

      Scroll() {
        Column() {
          UserProfileCard()
            .width('100%')
            .margin({ bottom: 20 })

          if (this.pendingChallenges > 0) {
            Row() {
              Text('💡')
                .fontSize(20)
                .margin({ right: 8 })

              Text(`您还有 ${this.pendingChallenges} 个待完成的挑战，快去探索吧！`)
                .fontSize(14)
                .fontColor('#FF9800')
                .layoutWeight(1)
            }
            .width('100%')
            .padding(16)
            .backgroundColor('#FFF8E1')
            .borderRadius(12)
            .margin({ bottom: 20 })
          }

          Row() {
            Text('探索城市')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#333333')
              .layoutWeight(1)

            Text(`共 ${this.cities.length} 个城市`)
              .fontSize(14)
              .fontColor('#666666')
          }
          .width('100%')
          .margin({ bottom: 12 })

          ForEach(this.cities, (city: City) => {
            CityCard({
              city: city,
              onClick: () => {
                router.pushUrl({
                  url: 'pages/ChallengeList',
                  params: { cityId: city.id }
                }).catch(err => {
                  prompt.showToast({ message: '页面跳转失败' });
                });
              }
            })
              .width('100%')
              .margin({ bottom: 16 })
          })
        }
        .width('100%')
        .padding(16)
      }
      .layoutWeight(1)
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
