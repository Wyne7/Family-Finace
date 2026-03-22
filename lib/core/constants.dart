/// App-wide constants (limits, JSON schema version, etc.).
library;

/// Minimum and maximum family size during onboarding.
const int kMinFamilyMembers = 1;
const int kMaxFamilyMembers = 10;

/// JSON backup format version — bump when import/export shape changes.
const int kBackupFormatVersion = 1;
