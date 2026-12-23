import PlLaw.Ext

/-! DU/2018/770: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_770
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨35, "DU/2005/1398"⟩, ⟨35, "DU/2004/2702"⟩, ⟨39, "DU/2005/1398"⟩, ⟨43, "DU/1964/296"⟩, ⟨49, "DU/1974/141"⟩, ⟨51, "DU/1964/296"⟩, ⟨76, "DU/2020/2320"⟩, ⟨103, "DU/1964/296"⟩, ⟨105, "DU/1964/296"⟩, ⟨111, "DU/1995/439"⟩, ⟨112, "DU/1995/439"⟩, ⟨118, "DU/1964/296"⟩, ⟨119, "DU/1964/296"⟩, ⟨142, "DU/2018/771"⟩, ⟨143, "DU/2018/771"⟩, ⟨144, "DU/2018/771"⟩, ⟨149, "DU/1964/296"⟩, ⟨155, "DU/2005/1398"⟩, ⟨161, "DU/2018/771"⟩, ⟨167, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨176, "DU/1997/882"⟩, ⟨179, "DU/1997/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_770
