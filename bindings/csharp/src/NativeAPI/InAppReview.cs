// AUTO-GENERATED. DO NOT EDIT.
// Any manual changes WILL BE LOST when this file is regenerated.
#nullable enable

using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Threading;
using CNativeAPI;

namespace NativeAPI;

public sealed partial class InAppReview
{
    /// <summary>The shared instance backed by the native singleton.</summary>
    public static InAppReview Shared { get; } = new InAppReview();
    private InAppReview() { }

    public bool IsSupported() => Interop.native_in_app_review_is_supported();

    public void RequestReview(Action<bool> callback)
    {
        InAppReviewRequestReviewCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
        Interop.native_in_app_review_request_review(nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

    public void OpenStoreListing(string appId, Action<bool> callback)
    {
        InAppReviewOpenStoreListingCallbackNativeCallback nativeCallback = (arg0, userData) => { try { callback(arg0); } catch (Exception) { } };
        Interop.native_in_app_review_open_store_listing(appId, nativeCallback, CallbackKeeper.Hold(nativeCallback), CallbackKeeper.Release);
    }

}

