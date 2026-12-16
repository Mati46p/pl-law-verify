import PlLaw.Ext

/-! DU/1997/555: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_555
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1178" => .obowiazujacy
  | "DU/2025/1872" => .obowiazujacy
  | "DU/2025/304" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨88, "DU/1964/59"⟩, ⟨211, "DU/1964/59"⟩, ⟨217, "DU/2015/21"⟩, ⟨218, "DU/2015/21"⟩, ⟨219, "DU/2015/21"⟩, ⟨290, "DU/2011/887"⟩, ⟨291, "DU/2011/887"⟩, ⟨294, "DU/2015/1255"⟩, ⟨299, "DU/1990/462"⟩, ⟨299, "DU/1990/179"⟩, ⟨299, "DU/2022/655"⟩, ⟨300, "DU/2016/904"⟩, ⟨362, "DU/1964/93"⟩, ⟨390, "DU/1971/114"⟩, ⟨446, "DU/1964/296"⟩, ⟨474, "DU/2020/2320"⟩, ⟨477, "DU/2001/1070"⟩, ⟨497, "DU/2020/2320"⟩, ⟨547, "DU/2012/1529"⟩, ⟨550, "DU/2020/2320"⟩, ⟨550, "DU/2012/1529"⟩, ⟨554, "DU/2020/2320"⟩, ⟨556, "DU/2012/1529"⟩, ⟨560, "DU/2012/1529"⟩, ⟨562, "DU/2012/1529"⟩, ⟨566, "DU/2001/1070"⟩, ⟨770, "DU/1997/152"⟩, ⟨770, "DU/2009/417"⟩, ⟨964, "DU/2024/1221"⟩, ⟨968, "DU/2005/1485"⟩, ⟨1065, "DU/1997/553"⟩, ⟨1068, "DU/2024/1221"⟩, ⟨1264, "DU/1997/553"⟩, ⟨1266, "DU/2002/1204"⟩, ⟨1346, "DU/1964/296"⟩, ⟨1350, "DU/2007/850"⟩, ⟨1360, "DU/2002/1661"⟩, ⟨1399, "DU/2015/21"⟩, ⟨1400, "DU/2015/21"⟩, ⟨2477, "DU/1964/93"⟩, ⟨2500, "DU/1964/296"⟩, ⟨3710, "DU/2015/21"⟩, ⟨3864, "DU/1998/1117"⟩, ⟨3867, "DU/1998/1117"⟩, ⟨3973, "DU/2025/304"⟩, ⟨3973, "DU/1982/145"⟩, ⟨3973, "DU/2011/714"⟩, ⟨3975, "DU/2020/2320"⟩, ⟨3981, "DU/2025/1178"⟩, ⟨4030, "DU/2025/1420"⟩, ⟨4032, "DU/2026/187"⟩, ⟨4033, "DU/2025/1872"⟩, ⟨4047, "DU/2025/304"⟩, ⟨4049, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_555
