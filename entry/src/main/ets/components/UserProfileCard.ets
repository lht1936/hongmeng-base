import { mockUser } from '../data/MockData';
import { User } from '../model/User';
import { PointManager } from '../utils/PointManager';

@Component
export struct UserProfileCard {
  @State user: User = mockUser;

  build() {
    Column() {
      Row() {
        Column() {
          Text('👤')
            .fontSize(48)
        }
        .width(72)
        .height(72)
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#F5F5F5')
        .borderRadius(36)
        .margin({ right: 16 })

        Column() {
          Text(this.user.name)
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')
            .width('100%')

          Row() {
            Text(`Lv.${this.user.level}`)
              .fontSize(14)
              .fontColor(Color.White)
              .padding({ left: 8, right: 8, top: 2, bottom: 2 })
              .backgroundColor('#FF6B35')
              .borderRadius(10)

            Text(PointManager.getLevelName(this.user.level))
              .fontSize(14)
              .fontColor('#666666')
              .margin({ left: 8 })
          }
          .width('100%')
          .margin({ top: 4 })
        }
        .layoutWeight(1)
      }
      .width('100%')

      Row() {
        Column() {
          Text(`${this.user.totalPoints}`)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FF6B35')

          Text('探索积分')
            .fontSize(12)
            .fontColor('#666666')
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)

        Column() {
          Text(`${this.user.completedChallenges}`)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2196F3')

          Text('完成挑战')
            .fontSize(12)
            .fontColor('#666666')
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)

        Column() {
          Text(`${this.user.visitedCities}`)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#4CAF50')

          Text('探索城市')
            .fontSize(12)
            .fontColor('#666666')
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .margin({ top: 20 })

      Column() {
        Row() {
          Text('升级进度')
            .fontSize(12)
            .fontColor('#666666')

          Text(`${(PointManager.getProgressForNextLevel() * 100).toFixed(0)}%`)
            .fontSize(12)
            .fontColor('#FF6B35')
            .fontWeight(FontWeight.Medium)
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)

        Progress({
          value: PointManager.getProgressForNextLevel() * 100,
          total: 100,
          type: ProgressType.Linear
        })
          .width('100%')
          .height(8)
          .color('#FF6B35')
          .margin({ top: 8 })

        Text(`距离 Lv.${this.user.level + 1} 还需 ${PointManager.getPointsToNextLevel()} 积分`)
          .fontSize(12)
          .fontColor('#999999')
          .margin({ top: 8 })
      }
      .width('100%')
      .margin({ top: 16 })
    }
    .width('100%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: 0x1A000000,
      offsetX: 0,
      offsetY: 2
    })
  }
}
