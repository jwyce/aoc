const input = await Bun.file(`${import.meta.dir}/input.txt`).text();
const grid = input
	.trim()
	.split("\n")
	.map((l) => l.split(""));

function part1() {
	const h = grid.length;
	const w = grid[0].length;
	let count = 0;

	for (let y = 0; y < h; y++) {
		for (let x = 0; x < w; x++) {
			const cell = grid[y][x];
			if (cell === "#") {
				for (let d = 1; d < Math.max(h, w); d++) {
					if (
						grid[y]?.[x + d] === "#" &&
						grid[y + d]?.[x] === "#" &&
						grid[y + d]?.[x + d] === "#"
					) {
						count++;
					}
				}
			}
		}
	}

	return count;
}

function part2() {
	const h = grid.length;
	const w = grid[0].length;
	let count = 0;

	for (let y = 0; y < h; y++) {
		for (let x = 0; x < w; x++) {
			const cell = grid[y][x];
			if (cell === "#") {
				for (let dx = 1; dx < Math.max(h, w); dx++) {
					for (let dy = 0; dy < Math.max(h, w); dy++) {
						if (
							grid[y + dy]?.[x + dx] === "#" &&
							grid[y + dx]?.[x - dy] === "#" &&
							grid[y + dy + dx]?.[x + dx - dy] === "#"
						) {
							count++;
						}
					}
				}
			}
		}
	}
	return count;
}

console.log("Part 1:", part1());
console.log("Part 2:", part2());
