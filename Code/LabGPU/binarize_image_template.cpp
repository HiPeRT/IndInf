#include <opencv2/opencv.hpp>
#include <iostream>

void binarizeImage(const unsigned char inputImg[],
                   unsigned char outputImg[],
                   unsigned int imgDim) {
    const unsigned char soglia = 128;

    
}

int main() {
    cv::Mat immagine = cv::imread("input.jpg", cv::IMREAD_COLOR);
    if (immagine.empty()) {
        std::cerr << "Errore: impossibile leggere l'immagine." << std::endl;
        return 1;
    }

    // Assicura che i pixel siano memorizzati in un blocco contiguo senza padding di riga
    if (!immagine.isContinuous()) {
        immagine = immagine.clone();
    }

    unsigned int numPixel = static_cast<unsigned int>(immagine.rows * immagine.cols);

    // Alloca la matrice di output
    cv::Mat immagineBinaria(immagine.rows, immagine.cols, CV_8UC1);

    binarizeImage(immagine.data, immagineBinaria.data, numPixel);

    if (!cv::imwrite("output_bw.png", immagineBinaria)) {
        std::cerr << "Errore: impossibile salvare l'immagine." << std::endl;
        return 1;
    }

    std::cout << "Immagine elaborata e salvata correttamente." << std::endl;
    return 0;
}

//sudo apt update && sudo apt install libopencv-dev
//g++ -O2 binarize_image.cpp -o binarize $(pkg-config --cflags --libs opencv4)
