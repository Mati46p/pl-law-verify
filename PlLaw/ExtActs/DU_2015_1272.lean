import PlLaw.Ext

/-! DU/2015/1272: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1272
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/2005/1538"⟩, ⟨57, "DU/1997/44"⟩, ⟨71, "DU/2005/1539"⟩, ⟨110, "DU/2012/1529"⟩, ⟨132, "DU/1960/168"⟩, ⟨141, "DU/2000/1037"⟩, ⟨142, "DU/1997/769"⟩, ⟨159, "DU/2018/646"⟩, ⟨159, "DU/2010/618"⟩, ⟨159, "DU/2019/534"⟩, ⟨181, "DU/2005/1538"⟩, ⟨191, "DU/2005/1539"⟩, ⟨193, "DU/2007/590"⟩, ⟨214, "DU/1997/44"⟩, ⟨247, "DU/2005/1539"⟩, ⟨302, "DU/2000/1037"⟩, ⟨303, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1272
