import { StyleSheet, View } from 'react-native';
import { FastQRCodeGenerator } from 'react-native-fast-qrcode-generator';

export default function App() {
  return (
    <View style={styles.container}>
      <FastQRCodeGenerator value="QrCodeValue" correctionLevel="M" style={styles.box} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
  },
  box: {
    width: 300,
    height: 300,
  },
});
