import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../viewmodels/apod_viewmodel.dart';

class ApodView extends StatelessWidget {
  const ApodView({super.key});

  @override
  Widget build(BuildContext context) {
    // Cores da nossa estética Kawaii
    const backgroundColor = Color(0xFFFFF0F5); // Lavanda Blush
    const textColor = Color(0xFF4B4277);
    const quoteColor = Color(0xFFD291BC);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          "✨ Fotos falsas!!! ✨",
          style: GoogleFonts.mochiyPopOne(color: textColor),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        // Consumer reconstrói a UI quando o ViewModel muda
        child: Consumer<ApodViewModel>(
          builder: (context, viewModel, child) {
            switch (viewModel.state) {
              case ViewState.loading:
                return const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: quoteColor),
                    SizedBox(height: 20),
                    Text("Buscando estrelas... 💖", style: TextStyle(color: textColor, fontSize: 16)),
                  ],
                );
              case ViewState.error:
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    "😿 Ops! Algo deu errado...\n${viewModel.errorMessage}",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.fredoka(fontSize: 18, color: textColor),
                  ),
                );
              case ViewState.success:
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Título
                      Text(
                        viewModel.apodData!.title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.mochiyPopOne(fontSize: 24, color: textColor),
                      ),
                      const SizedBox(height: 20),
                      // Imagem com bordas arredondadas
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20.0),
                        child: Image.network(
                          viewModel.apodData!.url,
                          fit: BoxFit.cover,
                          // Mostra um loading enquanto a imagem baixa
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              height: 250,
                              alignment: Alignment.center,
                              child: const CircularProgressIndicator(color: quoteColor),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Explicação
                      Text(
                        viewModel.apodData!.explanation,
                        textAlign: TextAlign.justify,
                        style: GoogleFonts.fredoka(fontSize: 16, color: textColor.withOpacity(0.8)),
                      ),
                      const SizedBox(height: 30),
                      // Frase do Sun Tzu
                      Text(
                        '“${viewModel.sunTzuQuote}”\n- Sun Tzu',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.caveat(fontSize: 22, color: quoteColor, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                );
              default:
                return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}