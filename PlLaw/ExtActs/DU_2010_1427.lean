import PlLaw.Ext

/-! DU/2010/1427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1414" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1362" => .uchylony
  | "DU/2009/420" => .uchylony
  | "DU/2010/1018" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/1407" => .uchylony
  | "DU/2010/275" => .uchylony
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/672" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨81, "DU/2002/1204"⟩, ⟨88, "DU/2005/565"⟩, ⟨139, "DU/2005/565"⟩, ⟨159, "DU/1960/168"⟩, ⟨160, "DU/2005/565"⟩, ⟨303, "DU/2005/565"⟩, ⟨304, "DU/2005/565"⟩, ⟨319, "DU/2005/565"⟩, ⟨372, "DU/2001/1148"⟩, ⟨377, "DU/2010/672"⟩, ⟨377, "DU/2010/1017"⟩, ⟨377, "DU/2010/1018"⟩, ⟨377, "DU/1971/114"⟩, ⟨378, "DU/1997/776"⟩, ⟨379, "DU/2003/592"⟩, ⟨379, "DU/2008/1112"⟩, ⟨379, "DU/2010/725"⟩, ⟨380, "DU/2004/593"⟩, ⟨381, "DU/2008/1414"⟩, ⟨384, "DU/2009/1241"⟩, ⟨385, "DU/2010/530"⟩, ⟨385, "DU/2010/1228"⟩, ⟨403, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨159, "DU/2000/1071"⟩, ⟨372, "DU/2008/848"⟩, ⟨374, "DU/2004/2416"⟩, ⟨374, "DU/1967/220"⟩, ⟨377, "DU/2010/275"⟩, ⟨378, "DU/2010/1407"⟩, ⟨380, "DU/2009/1362"⟩, ⟨384, "DU/2009/420"⟩, ⟨408, "DU/2006/993"⟩, ⟨408, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1427
