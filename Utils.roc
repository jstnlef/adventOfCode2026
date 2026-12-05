Utils :: [].{
	count : List(a) -> Dict(a, U64) where [a.is_eq : a, a -> Bool, a.to_hash : a, Hasher -> Hasher]
	count = |items| {
		items.fold(Dict.empty(), |dict, item|
			dict.update(item, |maybe| Ok((maybe ?? 0) + 1)))
	}

	memoized = |cache, key, compute| {
    match cache.get(key) {
      Ok(value) => (value, cache)
      Err(KeyNotFound) => {
        value = compute(key)
        (value, cache.insert(key, value))
      }
    }
	}
}
