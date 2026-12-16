import PlLaw.Ext

/-! DU/1996/722: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_722
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1968/63" => .uchylony
  | "DU/1984/129" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1996/722" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/438" => .uchylony
  | "DU/2017/1481" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/961" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/722"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2008/1056"⟩, ⟨2, "DU/2012/1529"⟩, ⟨3, "DU/2017/961"⟩, ⟨5, "DU/2008/1056"⟩, ⟨6, "DU/2012/1529"⟩, ⟨7, "DU/2017/961"⟩, ⟨41, "DU/2017/961"⟩, ⟨41, "DU/2005/1111"⟩, ⟨42, "DU/2018/106"⟩, ⟨42, "DU/2018/138"⟩, ⟨42, "DU/2012/1529"⟩, ⟨44, "DU/2005/1111"⟩, ⟨46, "DU/1989/155"⟩, ⟨46, "DU/1989/192"⟩, ⟨46, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨41, "DU/2016/438"⟩, ⟨42, "DU/2017/1481"⟩, ⟨46, "DU/1968/63"⟩, ⟨46, "DU/1984/129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_722
