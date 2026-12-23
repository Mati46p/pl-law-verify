import PlLaw.Ext

/-! DU/2016/1579: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1579
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2003/535"⟩, ⟨45, "DU/2018/1560"⟩, ⟨46, "DU/2018/1560"⟩, ⟨61, "DU/2003/535"⟩, ⟨74, "DU/2002/1270"⟩, ⟨152, "DU/2005/565"⟩, ⟨168, "DU/2018/1560"⟩, ⟨175, "DU/2005/565"⟩, ⟨182, "DU/2005/565"⟩, ⟨185, "DU/2005/565"⟩, ⟨242, "DU/2005/565"⟩, ⟨252, "DU/2003/535"⟩, ⟨284, "DU/2005/565"⟩, ⟨292, "DU/2003/535"⟩, ⟨301, "DU/2018/1560"⟩, ⟨304, "DU/2005/565"⟩, ⟨311, "DU/2018/1560"⟩, ⟨315, "DU/2005/565"⟩, ⟨334, "DU/2005/565"⟩, ⟨348, "DU/2020/2320"⟩, ⟨350, "DU/2020/2320"⟩, ⟨363, "DU/2002/1270"⟩, ⟨393, "DU/2018/646"⟩, ⟨418, "DU/2002/1270"⟩, ⟨427, "DU/2002/1270"⟩, ⟨447, "DU/2018/646"⟩, ⟨484, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨566, "DU/2001/1450"⟩, ⟨568, "DU/2001/1450"⟩, ⟨571, "DU/2001/1450"⟩, ⟨572, "DU/2001/1450"⟩, ⟨573, "DU/2001/1450"⟩, ⟨574, "DU/2001/1450"⟩, ⟨583, "DU/2001/1450"⟩, ⟨584, "DU/2001/1450"⟩, ⟨586, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1579
