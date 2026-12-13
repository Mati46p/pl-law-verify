import PlLaw.Ext

/-! DU/2015/2180: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2180
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2014/700" => .uchylony
  | "DU/2015/1651" => .uchylony
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/1936" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/460" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2015/349"⟩, ⟨5, "DU/1982/80"⟩, ⟨7, "DU/2015/349"⟩, ⟨12, "DU/1985/60"⟩, ⟨69, "DU/2015/1688"⟩, ⟨69, "DU/2015/1936"⟩, ⟨69, "DU/2004/880"⟩, ⟨97, "DU/1982/80"⟩, ⟨116, "DU/1982/80"⟩, ⟨131, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2014/700"⟩, ⟨12, "DU/2015/460"⟩, ⟨69, "DU/2015/1651"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2180
