import PlLaw.Ext

/-! DU/2017/2102: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2102
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1170" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/196" => .uchylony
  | "DU/2017/724" => .obowiazujacy
  | "DU/2017/791" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/724"⟩, ⟨0, "DU/2017/791"⟩, ⟨0, "DU/2017/819"⟩, ⟨0, "DU/2017/1089"⟩, ⟨0, "DU/2006/1119"⟩, ⟨3, "DU/2017/1089"⟩, ⟨3, "DU/2017/1926"⟩, ⟨3, "DU/2015/1844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/196"⟩, ⟨3, "DU/2017/1170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2102
