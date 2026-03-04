import http from '@ohos.net.http';

@Entry
@Component
struct Index {
  @State result: string = '未测试'

  testHttp() {
    const httpRequest = http.createHttp();

    httpRequest.request(
      'https://www.baidu.com',
      {
        method: http.RequestMethod.GET
      },
      (err, data) => {
        if (!err) {
          this.result = '联网成功，状态码: ' + data.responseCode;
        } else {
          this.result = '联网失败: ' + JSON.stringify(err);
        }
        httpRequest.destroy();
      }
    );
  }

  build() {
    Column({ space: 20 }) {
      Text("联网测试")
        .fontSize(30)

      Button("测试访问百度")
        .onClick(() => {
          this.testHttp();
        })

      Text(this.result)
        .fontSize(20)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}