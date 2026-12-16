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
def okRefs : List ExtRef := [⟨0, "DU/2018/2161"⟩, ⟨3, "DU/1994/414"⟩, ⟨117, "DU/2009/1240"⟩, ⟨120, "DU/1993/34"⟩, ⟨131, "DU/1971/114"⟩, ⟨134, "DU/1985/60"⟩, ⟨160, "DU/2003/721"⟩, ⟨194, "DU/1994/414"⟩, ⟨195, "DU/1994/627"⟩, ⟨203, "DU/1996/622"⟩, ⟨212, "DU/1997/602"⟩, ⟨287, "DU/2003/721"⟩, ⟨288, "DU/2009/1240"⟩, ⟨289, "DU/2020/374"⟩, ⟨292, "DU/2009/1240"⟩, ⟨292, "DU/1994/591"⟩, ⟨293, "DU/2009/1240"⟩, ⟨298, "DU/2009/1240"⟩, ⟨317, "DU/1997/926"⟩, ⟨319, "DU/2018/646"⟩, ⟨319, "DU/1960/168"⟩, ⟨364, "DU/1971/114"⟩, ⟨364, "DU/1996/622"⟩, ⟨364, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1768
