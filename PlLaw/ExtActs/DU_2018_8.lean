import PlLaw.Ext

/-! DU/2018/8: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_8
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/398" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1170" => .uchylony
  | "DU/2017/1926" => .obowiazujacy
  | "DU/2017/2102" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/826" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1089"⟩, ⟨0, "DU/2017/1926"⟩, ⟨0, "DU/2017/2102"⟩, ⟨0, "DU/2017/2486"⟩, ⟨0, "DU/2015/1844"⟩, ⟨20, "DU/1994/398"⟩, ⟨23, "DU/2015/238"⟩, ⟨23, "DU/2017/1089"⟩, ⟨23, "DU/2017/1199"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1170"⟩, ⟨20, "DU/2017/826"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_8
