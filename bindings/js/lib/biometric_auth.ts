// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.

import { native, deliverEvent } from "./runtime.ts";

export type BiometricAuthRequestId = number;

export const BiometricType = {
  None: 0,
  Fingerprint: 1,
  Face: 2,
  Iris: 3,
  Optic: 4,
} as const;
export type BiometricType = (typeof BiometricType)[keyof typeof BiometricType];

export const BiometricAvailability = {
  Unknown: 0,
  Available: 1,
  NoHardware: 2,
  HardwareUnavailable: 3,
  NotEnrolled: 4,
  PasscodeNotSet: 5,
  SecurityUpdateRequired: 6,
} as const;
export type BiometricAvailability = (typeof BiometricAvailability)[keyof typeof BiometricAvailability];

export const BiometricAuthStatus = {
  Authenticated: 0,
  UserCanceled: 1,
  SystemCanceled: 2,
  FallbackRequested: 3,
  NotAvailable: 4,
  NotEnrolled: 5,
  PasscodeNotSet: 6,
  Lockout: 7,
  LockoutPermanent: 8,
  Failed: 9,
} as const;
export type BiometricAuthStatus = (typeof BiometricAuthStatus)[keyof typeof BiometricAuthStatus];

export interface BiometricAuthOptions {
  title?: string | null;
  subtitle?: string | null;
  fallbackButtonTitle?: string | null;
  allowDeviceCredential: boolean;
  isConfirmationRequired: boolean;
}

export interface BiometricAuthResult {
  status: BiometricAuthStatus;
  isAuthenticated: boolean;
  errorMessage: string;
}

export class BiometricAuth {
  private constructor() {}

  static isSupported(): boolean {
    return native.native_biometric_auth_is_supported();
  }

  static getAvailability(): BiometricAvailability {
    return native.native_biometric_auth_get_availability();
  }

  static isDeviceCredentialAvailable(): boolean {
    return native.native_biometric_auth_is_device_credential_available();
  }

  static getAvailableTypes(): BiometricType[] {
    return native.native_biometric_auth_get_available_types();
  }

  static authenticate(reason: string, options: BiometricAuthOptions, callback: (arg0: BiometricAuthResult) => void): BiometricAuthRequestId {
    return native.native_biometric_auth_authenticate(reason, options, (arg0: any, delivery: bigint) => deliverEvent(delivery, () => [arg0] as const, (values) => callback(...values)));
  }

  static cancelAuthentication(requestId: BiometricAuthRequestId): boolean {
    return native.native_biometric_auth_cancel_authentication(requestId);
  }

  static isAuthenticationPending(requestId: BiometricAuthRequestId): boolean {
    return native.native_biometric_auth_is_authentication_pending(requestId);
  }
}
