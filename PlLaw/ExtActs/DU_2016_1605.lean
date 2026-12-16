import PlLaw.Ext

/-! DU/2016/1605: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1605
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2006/127" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2015/470" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/724"⟩, ⟨4, "DU/2004/76"⟩, ⟨7, "DU/2004/625"⟩, ⟨71, "DU/2006/127"⟩, ⟨76, "DU/2008/1505"⟩, ⟨84, "DU/2015/470"⟩, ⟨105, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/2004/872"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1605
