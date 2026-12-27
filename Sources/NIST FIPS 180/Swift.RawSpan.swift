extension Swift.RawSpan {
    func words<Word: ConvertibleFromBytes>(at offset: Int) -> InlineArray<16, Word> {
        load(fromByteOffset: offset, as: InlineArray<16, Word>.self)
    }
}
