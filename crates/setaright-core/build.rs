// SPDX-License-Identifier: GPL-3.0-or-later
// Embeds Thunderbird's ISPDB files (third_party/ispdb, MPL-2.0) unchanged,
// so the app needs no file next to it and never looks anything up online.
use std::path::PathBuf;

fn main() {
    let dir = PathBuf::from(std::env::var("CARGO_MANIFEST_DIR").unwrap()).join("../../third_party/ispdb");
    println!("cargo:rerun-if-changed={}", dir.display());
    let mut names: Vec<String> = std::fs::read_dir(&dir)
        .expect("third_party/ispdb")
        .flatten()
        .map(|e| e.file_name().to_string_lossy().to_string())
        .filter(|n| n.ends_with(".xml"))
        .collect();
    names.sort();
    let mut out = String::from("/// The ISPDB files as (file name, text), in name order.\npub const FILES: &[(&str, &str)] = &[\n");
    for name in &names {
        let path = dir.join(name).canonicalize().unwrap();
        out.push_str(&format!("    ({name:?}, include_str!({:?})),\n", path.display().to_string()));
    }
    out.push_str("];\n");
    std::fs::write(PathBuf::from(std::env::var("OUT_DIR").unwrap()).join("ispdb_files.rs"), out).unwrap();
}
