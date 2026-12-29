use nativeapi::{SecureStorage, SecureStorageAccessibility};

#[test]
fn interaction_policy_is_per_instance() {
    let first = SecureStorage::with_scope("nativeapi.test.policy").unwrap();
    let second = SecureStorage::with_scope("nativeapi.test.policy").unwrap();
    assert!(first.is_interaction_allowed());
    first.set_interaction_allowed(false);
    first.set_accessibility(SecureStorageAccessibility::WhenUnlockedThisDeviceOnly);
    assert!(!first.is_interaction_allowed());
    assert!(second.is_interaction_allowed());
    first.set_interaction_allowed(true);
    assert!(first.is_interaction_allowed());
}
