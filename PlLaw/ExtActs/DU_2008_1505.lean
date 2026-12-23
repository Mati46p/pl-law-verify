import PlLaw.Ext

/-! DU/2008/1505: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1505
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2006/1592"⟩, ⟨45, "DU/1974/141"⟩, ⟨92, "DU/2009/1240"⟩, ⟨98, "DU/2025/1661"⟩, ⟨196, "DU/2019/2019"⟩, ⟨197, "DU/2016/2259"⟩, ⟨219, "DU/2022/655"⟩, ⟨280, "DU/2016/1579"⟩, ⟨312, "DU/1982/214"⟩, ⟨424, "DU/1974/141"⟩, ⟨471, "DU/2006/1592"⟩, ⟨575, "DU/2006/1592"⟩, ⟨585, "DU/2006/1592"⟩, ⟨593, "DU/2006/1592"⟩, ⟨596, "DU/1974/141"⟩, ⟨623, "DU/1974/141"⟩, ⟨661, "DU/1982/19"⟩, ⟨788, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨913, "DU/2001/1403"⟩, ⟨914, "DU/2001/1403"⟩, ⟨966, "DU/2006/1217"⟩, ⟨967, "DU/2006/1218"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1505
