import PlLaw.Ext

/-! DU/2003/534: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_534
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1965/102" => .uchylony
  | "DU/1992/40" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/534" => .obowiazujacy
  | "DU/2004/1598" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/328" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2003/534"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2004/1598"⟩, ⟨2, "DU/2006/328"⟩, ⟨3, "DU/2018/1669"⟩, ⟨5, "DU/2004/1598"⟩, ⟨6, "DU/2006/328"⟩, ⟨7, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨2, "DU/2005/1365"⟩, ⟨6, "DU/2005/1365"⟩, ⟨9, "DU/1992/40"⟩, ⟨9, "DU/1965/102"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_534
