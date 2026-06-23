//
//  UDPSender.h
//  Test
//
//  Created by maqi on 2026/6/22.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// UDP 数据发送器
///
/// 基于 BSD Socket 实现，每次发送独立创建/关闭连接。
/// 发送操作在后台线程执行，不阻塞 UI。
@interface UDPSender : NSObject

/// 目标 IP 地址
@property (nonatomic, copy) NSString *targetIP;

/// 目标端口
@property (nonatomic, assign) uint16_t targetPort;

/// 初始化
/// - Parameters:
///   - ip: 目标 IP 地址
///   - port: 目标端口
- (instancetype)initWithIP:(NSString *)ip port:(uint16_t)port;

/// 发送 UDP 数据（异步，后台线程）
/// - Parameter data: 要发送的字符串
- (void)send:(NSString *)data;

@end

NS_ASSUME_NONNULL_END
