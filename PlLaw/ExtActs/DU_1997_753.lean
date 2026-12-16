import PlLaw.Ext

/-! DU/1997/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/166" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/526" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2009/1240"⟩, ⟨16, "DU/2009/1240"⟩, ⟨26, "DU/2001/1070"⟩, ⟨35, "DU/2001/1070"⟩, ⟨77, "DU/2001/1070"⟩, ⟨184, "DU/1997/555"⟩, ⟨212, "DU/2005/1538"⟩, ⟨221, "DU/2010/1228"⟩, ⟨222, "DU/2001/1198"⟩, ⟨226, "DU/2001/1070"⟩, ⟨239, "DU/2022/655"⟩, ⟨247, "DU/2001/1070"⟩, ⟨278, "DU/1994/36"⟩, ⟨294, "DU/2001/1070"⟩, ⟨294, "DU/2018/5"⟩, ⟨433, "DU/1998/1125"⟩, ⟨437, "DU/2022/655"⟩, ⟨468, "DU/2025/526"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨464, "DU/1972/166"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_753
