use crate::vec3::Vec3;
use std::io::Write;
pub type Color = Vec3;

pub fn write_color<W: Write>(out: &mut W, pixel_color: Color) {
    let r = pixel_color.x;
    let g = pixel_color.y;
    let b = pixel_color.z;

    let rbyte: i64 = (255.999 * r) as i64;
    let gbyte: i64 = (255.999 * g) as i64;
    let bbyte: i64 = (255.999 * b) as i64;

    let _ = writeln!(out, "{} {} {}", rbyte, gbyte, bbyte);
}
