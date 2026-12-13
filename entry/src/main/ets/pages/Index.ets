@Entry
@Component
struct Index {
  @State count: number = 0;
  @State name: string = '';
  @State chinese: boolean = true;

  build() {
    Column({ space: 20 }) {
      Text(this.chinese ? '你好，鸿蒙！' : 'Hello, HarmonyOS!')
        .fontSize(32)
        .fontWeight(FontWeight.Bold)

      Text(this.chinese ? '流水线验证应用' : 'Pipeline pilot app')
        .fontSize(16)
        .fontColor(Color.Gray)

      Text(this.chinese ? `点击次数：${this.count}` : `Clicks: ${this.count}`)
        .fontSize(24)

      Button(this.chinese ? '点我 +1' : 'Tap +1')
        .width('70%')
        .height(48)
        .onClick(() => {
          this.count += 1;
        })

      Button(this.chinese ? '重置' : 'Reset')
        .width('70%')
        .height(48)
        .onClick(() => {
          this.count = 0;
        })

      TextInput({ placeholder: this.chinese ? '输入你的名字' : 'Type your name' })
        .width('85%')
        .height(48)
        .onChange((value: string) => {
          this.name = value;
        })

      Text(this.name.length > 0
        ? (this.chinese ? `你好，${this.name}！` : `Hello, ${this.name}!`)
        : (this.chinese ? '在上面输入名字试试' : 'Try typing a name above'))
        .fontSize(18)

      Button(this.chinese ? 'English' : '中文')
        .onClick(() => {
          this.chinese = !this.chinese;
        })
    }
    .width('100%')
    .height('100%')
    .padding(24)
    .justifyContent(FlexAlign.Center)
  }
}
