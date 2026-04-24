import { Challenge } from '../model/Challenge';
import { ChallengeType, getChallengeTypeName, getChallengeTypeIcon } from '../model/ChallengeType';

@Component
export struct ChallengeCard {
  challenge: Challenge;
  onClick?: () => void;

  build() {
    Row() {
      Column() {
        Text(getChallengeTypeIcon(this.challenge.type))
          .fontSize(32)
      }
      .width(64)
      .height(64)
      .justifyContent(FlexAlign.Center)
      .backgroundColor(this.challenge.completed ? '#E8F5E9' : '#FFF3E0')
      .borderRadius(12)
      .margin({ right: 16 })

      Column() {
        Row() {
          Text(this.challenge.title)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#333333')
            .layoutWeight(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .maxLines(1)

          Row() {
            Text('+')
              .fontSize(12)
              .fontColor(this.challenge.completed ? '#4CAF50' : '#FF6B35')
            Text(`${this.challenge.points}`)
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.challenge.completed ? '#4CAF50' : '#FF6B35')
            Text('积分')
              .fontSize(12)
              .fontColor(this.challenge.completed ? '#4CAF50' : '#FF6B35')
          }
        }
        .width('100%')

        Text(this.challenge.description)
          .fontSize(12)
          .fontColor('#666666')
          .width('100%')
          .margin({ top: 4 })
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(1)

        Row() {
          Text(getChallengeTypeName(this.challenge.type))
            .fontSize(12)
            .fontColor('#999999')
            .padding({ left: 8, right: 8, top: 2, bottom: 2 })
            .backgroundColor('#F5F5F5')
            .borderRadius(8)

          if (this.challenge.completed) {
            Text('已完成')
              .fontSize(12)
              .fontColor(Color.White)
              .padding({ left: 8, right: 8, top: 2, bottom: 2 })
              .backgroundColor('#4CAF50')
              .borderRadius(8)
              .margin({ left: 8 })
          }
        }
        .width('100%')
        .margin({ top: 8 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .opacity(this.challenge.completed ? 0.7 : 1)
    .shadow({
      radius: 4,
      color: 0x1A000000,
      offsetX: 0,
      offsetY: 1
    })
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
