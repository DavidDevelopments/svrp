Config = {}

-- Licenses that may open the panel, in addition to anyone with the command ace.
Config.Licenses = {
    'license:4f280bc749a15f310812e225345fdb6e134d4ec5',
    'license:933703d24e57f007cf5b6757ca38131ec8339f5c'
}

-- Only languages that exist in both qb-core and ox_lib, so a restart actually switches both.
Config.Languages = {
    { id = 'en', label = 'English' },
    { id = 'es', label = 'Español' },
    { id = 'fr', label = 'Français' },
    { id = 'de', label = 'Deutsch' },
    { id = 'pt', label = 'Português' },
    { id = 'pt-br', label = 'Português (Brasil)' },
    { id = 'it', label = 'Italiano' },
    { id = 'nl', label = 'Nederlands' },
    { id = 'pl', label = 'Polski' },
    { id = 'ru', label = 'Русский' },
    { id = 'tr', label = 'Türkçe' },
    { id = 'ar', label = 'العربية' },
    { id = 'zh-cn', label = '中文 (简体)' },
    { id = 'zh-tw', label = '中文 (繁體)' },
    { id = 'ja', label = '日本語' },
    { id = 'th', label = 'ไทย' },
    { id = 'id', label = 'Bahasa Indonesia' },
    { id = 'sv', label = 'Svenska' },
    { id = 'da', label = 'Dansk' },
    { id = 'no', label = 'Norsk' },
    { id = 'fi', label = 'Suomi' },
    { id = 'cs', label = 'Čeština' },
    { id = 'hu', label = 'Magyar' },
    { id = 'ro', label = 'Română' },
    { id = 'el', label = 'Ελληνικά' },
    { id = 'he', label = 'עברית' },
    { id = 'sl', label = 'Slovenščina' },
    { id = 'et', label = 'Eesti' },
}

Config.Currencies = {
    { id = 'USD', symbol = '$', locale = 'en-US', label = 'US Dollar' },
    { id = 'EUR', symbol = '€', locale = 'de-DE', label = 'Euro' },
    { id = 'GBP', symbol = '£', locale = 'en-GB', label = 'British Pound' },
    { id = 'CAD', symbol = 'CA$', locale = 'en-CA', label = 'Canadian Dollar' },
    { id = 'AUD', symbol = 'A$', locale = 'en-AU', label = 'Australian Dollar' },
    { id = 'JPY', symbol = '¥', locale = 'ja-JP', label = 'Japanese Yen' },
    { id = 'CNY', symbol = '¥', locale = 'zh-CN', label = 'Chinese Yuan' },
    { id = 'KRW', symbol = '₩', locale = 'ko-KR', label = 'Korean Won' },
    { id = 'INR', symbol = '₹', locale = 'en-IN', label = 'Indian Rupee' },
    { id = 'BRL', symbol = 'R$', locale = 'pt-BR', label = 'Brazilian Real' },
    { id = 'MXN', symbol = 'MX$', locale = 'es-MX', label = 'Mexican Peso' },
    { id = 'RUB', symbol = '₽', locale = 'ru-RU', label = 'Russian Ruble' },
    { id = 'TRY', symbol = '₺', locale = 'tr-TR', label = 'Turkish Lira' },
    { id = 'CHF', symbol = 'CHF', locale = 'de-CH', label = 'Swiss Franc' },
    { id = 'SEK', symbol = 'kr', locale = 'sv-SE', label = 'Swedish Krona' },
    { id = 'PLN', symbol = 'zł', locale = 'pl-PL', label = 'Polish Złoty' },
    { id = 'SAR', symbol = '﷼', locale = 'ar-SA', label = 'Saudi Riyal' },
    { id = 'AED', symbol = 'د.إ', locale = 'ar-AE', label = 'UAE Dirham' },
    { id = 'MAD', symbol = 'DH', locale = 'ar-MA', label = 'Moroccan Dirham' },
}

Config.Defaults = {
    language = 'en',
    currency = 'USD',
    serverName = 'SOCIAL V INSPIRED BY NP V',
    accent = '00F8B9',
    secondary = '3FE5FC',
}
