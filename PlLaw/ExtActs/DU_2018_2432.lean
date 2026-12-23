import PlLaw.Ext

/-! DU/2018/2432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2017/1778" => .uchylony
  | "DU/2017/1832" => .uchylony
  | "DU/2017/2161" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1010" => .obowiazujacy
  | "DU/2018/1265" => .uchylony
  | "DU/2018/1314" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/1387" => .obowiazujacy
  | "DU/2018/1499" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2193" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2383" => .obowiazujacy
  | "DU/2018/554" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/652" => .uchylony
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨4, "DU/2018/1356"⟩, ⟨4, "DU/2018/1499"⟩, ⟨4, "DU/2018/1629"⟩, ⟨4, "DU/2018/2192"⟩, ⟨4, "DU/2018/2193"⟩, ⟨4, "DU/1966/151"⟩, ⟨7, "DU/1974/141"⟩, ⟨10, "DU/2018/1010"⟩, ⟨10, "DU/2018/1387"⟩, ⟨10, "DU/1997/557"⟩, ⟨11, "DU/1998/887"⟩, ⟨18, "DU/2018/650"⟩, ⟨18, "DU/2018/1000"⟩, ⟨18, "DU/2018/1544"⟩, ⟨18, "DU/2018/1669"⟩, ⟨18, "DU/2018/2354"⟩, ⟨18, "DU/2007/1378"⟩, ⟨23, "DU/2017/2161"⟩, ⟨23, "DU/2018/1544"⟩, ⟨23, "DU/2018/1669"⟩, ⟨23, "DU/2018/2383"⟩, ⟨23, "DU/2014/1863"⟩, ⟨24, "DU/2018/2245"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1360"⟩, ⟨4, "DU/2018/1314"⟩, ⟨7, "DU/2018/917"⟩, ⟨10, "DU/2018/652"⟩, ⟨11, "DU/2017/1778"⟩, ⟨15, "DU/2018/1265"⟩, ⟨15, "DU/2004/1001"⟩, ⟨18, "DU/2018/554"⟩, ⟨23, "DU/2017/1832"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2432
