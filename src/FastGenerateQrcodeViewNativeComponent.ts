import { codegenNativeComponent, type ViewProps } from 'react-native';
export type CorrectionLevel = 'L' | 'M' | 'Q' | 'H';
export interface NativeProps extends ViewProps {
  value?: string;
  correctionLevel?: string;
}

export default codegenNativeComponent<NativeProps>('FastGenerateQrcodeView');
