app [main!] {
	pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	unicode: "https://github.com/roc-lang/unicode/releases/download/4.4.0/9qGDBYdjWTJFMhauxdUMpWHDQuzRd4E4E2dtBDHNffnS.tar.zst",
}

import "input.txt" as input : Str
import unicode.Grapheme
import pf.Stdout

main! = |_| {
	waypoints = ["r", "o", "y", "g", "b", "v"]
	program = Grapheme.split(input)
	Stdout.line!("waypt count -> ${program.len().to_str()}")?
	distance = program.fold(
		0.U64,
		|dist, waypoint| {
			pos = dist % waypoints.len()
			var $steps = 1.U64
			while True {
				match waypoints.get_wrap(pos + $steps) {
					Ok(val) =>
						{
							if val == waypoint {
								break
							}
						}
					Err(_) => {
						break
					}
				}
				$steps = $steps + 1
			}

			dist + $steps
		},
	)
	Stdout.line!("Distance -> ${distance.to_str()}")?

	var $dist = 0.U64
	var $prog_2 = []
	var $program = Grapheme.split(input)
	while !$program.is_empty() {
		pos = $dist % waypoints.len()
		costs = $program.map_with_index(
			|c, idx| {
				var $st = 1.U64
				while True {
					match waypoints.get_wrap(pos + $st) {
						Ok(val) =>
							{
								if val == c {
									break
								}
							}
						Err(_) => {
							break
						}
					}
					$st = $st + 1
				}
				(c, idx, $st)
			},
		).sort_by(|entry| entry.2).rev()
		$prog_2 = $prog_2.append(costs.first()?.0)

		$dist = costs.first()?.2 + $dist
		$program = $program.drop_at(costs.first()?.1)
	}
	dbg ($prog_2)
	distance2 = $prog_2.fold(
		0.U64,
		|dist, waypoint| {
			pos = dist % waypoints.len()
			var $steps = 1.U64
			while True {
				match waypoints.get_wrap(pos + $steps) {
					Ok(val) =>
						{
							if val == waypoint {
								break
							}
						}
					Err(_) => {
						break
					}
				}
				$steps = $steps + 1
			}

			dist + $steps
		},
	)
	Stdout.line!("Distance -> ${distance2.to_str()}")?
	Ok({})
}
