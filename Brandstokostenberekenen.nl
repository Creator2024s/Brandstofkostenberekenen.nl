<!DOCTYPE html>
<html lang="nl">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Brandstofkostenberekenen.nl - Bereken je ritkosten</title>
    <link rel="preconnect" href="[fonts.googleapis.com](https://fonts.googleapis.com)">
    <link href="[fonts.googleapis.com](https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap)" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
            min-height: 100vh;
            color: #fff;
            line-height: 1.6;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
        }

        header {
            text-align: center;
            padding: 40px 20px;
        }

        .logo {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            margin-bottom: 16px;
        }

        .logo-icon {
            width: 48px;
            height: 48px;
            background: linear-gradient(135deg, #00d9ff, #0099ff);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        h1 {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(90deg, #00d9ff, #0099ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .tagline {
            color: #a0aec0;
            font-size: 1.1rem;
            margin-top: 8px;
        }

        .card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 32px;
            margin-bottom: 24px;
        }

        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .card-title span {
            width: 32px;
            height: 32px;
            background: linear-gradient(135deg, #00d9ff, #0099ff);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 0.9rem;
            font-weight: 500;
            color: #a0aec0;
            margin-bottom: 8px;
        }

        input, select {
            width: 100%;
            padding: 14px 16px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            color: #fff;
            font-size: 1rem;
            font-family: inherit;
            transition: all 0.3s ease;
        }

        input:focus, select:focus {
            outline: none;
            border-color: #00d9ff;
            background: rgba(255, 255, 255, 0.12);
            box-shadow: 0 0 0 3px rgba(0, 217, 255, 0.1);
        }

        input::placeholder {
            color: #64748b;
        }

        .input-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        @media (max-width: 600px) {
            .input-row {
                grid-template-columns: 1fr;
            }
        }

        .kenteken-input {
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 1px;
        }

        .vehicle-info {
            background: rgba(0, 217, 255, 0.1);
            border: 1px solid rgba(0, 217, 255, 0.3);
            border-radius: 12px;
            padding: 16px;
            margin-top: 12px;
            display: none;
        }

        .vehicle-info.show {
            display: block;
            animation: fadeIn 0.3s ease;
        }

        .vehicle-info h4 {
            font-size: 0.85rem;
            color: #00d9ff;
            margin-bottom: 8px;
        }

        .vehicle-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 12px;
        }

        .vehicle-detail {
            background: rgba(255, 255, 255, 0.05);
            padding: 10px;
            border-radius: 8px;
        }

        .vehicle-detail-label {
            font-size: 0.75rem;
            color: #64748b;
        }

        .vehicle-detail-value {
            font-weight: 600;
            font-size: 0.95rem;
        }

        .btn {
            width: 100%;
            padding: 16px 24px;
            background: linear-gradient(135deg, #00d9ff, #0099ff);
            border: none;
            border-radius: 12px;
            color: #fff;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(0, 217, 255, 0.3);
        }

        .btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.15);
            box-shadow: none;
        }

        .results {
            display: none;
        }

        .results.show {
            display: block;
            animation: slideUp 0.4s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .result-highlight {
            text-align: center;
            padding: 32px;
            background: linear-gradient(135deg, rgba(0, 217, 255, 0.15), rgba(0, 153, 255, 0.15));
            border-radius: 16px;
            margin-bottom: 24px;
        }

        .result-highlight-label {
            font-size: 0.9rem;
            color: #a0aec0;
            margin-bottom: 8px;
        }

        .result-highlight-value {
            font-size: 3.5rem;
            font-weight: 700;
            background: linear-gradient(90deg, #00d9ff, #0099ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .result-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
        }

        .result-item {
            background: rgba(255, 255, 255, 0.05);
            padding: 20px;
            border-radius: 12px;
            text-align: center;
        }

        .result-item-icon {
            font-size: 1.5rem;
            margin-bottom: 8px;
        }

        .result-item-value {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .result-item-label {
            font-size: 0.85rem;
            color: #a0aec0;
        }

        .carpool-section {
            margin-top: 24px;
            padding-top: 24px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .carpool-title {
            font-size: 1rem;
            font-weight: 600;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .carpool-options {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .carpool-option {
            flex: 1;
            min-width: 100px;
            padding: 16px;
            background: rgba(255, 255, 255, 0.05);
            border: 2px solid transparent;
            border-radius: 12px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .carpool-option:hover {
            background: rgba(255, 255, 255, 0.08);
        }

        .carpool-option.active {
            border-color: #00d9ff;
            background: rgba(0, 217, 255, 0.1);
        }

        .carpool-option-people {
            font-size: 1.2rem;
            margin-bottom: 4px;
        }

        .carpool-option-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: #00d9ff;
        }

        .carpool-option-label {
            font-size: 0.75rem;
            color: #a0aec0;
        }

        .use-cases {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }

        .use-case {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 16px;
            padding: 24px;
            text-align: center;
        }

        .use-case-icon {
            font-size: 2.5rem;
            margin-bottom: 12px;
        }

        .use-case-title {
            font-weight: 600;
            margin-bottom: 8px;
        }

        .use-case-desc {
            font-size: 0.9rem;
            color: #a0aec0;
        }

        .loading {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: #fff;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .error-message {
            background: rgba(239, 68, 68, 0.1);
            border: 1px solid rgba(239, 68, 68, 0.3);
            color: #fca5a5;
            padding: 12px 16px;
            border-radius: 8px;
            margin-top: 12px;
            font-size: 0.9rem;
            display: none;
        }

        .error-message.show {
            display: block;
        }

        footer {
            text-align: center;
            padding: 40px 20px;
            color: #64748b;
            font-size: 0.85rem;
        }

        .fuel-prices-info {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 12px;
            padding: 16px;
            margin-top: 16px;
            font-size: 0.85rem;
            color: #a0aec0;
        }

        .fuel-prices-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
            gap: 12px;
            margin-top: 12px;
        }

        .fuel-price-item {
            text-align: center;
            padding: 8px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 8px;
        }

        .fuel-price-type {
            font-size: 0.75rem;
            color: #64748b;
        }

        .fuel-price-value {
            font-weight: 600;
            color: #fff;
        }

        .manual-toggle {
            margin-top: 16px;
            text-align: center;
        }

        .manual-toggle button {
            background: none;
            border: none;
            color: #00d9ff;
            cursor: pointer;
            font-size: 0.9rem;
            text-decoration: underline;
        }

        .manual-input {
            display: none;
            margin-top: 16px;
            padding-top: 16px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .manual-input.show {
            display: block;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <div class="logo">
                <div class="logo-icon">⛽</div>
                <h1>brandstofkostenberekenen.nl</h1>
            </div>
            <p class="tagline">Bereken snel en eenvoudig je brandstofkosten</p>
        </header>

        <div class="card">
            <h2 class="card-title">
                <span>🚗</span>
                Voertuiggegevens
            </h2>
            
            <div class="form-group">
                <label for="kenteken">Kenteken</label>
                <input 
                    type="text" 
                    id="kenteken" 
                    class="kenteken-input" 
                    placeholder="XX-999-XX"
                    maxlength="8"
                >
                <div id="vehicle-info" class="vehicle-info">
                    <h4>Voertuig gevonden</h4>
                    <div class="vehicle-details">
                        <div class="vehicle-detail">
                            <div class="vehicle-detail-label">Merk & Model</div>
                            <div class="vehicle-detail-value" id="vehicle-name">-</div>
                        </div>
                        <div class="vehicle-detail">
                            <div class="vehicle-detail-label">Brandstof</div>
                            <div class="vehicle-detail-value" id="vehicle-fuel">-</div>
                        </div>
                        <div class="vehicle-detail">
                            <div class="vehicle-detail-label">Verbruik</div>
                            <div class="vehicle-detail-value" id="vehicle-consumption">-</div>
                        </div>
                        <div class="vehicle-detail">
                            <div class="vehicle-detail-label">Bouwjaar</div>
                            <div class="vehicle-detail-value" id="vehicle-year">-</div>
                        </div>
                    </div>
                </div>
                <div id="kenteken-error" class="error-message"></div>
            </div>

            <div class="manual-toggle">
                <button type="button" onclick="toggleManualInput()">
                    Geen kenteken? Voer handmatig in
                </button>
            </div>

            <div id="manual-input" class="manual-input">
                <div class="input-row">
                    <div class="form-group">
                        <label for="manual-consumption">Verbruik (L/100km)</label>
                        <input type="number" id="manual-consumption" placeholder="7.5" step="0.1" min="1" max="30">
                    </div>
                    <div class="form-group">
                        <label for="manual-fuel">Brandstoftype</label>
                        <select id="manual-fuel">
                            <option value="benzine">Benzine</option>
                            <option value="diesel">Diesel</option>
                            <option value="lpg">LPG</option>
                        </select>
                    </div>
                </div>
            </div>
        </div>

        <div class="card">
            <h2 class="card-title">
                <span>📍</span>
                Route
            </h2>
            
            <div class="form-group">
                <label for="start">Vertrekpunt</label>
                <input type="text" id="start" placeholder="bijv. Amsterdam Centraal">
            </div>

            <div class="form-group">
                <label for="destination">Bestemming</label>
                <input type="text" id="destination" placeholder="bijv. Rotterdam Centraal">
            </div>

            <div class="input-row">
                <div class="form-group">
                    <label for="return-trip">Retour?</label>
                    <select id="return-trip">
                        <option value="no">Enkele reis</option>
                        <option value="yes">Heen en terug</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="fuel-price">Brandstofprijs (optioneel)</label>
                    <input type="number" id="fuel-price" placeholder="Automatisch" step="0.01" min="0.50" max="5.00">
                </div>
            </div>

            <div class="fuel-prices-info">
                <strong>💡 Gemiddelde brandstofprijzen (mei 2024)</strong>
                <div class="fuel-prices-grid">
                    <div class="fuel-price-item">
                        <div class="fuel-price-type">Benzine (E10)</div>
                        <div class="fuel-price-value">€ 2,09</div>
                    </div>
                    <div class="fuel-price-item">
                        <div class="fuel-price-type">Diesel</div>
                        <div class="fuel-price-value">€ 1,75</div>
                    </div>
                    <div class="fuel-price-item">
                        <div class="fuel-price-type">LPG</div>
                        <div class="fuel-price-value">€ 0,85</div>
                    </div>
                </div>
            </div>
        </div>

        <button class="btn" id="calculate-btn" onclick="calculateCosts()">
            <span>🔍</span>
            Bereken brandstofkosten
        </button>

        <div id="results" class="results">
            <div class="card">
                <h2 class="card-title">
                    <span>💰</span>
                    Resultaat
                </h2>

                <div class="result-highlight">
                    <div class="result-highlight-label">Geschatte brandstofkosten</div>
                    <div class="result-highlight-value" id="total-cost">€ 0,00</div>
                </div>

                <div class="result-grid">
                    <div class="result-item">
                        <div class="result-item-icon">📏</div>
                        <div class="result-item-value" id="result-distance">0 km</div>
                        <div class="result-item-label">Afstand</div>
                    </div>
                    <div class="result-item">
                        <div class="result-item-icon">⛽</div>
                        <div class="result-item-value" id="result-liters">0 L</div>
                        <div class="result-item-label">Brandstof nodig</div>
                    </div>
                    <div class="result-item">
                        <div class="result-item-icon">⏱️</div>
                        <div class="result-item-value" id="result-duration">0 min</div>
                        <div class="result-item-label">Reistijd</div>
                    </div>
                    <div class="result-item">
                        <div class="result-item-icon">💵</div>
                        <div class="result-item-value" id="result-price-per-km">€ 0,00</div>
                        <div class="result-item-label">Per kilometer</div>
                    </div>
                </div>

                <div class="carpool-section">
                    <h3 class="carpool-title">
                        👥 Verdeel de kosten (carpoolen)
                    </h3>
                    <div class="carpool-options" id="carpool-options">
                        <!-- Generated by JS -->
                    </div>
                </div>
            </div>

            <button class="btn btn-secondary" onclick="resetForm()">
                ↩️ Nieuwe berekening
            </button>
        </div>

        <div class="use-cases">
            <div class="use-case">
                <div class="use-case-icon">🚙</div>
                <div class="use-case-title">Carpoolen</div>
                <div class="use-case-desc">Verdeel de kosten eerlijk onder alle medereizigers</div>
            </div>
            <div class="use-case">
                <div class="use-case-icon">🏖️</div>
                <div class="use-case-title">Vakantie plannen</div>
                <div class="use-case-desc">Weet vooraf wat je road trip gaat kosten</div>
            </div>
            <div class="use-case">
                <div class="use-case-icon">💼</div>
                <div class="use-case-title">Zakelijke ritten</div>
                <div class="use-case-desc">Bereken kilometervergoedingen nauwkeurig</div>
            </div>
        </div>

        <footer>
            <p>© 2024 brandstofkostenberekenen.nl</p>
            <p style="margin-top: 8px;">Berekeningen zijn schattingen op basis van gemiddelden. Werkelijk verbruik kan afwijken.</p>
        </footer>
    </div>

    <script>
        // Average fuel prices (update these regularly)
        const FUEL_PRICES = {
            'benzine': 2.09,
            'diesel': 1.75,
            'lpg': 0.85,
            'elektrisch': 0.40 // per kWh, rough estimate
        };

        // Average consumption estimates by fuel type (L/100km)
        const AVG_CONSUMPTION = {
            'benzine': 7.5,
            'diesel': 6.0,
            'lpg': 9.5
        };

        let vehicleData = null;
        let isManualMode = false;

        // Format kenteken for API (remove dashes and spaces)
        function formatKenteken(kenteken) {
            return kenteken.replace(/[-\s]/g, '').toUpperCase();
        }

        // Display kenteken with standard formatting
        function displayKenteken(input) {
            let value = input.value.replace(/[-\s]/g, '').toUpperCase();
            // Dutch kenteken formats vary, just clean it up
            input.value = value;
        }

        // Lookup vehicle by kenteken using RDW open data API
        async function lookupKenteken(kenteken) {
            const formatted = formatKenteken(kenteken);
            if (formatted.length < 6) return null;

            try {
                // RDW Open Data API - Gekentekende voertuigen
                const response = await fetch(
                    `[opendata.rdw.nl](https://opendata.rdw.nl/resource/m9d7-ebf2.json?kenteken=${formatted})`
                );
                
                if (!response.ok) throw new Error('API error');
                
                const data = await response.json();
                if (data.length === 0) return null;

                const vehicle = data[0];
                
                // Try to get fuel consumption from brandstof endpoint
                let consumption = null;
                let fuelType = 'benzine';
                
                try {
                    const fuelResponse = await fetch(
                        `[opendata.rdw.nl](https://opendata.rdw.nl/resource/8ys7-d773.json?kenteken=${formatted})`
                    );
                    const fuelData = await fuelResponse.json();
                    
                    if (fuelData.length > 0) {
                        const fuel = fuelData[0];
                        fuelType = (fuel.brandstof_omschrijving || 'Benzine').toLowerCase();
                        
                        // RDW provides consumption in different formats
                        if (fuel.brandstofverbruik_gecombineerd) {
                            consumption = parseFloat(fuel.brandstofverbruik_gecombineerd);
                        } else if (fuel.nettomaximumvermogen) {
                            // Estimate based on power if no consumption data
                            const power = parseFloat(fuel.nettomaximumvermogen);
                            consumption = 5 + (power / 50); // rough estimate
                        }
                    }
                } catch (e) {
                    console.log('Could not fetch fuel data');
                }

                // Normalize fuel type
                if (fuelType.includes('diesel')) fuelType = 'diesel';
                else if (fuelType.includes('lpg')) fuelType = 'lpg';
                else if (fuelType.includes('elektr')) fuelType = 'elektrisch';
                else fuelType = 'benzine';

                // Use average consumption if not available
                if (!consumption || consumption <= 0) {
                    consumption = AVG_CONSUMPTION[fuelType] || 7.5;
                }

                return {
                    merk: vehicle.merk || 'Onbekend',
                    model: vehicle.handelsbenaming || '',
                    bouwjaar: vehicle.datum_eerste_toelating ? 
                        vehicle.datum_eerste_toelating.substring(0, 4) : '-',
                    brandstof: fuelType,
                    verbruik: consumption
                };
            } catch (error) {
                console.error('Kenteken lookup error:', error);
                return null;
            }
        }

        // Geocode address to coordinates
        async function geocodeAddress(address) {
            try {
                const response = await fetch(
                    `[nominatim.openstreetmap.org](https://nominatim.openstreetmap.org/search?format=json&q=${encodeURIComponent(address) + ', Netherlands')}&limit=1`,
                    { headers: { 'User-Agent': 'BrandstofkostenBerekenen/1.0' } }
                );
                const data = await response.json();
                
                if (data.length === 0) return null;
                
                return {
                    lat: parseFloat(data[0].lat),
                    lon: parseFloat(data[0].lon)
                };
            } catch (error) {
                console.error('Geocoding error:', error);
                return null;
            }
        }

        // Calculate route using OSRM
        async function calculateRoute(startCoords, endCoords) {
            try {
                const response = await fetch(
                    `[router.project-osrm.org](https://router.project-osrm.org/route/v1/driving/${startCoords.lon},${startCoords.lat};${endCoords.lon},${endCoords.lat}?overview=false)`
                );
                const data = await response.json();
                
                if (data.code !== 'Ok' || !data.routes || data.routes.length === 0) {
                    return null;
                }

                return {
                    distance: data.routes[0].distance / 1000, // km
                    duration: data.routes[0].duration / 60 // minutes
                };
            } catch (error) {
                console.error('Routing error:', error);
                return null;
            }
        }

        // Kenteken input handler
        document.getElementById('kenteken').addEventListener('input', async function(e) {
            displayKenteken(this);
            const kenteken = this.value;
            const infoDiv = document.getElementById('vehicle-info');
            const errorDiv = document.getElementById('kenteken-error');
            
            errorDiv.classList.remove('show');
            
            if (kenteken.length >= 6) {
                vehicleData = await lookupKenteken(kenteken);
                
                if (vehicleData) {
                    document.getElementById('vehicle-name').textContent = 
                        `${vehicleData.merk} ${vehicleData.model}`;
                    document.getElementById('vehicle-fuel').textContent = 
                        vehicleData.brandstof.charAt(0).toUpperCase() + vehicleData.brandstof.slice(1);
                    document.getElementById('vehicle-consumption').textContent = 
                        `${vehicleData.verbruik.toFixed(1)} L/100km`;
                    document.getElementById('vehicle-year').textContent = vehicleData.bouwjaar;
                    
                    infoDiv.classList.add('show');
                    isManualMode = false;
                    document.getElementById('manual-input').classList.remove('show');
                } else if (kenteken.length >= 6) {
                    infoDiv.classList.remove('show');
                    errorDiv.textContent = 'Kenteken niet gevonden. Gebruik handmatige invoer.';
                    errorDiv.classList.add('show');
                }
            } else {
                infoDiv.classList.remove('show');
            }
        });

        function toggleManualInput() {
            const manualDiv = document.getElementById('manual-input');
            isManualMode = !isManualMode;
            manualDiv.classList.toggle('show', isManualMode);
            
            if (isManualMode) {
                document.getElementById('vehicle-info').classList.remove('show');
                vehicleData = null;
            }
        }

        async function calculateCosts() {
            const btn = document.getElementById('calculate-btn');
            const resultsDiv = document.getElementById('results');
            
            // Get vehicle data
            let consumption, fuelType;
            
            if (isManualMode) {
                consumption = parseFloat(document.getElementById('manual-consumption').value);
                fuelType = document.getElementById('manual-fuel').value;
                
                if (!consumption || consumption <= 0) {
                    alert('Voer een geldig verbruik in (L/100km)');
                    return;
                }
            } else if (vehicleData) {
                consumption = vehicleData.verbruik;
                fuelType = vehicleData.brandstof;
            } else {
                alert('Voer eerst een kenteken in of gebruik handmatige invoer');
                return;
            }

            const start = document.getElementById('start').value.trim();
            const destination = document.getElementById('destination').value.trim();
            
            if (!start || !destination) {
                alert('Voer zowel vertrekpunt als bestemming in');
                return;
            }

            // Show loading state
            btn.disabled = true;
            btn.innerHTML = '<span class="loading"></span> Berekenen...';

            try {
                // Geocode addresses
                const startCoords = await geocodeAddress(start);
                const endCoords = await geocodeAddress(destination);

                if (!startCoords || !endCoords) {
                    throw new Error('Kon één of beide adressen niet vinden');
                }

                // Calculate route
                const route = await calculateRoute(startCoords, endCoords);
                
                if (!route) {
                    throw new Error('Kon geen route berekenen');
                }

                // Get fuel price
                const customPrice = parseFloat(document.getElementById('fuel-price').value);
                const fuelPrice = customPrice > 0 ? customPrice : (FUEL_PRICES[fuelType] || FUEL_PRICES.benzine);
                
                // Calculate costs
                const isReturn = document.getElementById('return-trip').value === 'yes';
                const totalDistance = isReturn ? route.distance * 2 : route.distance;
                const totalDuration = isReturn ? route.duration * 2 : route.duration;
                
                const litersNeeded = (totalDistance / 100) * consumption;
                const totalCost = litersNeeded * fuelPrice;
                const costPerKm = totalCost / totalDistance;

                // Display results
                document.getElementById('total-cost').textContent = `€ ${totalCost.toFixed(2)}`;
                document.getElementById('result-distance').textContent = `${totalDistance.toFixed(0)} km`;
                document.getElementById('result-liters').textContent = `${litersNeeded.toFixed(1)} L`;
                document.getElementById('result-duration').textContent = formatDuration(totalDuration);
                document.getElementById('result-price-per-km').textContent = `€ ${costPerKm.toFixed(2)}`;

                // Generate carpool options
                const carpoolDiv = document.getElementById('carpool-options');
                carpoolDiv.innerHTML = '';
                
                for (let people = 1; people <= 5; people++) {
                    const perPerson = totalCost / people;
                    const option = document.createElement('div');
                    option.className = `carpool-option ${people === 1 ? 'active' : ''}`;
                    option.innerHTML = `
                        <div class="carpool-option-people">${'👤'.repeat(Math.min(people, 3))}${people > 3 ? '+' + (people - 3) : ''}</div>
                        <div class="carpool-option-price">€ ${perPerson.toFixed(2)}</div>
                        <div class="carpool-option-label">${people === 1 ? 'alleen' : `${people} personen`}</div>
                    `;
                    option.onclick = () => {
                        document.querySelectorAll('.carpool-option').forEach(o => o.classList.remove('active'));
                        option.classList.add('active');
                    };
                    carpoolDiv.appendChild(option);
                }

                resultsDiv.classList.add('show');
                resultsDiv.scrollIntoView({ behavior: 'smooth', block: 'start' });

            } catch (error) {
                alert(error.message || 'Er ging iets mis. Probeer het opnieuw.');
            } finally {
                btn.disabled = false;
                btn.innerHTML = '<span>🔍</span> Bereken brandstofkosten';
            }
        }

        function formatDuration(minutes) {
            if (minutes < 60) {
                return `${Math.round(minutes)} min`;
            }
            const hours = Math.floor(minutes / 60);
            const mins = Math.round(minutes % 60);
            return `${hours}u ${mins}m`;
        }

        function resetForm() {
            document.getElementById('results').classList.remove('show');
            document.getElementById('kenteken').value = '';
            document.getElementById('start').value = '';
            document.getElementById('destination').value = '';
            document.getElementById('fuel-price').value = '';
            document.getElementById('vehicle-info').classList.remove('show');
            vehicleData = null;
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        // Allow Enter key to trigger calculation
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    calculateCosts();
                }
            });
        });
    </script>
</body>
</html>
