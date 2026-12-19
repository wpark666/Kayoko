//
//  KayokoPurchaseAuthorization.m
//  Kayoko
//
//  本地构建版：移除 Havoc 购买校验，永远返回已授权。
//

#import "KayokoPurchaseAuthorization.h"

NSString *const kKayokoPurchaseAuthorizationProductIdentifier = @"com.82flex.kayoko";

@implementation KayokoPurchaseAuthorizationResult

#pragma mark - Lifecycle

- (instancetype)initWithState:(KayokoPurchaseAuthorizationState)state
                        error:(NSError *)error
                   statusCode:(NSInteger)statusCode
                statusMessage:(NSString *)statusMessage {
    self = [super init];
    if (self) {
        _state = state;
        _error = error;
        _statusCode = statusCode;
        _statusMessage = [statusMessage copy];
    }
    return self;
}

@end

@implementation KayokoPurchaseAuthorization

#pragma mark - Credential Mirroring（本地版：直接成功，不触碰钥匙串）

+ (BOOL)mirrorHavocCredentialToAppleAccessGroupWithError:(NSError **)error {
    return [self mirrorHavocCredentialToAppleAccessGroupWithSource:nil error:error];
}

+ (BOOL)mirrorHavocCredentialToAppleAccessGroupWithSource:(NSString *_Nullable *_Nullable)source
                                                    error:(NSError **)error {
    if (source) {
        *source = @"local-build";
    }
    return YES;
}

+ (BOOL)mirrorSileoHavocCredentialToAppleAccessGroupWithError:(NSError **)error {
    return YES;
}

#pragma mark - Authorization State（本地版：永远持有通行证）

+ (BOOL)hasAuthorizationPassFlagWithError:(NSError **)error {
    return YES;
}

+ (BOOL)setAuthorizationPassFlagWithError:(NSError **)error {
    return YES;
}

+ (BOOL)clearAuthorizationStateWithError:(NSError **)error {
    return YES;
}

+ (void)checkMirroredPurchaseWithCompletion:(void (^)(KayokoPurchaseAuthorizationResult *result))completion {
    if (!completion) {
        return;
    }
    KayokoPurchaseAuthorizationResult *result =
        [[KayokoPurchaseAuthorizationResult alloc] initWithState:KayokoPurchaseAuthorizationStatePurchased
                                                           error:nil
                                                      statusCode:200
                                                   statusMessage:@"authorized by local build"];
    completion(result);
}

@end
