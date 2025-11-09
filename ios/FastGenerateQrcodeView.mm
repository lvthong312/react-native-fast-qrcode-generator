#import "FastGenerateQrcodeView.h"

#import <react/renderer/components/FastGenerateQrcodeViewSpec/ComponentDescriptors.h>
#import <react/renderer/components/FastGenerateQrcodeViewSpec/EventEmitters.h>
#import <react/renderer/components/FastGenerateQrcodeViewSpec/Props.h>
#import <react/renderer/components/FastGenerateQrcodeViewSpec/RCTComponentViewHelpers.h>

#import "RCTFabricComponentsPlugins.h"
#import "FastGenerateQrcode-Swift.h"
using namespace facebook::react;

@interface FastGenerateQrcodeView () <RCTFastGenerateQrcodeViewViewProtocol>

@end

@implementation FastGenerateQrcodeView {
  FastGenerateQRCodeImpl * _view;
}

+ (ComponentDescriptorProvider)componentDescriptorProvider
{
    return concreteComponentDescriptorProvider<FastGenerateQrcodeViewComponentDescriptor>();
}

- (instancetype)initWithFrame:(CGRect)frame
{
  if (self = [super initWithFrame:frame]) {
    static const auto defaultProps = std::make_shared<const FastGenerateQrcodeViewProps>();
    _props = defaultProps;

    _view = [[FastGenerateQRCodeImpl alloc] init];

    self.contentView = _view;
  }

  return self;
}

- (void)updateProps:(Props::Shared const &)props oldProps:(Props::Shared const &)oldProps
{
    const auto &oldViewProps = *std::static_pointer_cast<FastGenerateQrcodeViewProps const>(_props);
    const auto &newViewProps = *std::static_pointer_cast<FastGenerateQrcodeViewProps const>(props);

    if (oldViewProps.value != newViewProps.value) {
      NSString *valueString = [[NSString alloc] initWithUTF8String:newViewProps.value.c_str()];
         [_view setValueWithValue:(valueString)];
    }
  
    if (oldViewProps.correctionLevel != newViewProps.correctionLevel) {
      NSString *correctionString = [[NSString alloc] initWithUTF8String:newViewProps.correctionLevel.c_str()];
         [_view setCorrectionLevelWithValue:(correctionString)];
    }
    [super updateProps:props oldProps:oldProps];
}

Class<RCTComponentViewProtocol> FastGenerateQrcodeViewCls(void)
{
    return FastGenerateQrcodeView.class;
}

- hexStringToColor:(NSString *)stringToConvert
{
    NSString *noHashString = [stringToConvert stringByReplacingOccurrencesOfString:@"#" withString:@""];
    NSScanner *stringScanner = [NSScanner scannerWithString:noHashString];

    unsigned hex;
    if (![stringScanner scanHexInt:&hex]) return nil;
    int r = (hex >> 16) & 0xFF;
    int g = (hex >> 8) & 0xFF;
    int b = (hex) & 0xFF;

    return [UIColor colorWithRed:r / 255.0f green:g / 255.0f blue:b / 255.0f alpha:1.0f];
}

@end
