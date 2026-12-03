Phrases = {
    en = { cancel = 'CANCEL', progress = 'PROGRESS...' },
    es = { cancel = 'CANCELAR', progress = 'PROGRESO...' },
    fr = { cancel = 'ANNULER', progress = 'PROGRESSION...' },
    de = { cancel = 'ABBRECHEN', progress = 'FORTSCHRITT...' },
    pt = { cancel = 'CANCELAR', progress = 'PROGRESSO...' },
    ['pt-br'] = { cancel = 'CANCELAR', progress = 'PROGRESSO...' },
    it = { cancel = 'ANNULLA', progress = 'PROGRESSO...' },
    nl = { cancel = 'ANNULEREN', progress = 'VOORTGANG...' },
    pl = { cancel = 'ANULUJ', progress = 'POSTĘP...' },
    ru = { cancel = 'ОТМЕНА', progress = 'ПРОГРЕСС...' },
    tr = { cancel = 'İPTAL', progress = 'İLERLEME...' },
    ar = { cancel = 'إلغاء', progress = 'تقدم...' },
    ['zh-cn'] = { cancel = '取消', progress = '进度...' },
    ['zh-tw'] = { cancel = '取消', progress = '進度...' },
    ja = { cancel = 'キャンセル', progress = '進行中...' },
    th = { cancel = 'ยกเลิก', progress = 'กำลังดำเนินการ...' },
    id = { cancel = 'BATAL', progress = 'PROGRES...' },
    sv = { cancel = 'AVBRYT', progress = 'FÖRLOPP...' },
    da = { cancel = 'ANNULLER', progress = 'FREMGANG...' },
    no = { cancel = 'AVBRYT', progress = 'FREMGANG...' },
    fi = { cancel = 'PERUUTA', progress = 'EDISTYMINEN...' },
    cs = { cancel = 'ZRUŠIT', progress = 'PRŮBĚH...' },
    hu = { cancel = 'MÉGSE', progress = 'FOLYAMAT...' },
    ro = { cancel = 'ANULEAZĂ', progress = 'PROGRES...' },
    el = { cancel = 'ΑΚΥΡΩΣΗ', progress = 'ΠΡΟΟΔΟΣ...' },
    he = { cancel = 'ביטול', progress = 'התקדמות...' },
    sl = { cancel = 'PREKLIČI', progress = 'NAPREDEK...' },
    et = { cancel = 'TÜHISTA', progress = 'EDENEMINE...' },
}

function Phrase(key)
    local lang = GetConvar('adminconfig:language', 'en')
    local pack = Phrases[lang] or Phrases.en
    return pack[key] or Phrases.en[key] or key
end
