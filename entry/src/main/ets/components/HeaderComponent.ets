@Component
export struct HeaderComponent {
  @State title: string = '城市探索';
  showBack: boolean = false;
  onBack?: () => void;

  build() {
    Row() {
      if (this.showBack) {
        Button() {
          Text('←')
            .fontSize(24)
            .fontColor('#333333')
        }
        .width(48)
        .height(48)
        .backgroundColor(Color.White)
        .borderRadius(24)
        .onClick(() => {
          if (this.onBack) {
            this.onBack();
          }
        })
        .margin({ right: 16 })
      }

      Text(this.title)
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .layoutWeight(1)
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 16, bottom: 16 })
    .backgroundColor(Color.White)
  }
}
