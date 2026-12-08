import './globals.css';
import type { Metadata } from 'next';
import { Playfair_Display, Inter } from 'next/font/google';
import SiteHeader from '@/components/site-header';
import SiteFooter from '@/components/site-footer';
import WhatsAppFloat from '@/components/whatsapp-float';
import { SITE } from '@/lib/site';

const playfair = Playfair_Display({
  subsets: ['latin'],
  variable: '--font-playfair',
});

const inter = Inter({ subsets: ['latin'], variable: '--font-inter' });

export const metadata: Metadata = {
  title: {
    default: `${SITE.name} — Find Your Dream Home in Abuja`,
    template: `%s | ${SITE.name}`,
  },
  description:
    'Verified luxury homes for sale in Abuja. Gwarinpa, Wuse 2, Maitama, Garki, Lugbe and Kubwa. Free property inspection, no scam. Call or WhatsApp 0818 043 7605.',
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" className={`${playfair.variable} ${inter.variable}`}>
      <body className="font-sans">
        <SiteHeader />
        <main className="min-h-screen">{children}</main>
        <SiteFooter />
        <WhatsAppFloat />
      </body>
    </html>
  );
}
