import { City } from '../model/City';

@Component
export struct CityCard {
  city: City;
  onClick?: () => void;

  build() {
    Column() {
      Stack() {
        Image(this.city.imageUrl)
          .width('100%')
          .height(180)
          .objectFit(ImageFit.Cover)
          .borderRadius({ topLeft: 16, topRight: 16 })

        Column() {
          Row() {
            Text(this.city.name)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)

            Text(this.city.nameEn)
              .fontSize(12)
              .fontColor(Color.White)
              .opacity(0.8)
              .margin({ left: 8 })
          }
          .width('100%')
          .justifyContent(FlexAlign.Start)

          Text(this.city.description)
            .fontSize(12)
            .fontColor(Color.White)
            .opacity(0.9)
            .width('100%')
            .margin({ top: 4 })
        }
        .padding(16)
        .width('100%')
        .position({ left: 0, bottom: 0 })
        .linearGradient({
          direction: GradientDirection.Bottom,
          colors: [[0x80000000, 0], [0x00000000, 1]]
        })
      }
      .width('100%')
      .height(180)

      Row() {
        Row() {
          Text('挑战')
            .fontSize(14)
            .fontColor('#666666')

          Text(`${this.city.completedChallenges}/${this.city.totalChallenges}`)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#FF6B35')
            .margin({ left: 4 })
        }
        .layoutWeight(1)

        Row() {
          Text('待完成')
            .fontSize(14)
            .fontColor('#666666')

          Text(`${this.city.totalChallenges - this.city.completedChallenges}`)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#FF6B35')
            .margin({ left: 4 })
        }

        if (this.city.completedChallenges === this.city.totalChallenges) {
          Text('已完成')
            .fontSize(12)
            .fontColor(Color.White)
            .padding({ left: 8, right: 8, top: 4, bottom: 4 })
            .backgroundColor('#4CAF50')
            .borderRadius(12)
        }
      }
      .width('100%')
      .padding(16)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: 0x1A000000,
      offsetX: 0,
      offsetY: 2
    })
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
