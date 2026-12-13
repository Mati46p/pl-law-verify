import PlLaw.Ext

/-! DU/2016/141: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_141
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2004/897" => .obowiazujacy
  | "DU/2005/604" => .obowiazujacy
  | "DU/2013/50" => .uchylony
  | "DU/2014/1539" => .uchylony
  | "DU/2015/1172" => .uchylony
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2015/470" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2010/990"⟩, ⟨10, "DU/2004/897"⟩, ⟨11, "DU/2005/604"⟩, ⟨51, "DU/2015/266"⟩, ⟨51, "DU/2015/470"⟩, ⟨51, "DU/2004/625"⟩, ⟨59, "DU/1960/168"⟩, ⟨61, "DU/2015/1893"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2013/50"⟩, ⟨51, "DU/2014/1539"⟩, ⟨61, "DU/2015/1172"⟩, ⟨61, "DU/2004/872"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_141
