//! What each binding generates for every symbol, for the API reference.
//!
//! Every generator exposes `reference(api, origins) -> Reference`, filed under
//! the keys of `codegen_shared::symbols` — the same keys the parser files doc
//! comments under. A symbol the binding does not expose is simply absent, and
//! the reference shows it as unavailable in that language.
//!
//! The signatures must be the ones the generator writes into the binding:
//! render code and `reference` call the same signature helpers, so the two
//! cannot drift apart.

use std::collections::BTreeMap;

use codegen_shared::ir::{
    Alias, Api, Class, Constructor, Enum, EnumVariant, EventGroup, EventVariant, Field, Header,
    Method, Struct,
};
use codegen_shared::naming::emitted_group;
use codegen_shared::symbols;
use serde::Serialize;

#[derive(Debug, Clone, Default, Serialize)]
pub struct Reference {
    pub entries: BTreeMap<String, Entry>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct Entry {
    /// The identifier as this language spells it: `setTitle`, `set_title`,
    /// `title` (a Dart / Python property), `TitleBarStyle.hidden`.
    pub name: String,
    /// The declaration as generated, without its body or a trailing `{`, and
    /// without leading indentation: `void setTitle(String title)`,
    /// `pub fn set_title(&self, title: &str)`, `class Window extends …`.
    /// Several lines are allowed (a property getter plus its setter).
    pub signature: String,
}

impl Reference {
    pub fn insert(
        &mut self,
        key: impl Into<String>,
        name: impl Into<String>,
        signature: impl Into<String>,
    ) {
        self.entries.insert(
            key.into(),
            Entry {
                name: name.into(),
                signature: signature.into(),
            },
        );
    }
}

/// Per-language hooks for [`collect`]. Returning `None` omits a symbol from
/// the API reference for that binding.
pub trait ReferenceEmitter {
    fn begin_header(&mut self, _header: &Header) {}

    fn alias(
        &mut self,
        _header: &Header,
        _alias: &Alias,
        _already_present: bool,
    ) -> Option<(String, String)> {
        None
    }

    fn enum_head(&mut self, _item: &Enum) -> Option<(String, String)>;
    fn enum_variant(&mut self, _item: &Enum, _variant: &EnumVariant) -> Option<(String, String)>;

    /// Returning `None` skips the struct and all of its fields, constants, and
    /// methods (e.g. Dart host-provided geometry/color types).
    fn struct_head(&mut self, _item: &Struct) -> Option<(String, String)>;
    fn struct_field(&mut self, _item: &Struct, _field: &Field) -> Option<(String, String)>;
    fn struct_constant(&mut self, _item: &Struct, _constant: &str) -> Option<(String, String)> {
        None
    }
    fn struct_method(&mut self, _item: &Struct, _method: &Method) -> Option<(String, String)> {
        None
    }

    fn event_group_head(&mut self, _group: &EventGroup) -> Option<(String, String)>;
    fn event_common_field(
        &mut self,
        _group: &EventGroup,
        _field: &Field,
    ) -> Option<(String, String)>;
    fn event_variant_head(
        &mut self,
        _group: &EventGroup,
        _variant: &EventVariant,
        _index: usize,
    ) -> Option<(String, String)>;
    fn event_variant_field(
        &mut self,
        _group: &EventGroup,
        _variant: &EventVariant,
        _field: &Field,
    ) -> Option<(String, String)>;

    fn begin_class(&mut self, _class: &Class) {}
    fn class_head(&mut self, _class: &Class) -> Option<(String, String)>;
    fn constructor(&mut self, _class: &Class, _ctor: &Constructor) -> Option<(String, String)>;
    fn class_method(&mut self, _class: &Class, _method: &Method) -> Option<(String, String)>;
    fn listener(
        &mut self,
        _class: &Class,
        _group: Option<&EventGroup>,
    ) -> Option<(String, String)>;
}

/// Shared IR walker used by every binding's `reference()` entry point.
pub fn collect<E: ReferenceEmitter>(api: &Api, emitter: &mut E) -> Reference {
    let mut reference = Reference::default();

    for header in &api.headers {
        emitter.begin_header(header);

        for alias in &header.aliases {
            let already_present = reference.entries.contains_key(&alias.name);
            if let Some((name, sig)) = emitter.alias(header, alias, already_present) {
                reference.insert(&alias.name, name, sig);
            }
        }

        for item in &header.enums {
            if let Some((name, sig)) = emitter.enum_head(item) {
                reference.insert(&item.name, name, sig);
            }
            for (key, variant) in symbols::enum_variants(item).into_iter().zip(&item.variants) {
                if let Some((name, sig)) = emitter.enum_variant(item, variant) {
                    reference.insert(key, name, sig);
                }
            }
        }

        for item in &header.structs {
            let Some((name, sig)) = emitter.struct_head(item) else {
                continue;
            };
            reference.insert(&item.name, name, sig);
            for (key, field) in symbols::struct_fields(item).into_iter().zip(&item.fields) {
                if let Some((name, sig)) = emitter.struct_field(item, field) {
                    reference.insert(key, name, sig);
                }
            }
            for (key, constant) in symbols::struct_constants(item)
                .into_iter()
                .zip(&item.constants)
            {
                if let Some((name, sig)) = emitter.struct_constant(item, constant) {
                    reference.insert(key, name, sig);
                }
            }
            for (key, method) in symbols::struct_methods(item).into_iter().zip(&item.methods) {
                if let Some((name, sig)) = emitter.struct_method(item, method) {
                    reference.insert(key, name, sig);
                }
            }
        }

        for group in &header.events {
            if let Some((name, sig)) = emitter.event_group_head(group) {
                reference.insert(&group.name, name, sig);
            }
            for (key, field) in symbols::event_common_fields(group)
                .into_iter()
                .zip(&group.common)
            {
                if let Some((name, sig)) = emitter.event_common_field(group, field) {
                    reference.insert(key, name, sig);
                }
            }
            for (index, variant) in group.variants.iter().enumerate() {
                if let Some((name, sig)) = emitter.event_variant_head(group, variant, index) {
                    reference.insert(&variant.name, name, sig);
                }
                for (key, field) in symbols::event_variant_fields(variant)
                    .into_iter()
                    .zip(&variant.fields)
                {
                    if let Some((name, sig)) = emitter.event_variant_field(group, variant, field) {
                        reference.insert(key, name, sig);
                    }
                }
            }
        }

        for class in &header.classes {
            emitter.begin_class(class);
            if let Some((name, sig)) = emitter.class_head(class) {
                reference.insert(&class.name, name, sig);
            }
            for (key, ctor) in symbols::constructors(class)
                .into_iter()
                .zip(&class.constructors)
            {
                if let Some((name, sig)) = emitter.constructor(class, ctor) {
                    reference.insert(key, name, sig);
                }
            }
            for (key, method) in symbols::class_methods(class).into_iter().zip(&class.methods) {
                if let Some((name, sig)) = emitter.class_method(class, method) {
                    reference.insert(key, name, sig);
                }
            }
            let group = emitted_group(api, class);
            if let Some((name, sig)) = emitter.listener(class, group) {
                reference.insert(symbols::listener(class), name, sig);
            }
        }
    }

    reference
}
