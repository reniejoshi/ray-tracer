mod color;
mod vec3;
use crate::color::Color;

fn main() {
    let image_width: i32 = 256;
    let image_height: i32 = 256;

    println!("P3\n{image_width} {image_height}\n255");

    for y in 0..image_height {
        for x in 0..image_width {
            eprint!("\rScanlines remaining: {:3}", image_height - y);

            let pixel_color = Color::new(
                x as f64 / image_width as f64,
                y as f64 / image_height as f64,
                0.0,
            );
            color::write_color(&mut std::io::stdout(), pixel_color);
        }
    }

    eprintln!("\rDone.                    ");
}
