import PlLaw.Ext

/-! DU/2019/1018: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1018
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/1509" => .uchylony
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2386" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/63" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/865" => .uchylony
  | "DU/2019/875" => .obowiazujacy
  | "DU/2019/900" => .uchylony
  | "DU/2019/924" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨13, "DU/1991/350"⟩, ⟨18, "DU/1992/86"⟩, ⟨23, "DU/2019/730"⟩, ⟨23, "DU/1995/702"⟩, ⟨32, "DU/2019/924"⟩, ⟨32, "DU/1997/926"⟩, ⟨35, "DU/2018/2243"⟩, ⟨35, "DU/2019/326"⟩, ⟨35, "DU/2019/730"⟩, ⟨35, "DU/2019/875"⟩, ⟨35, "DU/2012/855"⟩, ⟨38, "DU/2018/2243"⟩, ⟨38, "DU/2018/2354"⟩, ⟨38, "DU/2019/326"⟩, ⟨38, "DU/2019/730"⟩, ⟨38, "DU/2019/875"⟩, ⟨38, "DU/2019/924"⟩, ⟨38, "DU/2019/1018"⟩, ⟨38, "DU/1997/939"⟩, ⟨38, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2174"⟩, ⟨13, "DU/2018/1509"⟩, ⟨18, "DU/2019/865"⟩, ⟨23, "DU/2019/63"⟩, ⟨32, "DU/2019/900"⟩, ⟨35, "DU/2018/2386"⟩, ⟨38, "DU/2018/2187"⟩, ⟨38, "DU/2019/900"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1018
