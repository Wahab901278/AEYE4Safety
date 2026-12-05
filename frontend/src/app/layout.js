import { Archivo, Raleway } from "next/font/google";
import "./globals.css";
import NavBar from "./components/NavBar";

const archivo = Archivo({
  variable: "--font-archivo",
  subsets: ["latin"],
  axes: ["wdth"],
});

const raleway = Raleway({
  variable: "--font-raleway",
  subsets: ["latin"],
  weight: ["100", "200", "300", "400", "500", "600", "700", "800", "900"],
});

export const metadata = {
  title: "AEye4Safety - Smart Food Analysis",
  description: "Scan and analyze food products for health insights with AI-powered ingredient analysis",
};

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body
        className={`${raleway.variable} ${archivo.variable} font-raleway antialiased`}
        style={{ backgroundColor: '#f8fbfc' }}
      >
        <NavBar />
        <main className="min-h-screen">
          {children}
        </main>
      </body>
    </html>
  );
}
