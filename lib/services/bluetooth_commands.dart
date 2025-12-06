/// Bluetooth Command Constants for ESP32 Control
/// 
/// These commands are sent to the ESP32 device to control movement
class BluetoothCommands {
  // Movement commands
  static const int STOP = 0;
  static const int FORWARD = 1;
  static const int LEFT = 2;
  static const int RIGHT = 3;
  static const int BACKWARD = 4;
  
  // Chair position commands
  static const int NORMAL = 5;
  static const int REST = 6;
  static const int TILT = 7;
  
  // Emergency command
  static const int SOS = 8;
  
  /// Get command name for debugging
  static String getCommandName(int command) {
    switch (command) {
      case STOP:
        return 'STOP';
      case FORWARD:
        return 'FORWARD';
      case LEFT:
        return 'LEFT';
      case RIGHT:
        return 'RIGHT';
      case BACKWARD:
        return 'BACKWARD';
      case NORMAL:
        return 'NORMAL';
      case REST:
        return 'REST';
      case TILT:
        return 'TILT';
      case SOS:
        return 'SOS';
      default:
        return 'UNKNOWN';
    }
  }
}
