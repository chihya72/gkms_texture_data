// Standalone transport check, no game or plugin required.
#import <Foundation/Foundation.h>
#import <zlib.h>

static NSData *download(NSString *address, NSUInteger cap) {
    NSURL *url = [NSURL URLWithString:address];
    if (![url.scheme isEqual:@"https"]) return nil;
    NSURLSessionConfiguration *config = NSURLSessionConfiguration.ephemeralSessionConfiguration;
    config.timeoutIntervalForRequest = 15;
    config.timeoutIntervalForResource = 40;
    NSURLSession *session = [NSURLSession sessionWithConfiguration:config];
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    __block NSData *data = nil;
    NSURLSessionDownloadTask *task = [session downloadTaskWithURL:url completionHandler:
        ^(NSURL *file, NSURLResponse *response, NSError *error) {
            if (error) NSLog(@"%@", error.localizedDescription);
            NSNumber *length = nil;
            if (!error && [response isKindOfClass:NSHTTPURLResponse.class] &&
                ((NSHTTPURLResponse *)response).statusCode == 200 && [response.URL.scheme isEqual:@"https"] &&
                [file getResourceValue:&length forKey:NSURLFileSizeKey error:nil] && length.unsignedLongLongValue <= cap)
                data = [NSData dataWithContentsOfURL:file];
            dispatch_semaphore_signal(done);
        }];
    [task resume];
    if (dispatch_semaphore_wait(done,dispatch_time(DISPATCH_TIME_NOW,45*NSEC_PER_SEC))) {
        [session invalidateAndCancel];
        return nil;
    }
    [session finishTasksAndInvalidate];
    return data;
}

int main(int argc, char **argv) {
    @autoreleasepool {
        if (argc != 2) return 1;
        NSData *expected = [NSData dataWithContentsOfFile:[NSString stringWithUTF8String:argv[1]]];
        if (!expected.length) return 2;
        NSData *metadata = download(@"https://texture.gakumas.cn/api/gkms_solver_data",128*1024);
        if (!metadata.length) return 3;
        NSDictionary *info = [NSJSONSerialization JSONObjectWithData:metadata options:0 error:nil];
        NSDictionary *asset = [info[@"assets"] firstObject];
        NSString *url = asset[@"browser_download_url"];
        if (![asset[@"name"] isEqual:@"solver-v1.json"] ||
            ![url hasPrefix:@"https://cf.gakumas.cn/gkms_solver_data/"]) return 4;
        NSData *bytes = download(url,768*1024);
        if (bytes.length != [asset[@"size"] unsignedLongValue] || ![expected isEqualToData:bytes]) return 5;
        NSDictionary *doc = [NSJSONSerialization JSONObjectWithData:bytes options:0 error:nil];
        if (![info[@"tag_name"] isEqual:[NSString stringWithFormat:@"v%@",doc[@"revision"]]] ||
            [doc[@"format"] intValue]!=1 || [doc[@"rules"] intValue]!=91 || [doc[@"layout"] intValue]!=27) return 6;
        uLongf size = [doc[@"rawSize"] unsignedLongValue];
        if (!size || size > 6*1024*1024) return 7;
        NSData *compressed = [[NSData alloc] initWithBase64EncodedString:doc[@"tables"] options:0];
        NSMutableData *raw = [NSMutableData dataWithLength:size];
        if (!compressed.length || uncompress(raw.mutableBytes,&size,compressed.bytes,compressed.length)!=Z_OK ||
            size!=raw.length) return 8;
        NSLog(@"iOS NSURLSession %@ — %lu bytes matched, %lu bytes decompressed",info[@"tag_name"],
              (unsigned long)bytes.length,(unsigned long)size);
        return 0;
    }
}
