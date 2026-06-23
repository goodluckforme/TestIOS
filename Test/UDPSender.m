//
//  UDPSender.m
//  Test
//
//  Created by maqi on 2026/6/22.
//

#import "UDPSender.h"
#import <sys/socket.h>
#import <netinet/in.h>
#import <arpa/inet.h>

@interface UDPSender ()

/// 串行队列，确保发送顺序
@property (nonatomic, strong) dispatch_queue_t sendQueue;

@end

@implementation UDPSender

#pragma mark - Initialization

- (instancetype)initWithIP:(NSString *)ip port:(uint16_t)port {
    self = [super init];
    if (self) {
        _targetIP = [ip copy];
        _targetPort = port;
        _sendQueue = dispatch_queue_create("com.maqi.udp-sender", DISPATCH_QUEUE_SERIAL);
    }
    return self;
}

- (instancetype)init {
    return [self initWithIP:@"192.168.1.100" port:8888];
}

#pragma mark - Send

/// 发送 UDP 数据（异步，后台串行队列）
/// - Parameter data: 要发送的字符串
- (void)send:(NSString *)data {
    // 在后台线程执行，不阻塞 UI
    dispatch_async(self.sendQueue, ^{
        [self sendSync:data];
    });
}

/// 同步发送 UDP 数据（内部方法，在 sendQueue 上调用）
/// - Parameter data: 要发送的字符串
- (void)sendSync:(NSString *)data {
    if (data.length == 0) return;

    // 打印发送日志（类似 Java 的 Log.e）
    NSLog(@"[UDP] send: %@  ->  %@:%d", data, self.targetIP, self.targetPort);

    // 创建 UDP Socket
    int sock = socket(AF_INET, SOCK_DGRAM, 0);
    if (sock < 0) {
        NSLog(@"[UDP] socket创建失败: %s", strerror(errno));
        return;
    }

    // 设置目标地址
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port = htons(self.targetPort);
    addr.sin_addr.s_addr = inet_addr([self.targetIP UTF8String]);

    // 发送数据
    const char *cstr = [data UTF8String];
    ssize_t sent = sendto(sock, cstr, strlen(cstr), 0,
                          (struct sockaddr *)&addr, sizeof(addr));
    if (sent < 0) {
        NSLog(@"[UDP] 发送失败: %s", strerror(errno));
    } else {
        NSLog(@"[UDP] 发送成功: %zd 字节", sent);
    }

    // 关闭 socket
    close(sock);
}

@end
