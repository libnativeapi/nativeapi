# AUTO-GENERATED. DO NOT EDIT.
# Any manual changes WILL BE LOST when this file is regenerated.
# ruff: noqa: E501
"""Generated from in_app_review.h."""

from __future__ import annotations

from collections.abc import Callable

from . import _capi as _C
from . import _runtime as _rt


class InAppReview:
    """The process-wide InAppReview; every member is static."""

    def __init__(self) -> None:
        raise TypeError("InAppReview is a singleton; call its static methods")

    @staticmethod
    def is_supported() -> bool:
        raw = _C.native_in_app_review_is_supported()
        return raw

    @staticmethod
    def request_review(callback: Callable[[bool], None]) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_in_app_review_request_review(native_callback, _rt.user_data(native_callback), _rt.release_user_data)

    @staticmethod
    def open_store_listing(app_id: str, callback: Callable[[bool], None]) -> None:
        native_callback = _rt.make_callback(_C.native_bool_callback_t, lambda a0, _user_data: callback(bool(a0)))
        _C.native_in_app_review_open_store_listing(
            _rt.encode(app_id),
            native_callback,
            _rt.user_data(native_callback),
            _rt.release_user_data,
        )
