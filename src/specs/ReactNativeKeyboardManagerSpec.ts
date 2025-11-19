import { TurboModule, TurboModuleRegistry } from 'react-native';

export interface Spec extends TurboModule {
  enable: () => void;
  disable: () => void;
}

export default TurboModuleRegistry.getEnforcing<Spec>(
  'ReactNativeKeyboardManager',
);
