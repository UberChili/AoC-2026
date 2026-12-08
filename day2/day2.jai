#import "Basic";
#import "String";


main :: () {
    waypoints: string = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv";
    program: string = "yrrvrrrrggrrvogvryryvrgryvyoroyrvrygrrooyggvgrgygooyrrgryoryovryryrrrrrggoryoryryrrvvrrogrryrrvrrrrogvgogrgrggyyyoryrrrvroyoyogvrrrrovgogyyrryorovovyrvovroryroyryryvrrvrrryvoyrgyyyrorgyvrogrvrgrvyvyvryrgyvrrygyryvgvvryyvyyvgrgogoryryrvgrogryrogorgrrrrrgoyvryvrororgvrooryrgyyvvooyyvorvrroovoggyyyvrvvyvyrrgrrgrvrvvyyyryygygrrgvrorryvrryyyrrooovgvggroryorgrrogryrvryoggvorgvyyryyygoorvooryorgryrryvrogyorrryvgvrvvyyryyygvyvoorrgvrgyyryryyrvorovryryvrrvryrryrggryvryorvrvoyogggovyvyrrryrggyyryygvvyoyorgyvrvvyrggygrrvygrggryyoyygvoyyorryrrggovoryorvgyggyyvororgoyrgyrgovoryvrorrryoygryggorvrroygyorrvrvyrgyyryygggyyryovrgryryrgorygrrygyvvogyvrgvyrgrvyyogrggrovrovrrryrvrgyrrrgrgrvryorgyyrvyyyorvogrryvvryyovogvogggogyoyryryvrgryygrrovvyrogoggrovovryvvyrygvgoogggyovyvrryogrrovroyrgyggggyryyryygvyroyrrrggryvgvyyggyvrrovyvvgyrgrvgrogvryyvvryyoryggvyroggygrgvygorvgryrrgrgrorrvoovyyoyvrrvyyoryrogroggoyyorryroyor";
    program_example := "obbvb";

    // Shit
    distances: [..]int;
    defer array_free(distances);

    pos := 0; // Where we are on the waypoints 
    for program_example {
        d: int = 0; // distance walked starting from visited waypoints

        d += 1;
        pos = (pos + 1) % waypoints.count;

        while it != waypoints[pos] {
            pos = (pos + 1) % waypoints.count;
            d += 1;
        }
        array_add(*distances, d);
    }

    total: int = 0;
    for distances {
        print("%\n", it);
        total += it;
    }

    print("Result: %\n", total);
}
