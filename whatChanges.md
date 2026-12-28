# Confirmed Changes from Mojo 1.0.0 of the original repo to 1.4.0 (current nightly version)


## confirmed changes




==MAJOR CHANGE== from `ImmutUntrackedOrigin` to `ImmUntrackedOrigin`. This was confirmed in the [Changelog 1.1.0](https://mojolang.org/releases/v1.1.0/), on the "Deprecated aliases and renamed APIs" section :

> Removed the origin aliases left over from the `Immut` to `Imm` and `External` to `Untracked` renames. Use the surviving spelling in each case: `ImmOrigin` for `ImmutOrigin`, `ImmUnsafeAnyOrigin` for `ImmutUnsafeAnyOrigin`, `ImmStaticOrigin` for `StaticConstantOrigin`, `UntrackedOrigin` for `ExternalOrigin`, `MutUntrackedOrigin` for `MutExternalOrigin`, and `ImmUntrackedOrigin` for both `ImmutUntrackedOrigin` and `ImmutExternalOrigin`.\



==MAJOR CHANGE== from `ImmutOrigin` to `ImmOrigin`. Confirmed in the [Changelog 1.1.0](https://mojolang.org/releases/v1.1.0/) 's "Deprecated aliases and renamed APIs":

> Rem1oved the origin aliases left over from the `Immut` to `Imm` and `External` to `Untracked` renames. Use the surviving spelling in each case: `ImmOrigin` for `ImmutOrigin`, `ImmUnsafeAnyOrigin` for `ImmutUnsafeAnyOrigin`, `ImmStaticOrigin` for `StaticConstantOrigin`, `UntrackedOrigin` for `ExternalOrigin`, `MutUntrackedOrigin` for `MutExternalOrigin`, and `ImmUntrackedOrigin` for both `ImmutUntrackedOrigin` and `ImmutExternalOrigin`.
>


==MAJOR CHANGE== from `InlineArray` to `Array`. This was confirmed in [Changelog 1.1.0](https://mojolang.org/releases/v1.1.0/) , on the "Deprecated aliases and renamed APIs" section:

> Removed the temporary `InlineArray` alias for `Array`, including its re-exports from `std.collections` and the prelude. Use `Array` directly.


==MAJOR CHANGE== from `as_c_string_slice` to `c_string_span`. Confirmed in [Changelog 1.1.0](https://mojolang.org/releases/v1.1.0/), on the "Pointer and Memory" section. `as_c_string_slice` still works in 1.1.0, but 1.3.0 overrule that. Now, use only `c_string_span`:

> Renamed `CStringSlice` to [`CStringSpan`](https://mojolang.org/docs/std/ffi/cstring/CStringSpan/), matching the `Span`-based naming of the other non-owning view types (`StringSpan`, [`Span`](https://mojolang.org/docs/std/collections/span/Span/)). The old `CStringSlice` name remains available as a compatibility alias. Likewise, `as_c_string_slice()` is now `as_c_string_span()`. (from 1.1.0 changelog)


In [1.3.0 Changelog](https://mojolang.org/releases/v1.3.0) :

> The `CStringSlice` alias and `as_c_string_slice()` on `String`, `StringSlice`, and `StringLiteral`. Use [`CStringSpan`](https://mojolang.org/docs/std/ffi/cstring/CStringSpan/) and `as_c_string_span()`.


==MAJOR CHANGE== from `CStringSlice` to `CStringSpan`. Confirmed in [1.3.0 Changelog](https://mojolang.org/releases/v1.3.0/#new-syntax) :

> The `CStringSlice` alias and `as_c_string_slice()` on `String`, `StringSlice`, and `StringLiteral`. Use [`CStringSpan`](https://mojolang.org/docs/std/ffi/cstring/CStringSpan/) and `as_c_string_span()`.


==MAJOR CHANGE== from `StaticConstantOrigin` to `ImmmStaticOrigin`. Confirmed in 1.1.0  changelog, on the "Removed > Deprecated aliases and renamed APIs "section:

> Removed the origin aliases left over from the `Immut` to `Imm` and `External` to `Untracked` renames. Use the surviving spelling in each case: `ImmOrigin` for `ImmutOrigin`, `ImmUnsafeAnyOrigin` for `ImmutUnsafeAnyOrigin`, `ImmStaticOrigin` for `StaticConstantOrigin`, `UntrackedOrigin` for `ExternalOrigin`, `MutUntrackedOrigin` for `MutExternalOrigin`, and `ImmUntrackedOrigin` for both `ImmutUntrackedOrigin` and `ImmutExternalOrigin`. 


==MAJOR CHANGE== from `UnsafePointer` to `Pointer`. Confirmed in 1.3.0

> Removed APIs that were deprecated in Mojo 1.1 or earlier. Use the replacement in each case:  
> - The `UnsafePointer` alias and the `std.memory.unsafe_pointer` module that defined it. Use `Pointer`.


==MAJOR CHANGE== from `bitcast` to `unsafe_bitcast`. Confirmed in 1.3.0 Changelog:

> The `Pointer` methods `load()`, `store()`, `strided_load()`, `strided_store()`, `gather()`, `scatter()`, `free()`, `bitcast()`, `address_space_cast()`, and `take_pointee()`. Use their `unsafe_`-prefixed spellings, such as [`unsafe_load()`](https://mojolang.org/docs/std/memory/pointer/Pointer/#unsafe_load).


==MAJOR CHANGE== from `memset_zero` to `unsafe_memset_zero`. Confirmed in 1.1.0:

> The raw memory functions `memcpy()`, `memset()`, `memset_zero()`, `uninit_move_n()`, `uninit_copy_n()`, and `destroy_n()`. Use [`unsafe_memcpy()`](https://mojolang.org/docs/std/memory/memory/unsafe_memcpy/), `unsafe_memset()`, `unsafe_memset_zero()`, `unsafe_uninit_move_n()`, `unsafe_uninit_copy_n()`, and `unsafe_destroy_n()` instead.


==MAJOR CHANGE== from `memcpy` to `unsafe_memcpy`. Confirmed in 1.3.0 Changelog:
> The raw memory functions `memcpy()`, `memset()`, `memset_zero()`, `uninit_move_n()`, `uninit_copy_n()`, and `destroy_n()`. Use [`unsafe_memcpy()`](https://mojolang.org/docs/std/memory/memory/unsafe_memcpy/), `unsafe_memset()`, `unsafe_memset_zero()`, `unsafe_uninit_move_n()`, `unsafe_uninit_copy_n()`, and `unsafe_destroy_n()` instead.
>


==MAJOR CHANGE== from `ImplicitlyDeletable` to `Deinitable` per 1.1.0 changelogs:

> Removed the `ImplicitlyDestructible` and `ImplicitlyDeletable` aliases. Use `Deinitable`.
>



==NON-BREAKING-CHANGE== from `MutUntrackedOrigin` to `MutUntrackedUnsafeOrigin`. Confirmation and evidence in (https://mojolang.org/releases/v1.3.0)

> [`UnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#unsafeuntrackedorigin), [`ImmUnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#immunsafeuntrackedorigin), and [`MutUnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#mutunsafeuntrackedorigin) are new names for `UntrackedOrigin`, `ImmUntrackedOrigin`, and `MutUntrackedOrigin`. An untracked origin is the empty origin, so a reference with one keeps no value alive, and you must make sure that the memory it points to outlives every use. The `Unsafe` prefix makes that visible wherever the origin appears. The old names still work.


==NON-BREAKING-CHANGE== from `ImmUntrackedOrigin` to `ImmUntrackedUnsafeOrigin`.  This was not a breaking change, as `ImmUntrackedOrigin` still works. However, apply this as this will make further work on updating the library easieer. Confirmation and evidence in (https://mojolang.org/releases/v1.3.0) on the "Renames and deprecations" section :

> [`UnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#unsafeuntrackedorigin), [`ImmUnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#immunsafeuntrackedorigin), and [`MutUnsafeUntrackedOrigin`](https://mojolang.org/docs/std/origin/#mutunsafeuntrackedorigin) are new names for `UntrackedOrigin`, `ImmUntrackedOrigin`, and `MutUntrackedOrigin`. An untracked origin is the empty origin, so a reference with one keeps no value alive, and you must make sure that the memory it points to outlives every use. The `Unsafe` prefix makes that visible wherever the origin appears. The old names still work.
