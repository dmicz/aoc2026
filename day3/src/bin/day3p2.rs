use std::fs;

fn main() {
    let contents = fs::read_to_string("in.txt").expect("");

    let map: Vec<&str> = contents.split('\n').collect();

    let mut ans: u32 = 0;

    for offset in 0..map.len() {
        for (i, row) in map.iter().enumerate() {
            for j in 0..row.len() {
                if map[i].chars().nth(j + offset) == Some('.') {
                    continue;
                }

                for h in i + 1..map.len() {
                    for w in j + 1..row.len() {
                        if offset >= h - i || offset >= w - j {
                            continue;
                        }
                        if h - i != w - j {
                            continue;
                        }
                        let topright = map[i + offset].chars().nth(w);
                        let bottomleft = map[h - offset].chars().nth(j);
                        let bottomright = map[h].chars().nth(w - offset);

                        if topright == Some('#')
                            && bottomleft == Some('#')
                            && bottomright == Some('#')
                        {
                            ans += 1;
                        }
                    }
                }
            }
        }
    }
    println!("{ans}");
}
