import PlLaw.Ext

/-! DU/2019/1358: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1358
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2018/1509" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/865" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1925"⟩, ⟨0, "DU/2018/2243"⟩, ⟨44, "DU/1991/350"⟩, ⟨45, "DU/2019/1018"⟩, ⟨45, "DU/2019/1309"⟩, ⟨45, "DU/1992/86"⟩, ⟨46, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨44, "DU/2018/1509"⟩, ⟨45, "DU/2019/865"⟩, ⟨46, "DU/2018/2187"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1358
