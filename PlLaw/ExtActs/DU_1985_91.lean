import PlLaw.Ext

/-! DU/1985/91: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_91
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/357" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/2021/1718"⟩, ⟨75, "DU/2021/1718"⟩, ⟨112, "DU/2017/1566"⟩, ⟨117, "DU/1991/464"⟩, ⟨180, "DU/1984/268"⟩, ⟨186, "DU/1964/93"⟩, ⟨345, "DU/2001/43"⟩, ⟨362, "DU/1982/214"⟩, ⟨369, "DU/2019/125"⟩, ⟨403, "DU/2013/628"⟩, ⟨404, "DU/2013/628"⟩, ⟨405, "DU/2013/628"⟩, ⟨430, "DU/2019/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨511, "DU/1932/357"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_91
