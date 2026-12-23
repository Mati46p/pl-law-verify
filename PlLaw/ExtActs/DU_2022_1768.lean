import PlLaw.Ext

/-! DU/2022/1768: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1768
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2161"⟩, ⟨127, "DU/1971/114"⟩, ⟨130, "DU/1985/60"⟩, ⟨189, "DU/1994/414"⟩, ⟨190, "DU/1994/627"⟩, ⟨198, "DU/1996/622"⟩, ⟨207, "DU/1997/602"⟩, ⟨282, "DU/2003/721"⟩, ⟨283, "DU/2009/1240"⟩, ⟨284, "DU/2020/374"⟩, ⟨287, "DU/2009/1240"⟩, ⟨287, "DU/1994/591"⟩, ⟨288, "DU/2009/1240"⟩, ⟨293, "DU/2009/1240"⟩, ⟨301, "DU/1993/34"⟩, ⟨311, "DU/1997/926"⟩, ⟨313, "DU/2018/646"⟩, ⟨313, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1768
