use std::fs;

fn main() {
    let contents = fs::read_to_string("in.txt").expect("");

    let map: Vec<&str> = contents.split('\n').collect();

    let mut ans: u32 = 0;

    for (i, row) in map.iter().enumerate() {
        for (j, cell) in row.chars().enumerate() {
            if cell == '.' {
                continue;
            }

            for h in i + 1..map.len() {
                for w in j + 1..row.len() {
                    if h - i != w - j {
                        continue;
                    }
                    let topright = map[i].chars().nth(w);
                    let bottomleft = map[h].chars().nth(j);
                    let bottomright = map[h].chars().nth(w);

                    if topright == Some('#') && bottomleft == Some('#') && bottomright == Some('#')
                    {
                        ans += 1;
                    }
                }
            }
        }
    }

    println!("{ans}");
}
