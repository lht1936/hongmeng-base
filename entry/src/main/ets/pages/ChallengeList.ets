import router from '@ohos.router';
import { getCityById, getChallengesByCityId, mockUser } from '../data/MockData';
import { City } from '../model/City';
import { Challenge } from '../model/Challenge';
import { HeaderComponent } from '../components/HeaderComponent';
import { ChallengeCard } from '../components/ChallengeCard';
import prompt from '@ohos.prompt';

@Entry
@Component
struct ChallengeList {
  @State cityId: number = 0;
  @State city: City | undefined = undefined;
  @State challenges: Challenge[] = [];
  @State completedCount: number = 0;

  aboutToAppear() {
    let params = router.getParams();
    if (params && params['cityId']) {
      this.cityId = params['cityId'] as number;
      this.loadData();
    }
  }

  loadData() {
    this.city = getCityById(this.cityId);
    this.challenges = getChallengesByCityId(this.cityId);
    this.completedCount = this.challenges.filter(c => c.completed).length;
  }

  goBack() {
    router.back();
  }

  build() {
    Column() {
      if (this.city) {
        HeaderComponent({
          title: this.city.name,
          showBack: true,
          onBack: () => this.goBack()
        })
      } else {
        HeaderComponent({
          title: '挑战列表',
          showBack: true,
          onBack: () => this.goBack()
        })
      }

      Scroll() {
        Column() {
          if (this.city) {
            Column() {
              Image(this.city.imageUrl)
                .width('100%')
                .height(160)
                .objectFit(ImageFit.Cover)
                .borderRadius(12)

              Text(this.city.description)
                .fontSize(14)
                .fontColor('#666666')
                .width('100%')
                .margin({ top: 12 })
                .lineHeight(20)

              Row() {
                Column() {
                  Text('挑战进度')
                    .fontSize(12)
                    .fontColor('#666666')

                  Text(`${this.city.completedChallenges}/${this.city.totalChallenges}`)
                    .fontSize(20)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FF6B35')
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Center)

                Column() {
                  Text('待完成')
                    .fontSize(12)
                    .fontColor('#666666')

                  Text(`${this.city.totalChallenges - this.city.completedChallenges}`)
                    .fontSize(20)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#2196F3')
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Center)

                Column() {
                  Text('完成率')
                    .fontSize(12)
                    .fontColor('#666666')

                  Text(`${this.city.totalChallenges > 0 
                    ? Math.round(this.city.completedChallenges / this.city.totalChallenges * 100) 
                    : 0}%`)
                    .fontSize(20)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#4CAF50')
                    .margin({ top: 4 })
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Center)
              }
              .width('100%')
              .margin({ top: 16 })

              if (this.city.totalChallenges > 0) {
                Progress({
                  value: this.city.completedChallenges,
                  total: this.city.totalChallenges,
                  type: ProgressType.Linear
                })
                  .width('100%')
                  .height(8)
                  .color('#FF6B35')
                  .margin({ top: 16 })
              }
            }
            .width('100%')
            .padding(16)
            .backgroundColor(Color.White)
            .borderRadius(16)
            .margin({ bottom: 20 })
          }

          Row() {
            Text('挑战列表')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .fontColor('#333333')
              .layoutWeight(1)

            Text(`共 ${this.challenges.length} 个挑战`)
              .fontSize(14)
              .fontColor('#666666')
          }
          .width('100%')
          .margin({ bottom: 12 })

          if (this.challenges.length === 0) {
            Column() {
              Text('🔍')
                .fontSize(48)
                .margin({ bottom: 12 })

              Text('暂无挑战')
                .fontSize(16)
                .fontColor('#666666')
            }
            .width('100%')
            .padding(40)
            .justifyContent(FlexAlign.Center)
          } else {
            ForEach(this.challenges, (challenge: Challenge) => {
              ChallengeCard({
                challenge: challenge,
                onClick: () => {
                  router.pushUrl({
                    url: 'pages/ChallengeDetail',
                    params: { challengeId: challenge.id }
                  }).catch(err => {
                    prompt.showToast({ message: '页面跳转失败' });
                  });
                }
              })
                .width('100%')
                .margin({ bottom: 12 })
            })
          }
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
