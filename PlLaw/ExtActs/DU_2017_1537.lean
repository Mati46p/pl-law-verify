import PlLaw.Ext

/-! DU/2017/1537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/648"⟩, ⟨0, "DU/2017/768"⟩, ⟨0, "DU/2017/935"⟩, ⟨0, "DU/2017/1428"⟩, ⟨0, "DU/1997/926"⟩, ⟨3, "DU/2009/1240"⟩, ⟨4, "DU/2016/1948"⟩, ⟨4, "DU/2016/2255"⟩, ⟨4, "DU/2017/379"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/201"⟩, ⟨3, "DU/2016/1870"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1537
