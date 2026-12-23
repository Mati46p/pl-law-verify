import PlLaw.Ext

/-! DU/2015/1926: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1926
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/211" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1433" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/646"⟩, ⟨6, "DU/2018/649"⟩, ⟨19, "DU/2013/455"⟩, ⟨21, "DU/2013/455"⟩, ⟨22, "DU/2013/455"⟩, ⟨25, "DU/2004/535"⟩, ⟨28, "DU/2013/455"⟩, ⟨29, "DU/2013/455"⟩, ⟨34, "DU/2014/827"⟩, ⟨118, "DU/1993/211"⟩, ⟨188, "DU/1993/211"⟩, ⟨189, "DU/2008/1227"⟩, ⟨225, "DU/2011/322"⟩, ⟨237, "DU/2011/654"⟩, ⟨238, "DU/2011/654"⟩, ⟨321, "DU/2014/827"⟩, ⟨322, "DU/2001/1148"⟩, ⟨338, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨373, "DU/2002/1433"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1926
