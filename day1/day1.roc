import "input.txt" as input : Str

main! = |_| {
	lines = input.split_on("\n")

	echo!("linecount -> ${lines.len().to_str()}\n")

	freqs = lines.fold(
		Dict.empty(),
		|dict, line| {
			id = match U32.from_str(line) {
				Ok(value) => value
				Err(_) => 0
			}
			match dict.get(id) {
				Ok(value) => {
					dict.insert(id, value + 1.U32)
				}
				Err(_) => {
					dict.insert(id, 1.U32)
				}
			}
		},
	).to_list()
	_ = freqs.for_each!(|line| echo!("${Str.inspect(line)}\n"))
	echo!("freqs -> ${freqs.len().to_str()}\n")
	_ = freqs.sort_by(|id| id.1).take_last(3).for_each!(|id| echo!("id -> ${Str.inspect(id)}\n")) # take first for p2

	Ok({})
}
