import PlLaw.Ext

/-! DU/2015/1348: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1348
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2003/1152"⟩, ⟨8, "DU/1997/934"⟩, ⟨8, "DU/2004/1207"⟩, ⟨8, "DU/2004/1205"⟩, ⟨8, "DU/2008/1507"⟩, ⟨8, "DU/2018/2215"⟩, ⟨9, "DU/2023/1285"⟩, ⟨10, "DU/2017/2486"⟩, ⟨10, "DU/2015/1844"⟩, ⟨11, "DU/2023/1843"⟩, ⟨12, "DU/2023/1843"⟩, ⟨13, "DU/2025/146"⟩, ⟨19, "DU/2011/1175"⟩, ⟨20, "DU/1997/939"⟩, ⟨21, "DU/2004/1546"⟩, ⟨22, "DU/2012/855"⟩, ⟨23, "DU/2005/1538"⟩, ⟨24, "DU/2015/1844"⟩, ⟨25, "DU/1997/934"⟩, ⟨26, "DU/2011/715"⟩, ⟨28, "DU/2017/819"⟩, ⟨29, "DU/2011/715"⟩, ⟨30, "DU/2015/1844"⟩, ⟨32, "DU/2023/1285"⟩, ⟨38, "DU/2011/1175"⟩, ⟨44, "DU/2012/1529"⟩, ⟨45, "DU/2020/2320"⟩, ⟨60, "DU/2020/2320"⟩, ⟨108, "DU/2011/1175"⟩, ⟨113, "DU/2024/731"⟩, ⟨114, "DU/2010/44"⟩, ⟨130, "DU/2008/1505"⟩, ⟨150, "DU/2011/715"⟩, ⟨156, "DU/2012/1529"⟩, ⟨163, "DU/1997/926"⟩, ⟨204, "DU/2018/1668"⟩, ⟨213, "DU/2017/2486"⟩, ⟨234, "DU/2010/44"⟩, ⟨236, "DU/2015/1513"⟩, ⟨241, "DU/1964/296"⟩, ⟨244, "DU/1993/211"⟩, ⟨259, "DU/1993/211"⟩, ⟨272, "DU/2016/1823"⟩, ⟨273, "DU/2016/1823"⟩, ⟨284, "DU/2016/1823"⟩, ⟨304, "DU/2012/1529"⟩, ⟨304, "DU/2002/1204"⟩, ⟨308, "DU/1964/296"⟩, ⟨317, "DU/2009/1240"⟩, ⟨321, "DU/2006/1119"⟩, ⟨321, "DU/1997/939"⟩, ⟨322, "DU/2007/331"⟩, ⟨323, "DU/2017/1089"⟩, ⟨347, "DU/2009/1240"⟩, ⟨373, "DU/2016/2259"⟩, ⟨399, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1348
