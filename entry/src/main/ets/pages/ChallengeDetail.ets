import router from '@ohos.router';
import { getChallengeById, completeChallenge, getCityById } from '../data/MockData';
import { Challenge, QuestionData } from '../model/Challenge';
import { City } from '../model/City';
import { ChallengeType, getChallengeTypeName, getChallengeTypeIcon } from '../model/ChallengeType';
import { HeaderComponent } from '../components/HeaderComponent';
import prompt from '@ohos.prompt';

@Entry
@Component
struct ChallengeDetail {
  @State challengeId: number = 0;
  @State challenge: Challenge | undefined = undefined;
  @State city: City | undefined = undefined;
  @State selectedOption: number = -1;
  @State showResult: boolean = false;
  @State userFeeling: string = '';
  @State showSuccessDialog: boolean = false;
  @State earnedPoints: number = 0;

  aboutToAppear() {
    let params = router.getParams();
    if (params && params['challengeId']) {
      this.challengeId = params['challengeId'] as number;
      this.loadData();
    }
  }

  loadData() {
    this.challenge = getChallengeById(this.challengeId);
    if (this.challenge) {
      this.city = getCityById(this.challenge.cityId);
    }
    this.selectedOption = -1;
    this.showResult = false;
    this.userFeeling = '';
  }

  goBack() {
    router.back();
  }

  completePhotoChallenge() {
    if (!this.challenge || this.challenge.completed) return;
    const completed = completeChallenge(this.challenge.id, { photoUri: 'mock_photo_uri' });
    if (completed) {
      this.earnedPoints = completed.pointsEarned;
      this.showSuccessDialog = true;
    }
  }

  completeArrivalChallenge() {
    if (!this.challenge || this.challenge.completed) return;
    const completed = completeChallenge(this.challenge.id);
    if (completed) {
      this.earnedPoints = completed.pointsEarned;
      this.showSuccessDialog = true;
    }
  }

  checkAnswer() {
    if (!this.challenge || !this.challenge.questionData) return;
    if (this.selectedOption < 0) {
      prompt.showToast({ message: '请选择一个答案' });
      return;
    }
    this.showResult = true;
    const questionData = this.challenge.questionData;
    if (this.selectedOption === questionData.correctIndex) {
      const completed = completeChallenge(this.challenge.id, { 
        userAnswer: questionData.options[this.selectedOption] 
      });
      if (completed) {
        this.earnedPoints = completed.pointsEarned;
        setTimeout(() => {
          this.showSuccessDialog = true;
        }, 1500);
      }
    } else {
      prompt.showToast({ message: '答案不正确，请重试' });
    }
  }

  submitFeeling() {
    if (!this.challenge || this.challenge.completed) return;
    if (!this.userFeeling || this.userFeeling.trim().length === 0) {
      prompt.showToast({ message: '请输入你的感受' });
      return;
    }
    const completed = completeChallenge(this.challenge.id, { 
      userFeeling: this.userFeeling 
    });
    if (completed) {
      this.earnedPoints = completed.pointsEarned;
      this.showSuccessDialog = true;
    }
  }

  build() {
    Column() {
      if (this.challenge) {
        HeaderComponent({
          title: getChallengeTypeName(this.challenge.type),
          showBack: true,
          onBack: () => this.goBack()
        })
      } else {
        HeaderComponent({
          title: '挑战详情',
          showBack: true,
          onBack: () => this.goBack()
        })
      }

      if (this.showSuccessDialog) {
        Column() {
          Column() {
            Text('🎉')
              .fontSize(64)
              .margin({ bottom: 16 })

            Text('挑战完成！')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor('#333333')
              .margin({ bottom: 8 })

            Text(`获得 ${this.earnedPoints} 探索积分`)
              .fontSize(16)
              .fontColor('#FF6B35')
              .margin({ bottom: 24 })

            Button('继续探索')
              .width('100%')
              .height(48)
              .backgroundColor('#FF6B35')
              .fontColor(Color.White)
              .fontSize(16)
              .onClick(() => {
                this.showSuccessDialog = false;
                this.goBack();
              })
          }
          .width('80%')
          .padding(32)
          .backgroundColor(Color.White)
          .borderRadius(24)
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .backgroundColor(0x80000000)
        .position({ left: 0, top: 0 })
        .zIndex(100)
        .transition(TransitionEffect.OPACTIY)
      }

      if (this.challenge) {
        Scroll() {
          Column() {
            Column() {
              Row() {
                Column() {
                  Text(getChallengeTypeIcon(this.challenge.type))
                    .fontSize(36)
                }
                .width(64)
                .height(64)
                .justifyContent(FlexAlign.Center)
                .backgroundColor(this.challenge.completed ? '#E8F5E9' : '#FFF3E0')
                .borderRadius(12)
                .margin({ right: 16 })

                Column() {
                  Text(this.challenge.title)
                    .fontSize(20)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#333333')
                    .width('100%')

                  Row() {
                    Text(getChallengeTypeName(this.challenge.type))
                      .fontSize(12)
                      .fontColor('#999999')
                      .padding({ left: 8, right: 8, top: 2, bottom: 2 })
                      .backgroundColor('#F5F5F5')
                      .borderRadius(8)

                    Row() {
                      Text('+')
                        .fontSize(12)
                        .fontColor('#FF6B35')
                      Text(`${this.challenge.points}`)
                        .fontSize(16)
                        .fontWeight(FontWeight.Bold)
                        .fontColor('#FF6B35')
                      Text('积分')
                        .fontSize(12)
                        .fontColor('#FF6B35')
                    }
                    .margin({ left: 8 })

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

              Divider()
                .color('#F0F0F0')
                .margin({ top: 16, bottom: 16 })

              Text(this.challenge.description)
                .fontSize(14)
                .fontColor('#666666')
                .width('100%')
                .lineHeight(22)

              if (this.city) {
                Row() {
                  Text('📍')
                    .fontSize(16)
                    .margin({ right: 4 })

                  Text(this.city.name)
                    .fontSize(14)
                    .fontColor('#FF6B35')
                }
                .width('100%')
                .margin({ top: 12 })
              }

              if (this.challenge.location) {
                Row() {
                  Text('地址: ')
                    .fontSize(12)
                    .fontColor('#999999')

                  Text(this.challenge.location.address)
                    .fontSize(12)
                    .fontColor('#666666')
                }
                .width('100%')
                .margin({ top: 8 })
              }

              if (this.challenge.tips && this.challenge.tips.length > 0) {
                Column() {
                  Text('💡 小贴士')
                    .fontSize(14)
                    .fontWeight(FontWeight.Medium)
                    .fontColor('#333333')
                    .width('100%')
                    .margin({ bottom: 8 })

                  ForEach(this.challenge.tips, (tip: string, index: number) => {
                    Row() {
                      Text('• ')
                        .fontSize(14)
                        .fontColor('#999999')

                      Text(tip)
                        .fontSize(14)
                        .fontColor('#666666')
                        .layoutWeight(1)
                    }
                    .width('100%')
                    .margin({ top: index > 0 ? 4 : 0 })
                  })
                }
                .width('100%')
                .padding(16)
                .backgroundColor('#FFF8E1')
                .borderRadius(12)
                .margin({ top: 16 })
              }
            }
            .width('100%')
            .padding(20)
            .backgroundColor(Color.White)
            .borderRadius(16)
            .margin({ bottom: 20 })

            if (this.challenge.type === ChallengeType.PHOTO && !this.challenge.completed) {
              this.buildPhotoChallenge()
            }

            if (this.challenge.type === ChallengeType.ARRIVAL && !this.challenge.completed) {
              this.buildArrivalChallenge()
            }

            if (this.challenge.type === ChallengeType.QUESTION && !this.challenge.completed) {
              this.buildQuestionChallenge()
            }

            if (this.challenge.type === ChallengeType.FEELING && !this.challenge.completed) {
              this.buildFeelingChallenge()
            }

            if (this.challenge.completed) {
              Column() {
                Text('✅')
                  .fontSize(48)
                  .margin({ bottom: 12 })

                Text('挑战已完成')
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)
                  .fontColor('#4CAF50')
              }
              .width('100%')
              .padding(40)
              .backgroundColor(Color.White)
              .borderRadius(16)
              .justifyContent(FlexAlign.Center)
            }
          }
          .width('100%')
          .padding(16)
        }
        .layoutWeight(1)
        .width('100%')
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  buildPhotoChallenge() {
    Column() {
      Text('📷 拍照打卡')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 16 })

      Column() {
        Text('📷')
          .fontSize(48)
          .margin({ bottom: 12 })

        Text('点击拍摄照片')
          .fontSize(14)
          .fontColor('#999999')
      }
      .width('100%')
      .height(200)
      .justifyContent(FlexAlign.Center)
      .backgroundColor('#F5F5F5')
      .borderRadius(12)
      .border({ width: 2, color: '#E0E0E0', style: BorderStyle.Dashed })

      Button('模拟拍照完成')
        .width('100%')
        .height(48)
        .backgroundColor('#FF6B35')
        .fontColor(Color.White)
        .fontSize(16)
        .margin({ top: 16 })
        .onClick(() => {
          this.completePhotoChallenge();
        })
    }
    .width('100%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(16)
  }

  @Builder
  buildArrivalChallenge() {
    Column() {
      Text('📍 到达地点')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 16 })

      Column() {
        Text('📍')
          .fontSize(64)
          .margin({ bottom: 12 })

        Text('正在检测位置...')
          .fontSize(14)
          .fontColor('#999999')

        if (this.challenge && this.challenge.location) {
          Text(this.challenge.location.address)
            .fontSize(12)
            .fontColor('#666666')
            .margin({ top: 8 })
        }
      }
      .width('100%')
      .padding(32)
      .backgroundColor('#F5F5F5')
      .borderRadius(12)
      .justifyContent(FlexAlign.Center)

      Button('模拟到达目的地')
        .width('100%')
        .height(48)
        .backgroundColor('#FF6B35')
        .fontColor(Color.White)
        .fontSize(16)
        .margin({ top: 16 })
        .onClick(() => {
          this.completeArrivalChallenge();
        })
    }
    .width('100%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(16)
  }

  @Builder
  buildQuestionChallenge() {
    if (this.challenge && this.challenge.questionData) {
      Column() {
        Text('❓ 知识问答')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .width('100%')
          .margin({ bottom: 16 })

        Text(this.challenge.questionData!.question)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .fontColor('#333333')
          .width('100%')
          .lineHeight(24)
          .margin({ bottom: 20 })

        ForEach(this.challenge.questionData!.options, (option: string, index: number) => {
          Column() {
            Row() {
              Text(String.fromCharCode(65 + index))
                .fontSize(16)
                .fontWeight(this.selectedOption === index ? FontWeight.Bold : FontWeight.Medium)
                .fontColor(this.selectedOption === index ? Color.White : '#666666')
                .width(32)
                .height(32)
                .textAlign(TextAlign.Center)
                .backgroundColor(this.selectedOption === index ? '#FF6B35' : '#F5F5F5')
                .borderRadius(16)
                .margin({ right: 12 })

              Text(option)
                .fontSize(14)
                .fontColor('#333333')
                .layoutWeight(1)

              if (this.showResult) {
                if (index === this.challenge.questionData!.correctIndex) {
                  Text('✓')
                    .fontSize(18)
                    .fontColor('#4CAF50')
                    .fontWeight(FontWeight.Bold)
                } else if (this.selectedOption === index && index !== this.challenge.questionData!.correctIndex) {
                  Text('✗')
                    .fontSize(18)
                    .fontColor('#F44336')
                    .fontWeight(FontWeight.Bold)
                }
              }
            }
            .width('100%')
            .padding(16)
          }
          .width('100%')
          .backgroundColor(this.selectedOption === index ? '#FFF3E0' : Color.White)
          .border({ 
            width: 1, 
            color: this.selectedOption === index ? '#FF6B35' : '#E0E0E0' 
          })
          .borderRadius(12)
          .margin({ bottom: 12 })
          .opacity(this.showResult && index !== this.selectedOption && index !== this.challenge.questionData!.correctIndex ? 0.5 : 1)
          .onClick(() => {
            if (!this.showResult) {
              this.selectedOption = index;
            }
          })
        })

        if (this.showResult) {
          Column() {
            Text('💡 解析')
              .fontSize(14)
              .fontWeight(FontWeight.Medium)
              .fontColor('#333333')
              .width('100%')
              .margin({ bottom: 8 })

            Text(this.challenge.questionData!.explanation)
              .fontSize(14)
              .fontColor('#666666')
              .width('100%')
              .lineHeight(22)
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#E3F2FD')
          .borderRadius(12)
          .margin({ top: 8, bottom: 16 })
        }

        if (!this.showResult) {
          Button('提交答案')
            .width('100%')
            .height(48)
            .backgroundColor(this.selectedOption >= 0 ? '#FF6B35' : '#BDBDBD')
            .fontColor(Color.White)
            .fontSize(16)
            .margin({ top: 8 })
            .enabled(this.selectedOption >= 0)
            .onClick(() => {
              this.checkAnswer();
            })
        }
      }
      .width('100%')
      .padding(20)
      .backgroundColor(Color.White)
      .borderRadius(16)
    }
  }

  @Builder
  buildFeelingChallenge() {
    Column() {
      Text('💭 记录感受')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 16 })

      TextArea({
        text: this.userFeeling,
        placeholder: '分享一下你的感受吧...'
      })
        .width('100%')
        .height(160)
        .fontSize(14)
        .fontColor('#333333')
        .backgroundColor('#F5F5F5')
        .borderRadius(12)
        .onChange((value: string) => {
          this.userFeeling = value;
        })

      Row() {
        Text('💡 提示：真诚的感受更容易获得更多积分哦！')
          .fontSize(12)
          .fontColor('#999999')
      }
      .width('100%')
      .margin({ top: 8 })

      Button('提交感受')
        .width('100%')
        .height(48)
        .backgroundColor(this.userFeeling.trim().length > 0 ? '#FF6B35' : '#BDBDBD')
        .fontColor(Color.White)
        .fontSize(16)
        .margin({ top: 16 })
        .enabled(this.userFeeling.trim().length > 0)
        .onClick(() => {
          this.submitFeeling();
        })
    }
    .width('100%')
    .padding(20)
    .backgroundColor(Color.White)
    .borderRadius(16)
  }
}
