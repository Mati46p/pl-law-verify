import PlLaw.Ext

/-! DU/2020/1709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2017/718" => .obowiazujacy
  | "DU/2018/2267" => .uchylony
  | "DU/2018/431" => .obowiazujacy
  | "DU/2019/2181" => .uchylony
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/252" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/53" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/65" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/718"⟩, ⟨36, "DU/2020/284"⟩, ⟨36, "DU/2020/875"⟩, ⟨36, "DU/1996/561"⟩, ⟨41, "DU/2020/284"⟩, ⟨41, "DU/2020/471"⟩, ⟨41, "DU/2020/782"⟩, ⟨41, "DU/1997/741"⟩, ⟨49, "DU/2018/431"⟩, ⟨49, "DU/2020/252"⟩, ⟨49, "DU/2020/568"⟩, ⟨49, "DU/2020/1222"⟩, ⟨49, "DU/2020/1578"⟩, ⟨49, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2267"⟩, ⟨36, "DU/2019/2181"⟩, ⟨41, "DU/2020/65"⟩, ⟨49, "DU/2020/53"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1709
