module.exports = async (req, res) => {
    res.setHeader('Access-Control-Allow-Origin', '*');
    res.setHeader('Access-Control-Allow-Methods', 'GET');
    try {
        // Ambil harga BTC (USD), USDT (IDR), dan emas (IDR) dari CoinGecko.
        // PAX Gold adalah token yang harganya mengikuti 1 troy ounce emas.
        const response = await fetch('https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,tether,pax-gold&vs_currencies=usd,idr');
        const data = await response.json();

        const goldIdrPerOunce = (data['pax-gold'] && data['pax-gold'].idr) ? data['pax-gold'].idr : 0;
        // 1 troy ounce = 31,1034768 gram
        const goldIdrPerGram = goldIdrPerOunce > 0 ? goldIdrPerOunce / 31.1034768 : 0;

        res.status(200).json({
            // BTC/USDT dianggap sama dengan BTC/USD
            btcUsdt: (data.bitcoin && data.bitcoin.usd) ? data.bitcoin.usd : 0,
            usdtIdr: (data.tether && data.tether.idr) ? data.tether.idr : 0,
            // Harga emas per gram dalam rupiah
            goldIdrPerGram: Math.round(goldIdrPerGram)
        });
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
};
