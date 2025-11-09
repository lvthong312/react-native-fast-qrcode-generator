import FastGenerateQrcodeView, {
  type CorrectionLevel,
  type NativeProps,
} from './FastGenerateQrcodeViewNativeComponent';
export * from './FastGenerateQrcodeViewNativeComponent';
export const FastQRCodeGenerator = (
  props: Omit<NativeProps, 'correctionLevel'> & {
    correctionLevel: CorrectionLevel;
  }
) => {
  return <FastGenerateQrcodeView {...props} />;
};
