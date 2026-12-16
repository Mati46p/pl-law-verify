import PlLaw.Ext

/-! DU/1997/539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1968/63" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1996/722" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1479" => .uchylony
  | "DU/2019/1591" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1700"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/539"⟩, ⟨1, "DU/2022/1700"⟩, ⟨27, "DU/2019/1591"⟩, ⟨27, "DU/2003/1568"⟩, ⟨27, "DU/2017/1086"⟩, ⟨28, "DU/2003/1568"⟩, ⟨33, "DU/2003/1568"⟩, ⟨189, "DU/2003/1568"⟩, ⟨192, "DU/2002/1679"⟩, ⟨196, "DU/1989/155"⟩, ⟨196, "DU/1989/192"⟩, ⟨196, "DU/1990/198"⟩, ⟨196, "DU/1996/722"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1479"⟩, ⟨27, "DU/2022/840"⟩, ⟨192, "DU/2020/2207"⟩, ⟨196, "DU/1968/63"⟩, ⟨196, "DU/1984/129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_539
