import PlLaw.Ext

/-! DU/1995/792: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_792
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/21" => .uchylony
  | "DU/1991/330" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2025/393" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2016/2259"⟩, ⟨22, "DU/2015/1844"⟩, ⟨23, "DU/1993/34"⟩, ⟨24, "DU/2018/1089"⟩, ⟨25, "DU/2021/1551"⟩, ⟨25, "DU/2011/789"⟩, ⟨28, "DU/1997/943"⟩, ⟨29, "DU/1996/561"⟩, ⟨29, "DU/2016/2260"⟩, ⟨31, "DU/1997/939"⟩, ⟨33, "DU/2025/393"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/1989/21"⟩, ⟨26, "DU/1991/330"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_792
