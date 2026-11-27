#include "Color.h"
#include "Vec3.h"

#include <iostream>

int main()
{
	// Image
	int imageWidth = 256;
	int imageHeight = 256;

	// Render
	std::cout << "P3\n" << imageWidth << ' ' << imageHeight << "\n255\n";

	for (int j = 0; j < imageHeight; j++)
	{
		std::clog << "\rScanlines remaining: " << (imageHeight - j) << ' ' << std::flush;
		for (int i = 0; i < imageWidth; i++)
		{
			auto PixelColor = Color(double(i) / (imageWidth - 1), double(j) / (imageHeight - 1), 0);
			WriteColor(std::cout, PixelColor);
		}
	}

	std::clog << "\rDone.                 \n";

	return 0;
}
