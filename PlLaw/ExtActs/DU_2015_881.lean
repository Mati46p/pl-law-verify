import PlLaw.Ext

/-! DU/2015/881: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_881
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1263" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/436" => .uchylony
  | "DU/2015/881" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2158" => .uchylony
  | "DU/2019/742" => .uchylony
  | "DU/2020/1041" => .uchylony
  | "DU/2020/1070" => .uchylony
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/110" => .uchylony
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1298" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1486" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/256" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/346" => .uchylony
  | "DU/2020/443" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/797" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/881"⟩, ⟨1, "DU/2020/284"⟩, ⟨25, "DU/2020/284"⟩, ⟨25, "DU/2020/568"⟩, ⟨25, "DU/2020/695"⟩, ⟨25, "DU/2020/1087"⟩, ⟨25, "DU/2020/1517"⟩, ⟨25, "DU/1997/602"⟩, ⟨100, "DU/2020/695"⟩, ⟨100, "DU/2020/1298"⟩, ⟨100, "DU/1960/168"⟩, ⟨110, "DU/2020/568"⟩, ⟨110, "DU/2020/695"⟩, ⟨110, "DU/2020/1517"⟩, ⟨110, "DU/2005/565"⟩, ⟨240, "DU/2020/1486"⟩, ⟨240, "DU/1995/439"⟩, ⟨240, "DU/2010/1228"⟩, ⟨270, "DU/2012/1529"⟩, ⟨288, "DU/2005/565"⟩, ⟨309, "DU/1994/163"⟩, ⟨422, "DU/2005/565"⟩, ⟨444, "DU/1994/163"⟩, ⟨482, "DU/2005/565"⟩, ⟨508, "DU/1994/163"⟩, ⟨618, "DU/2020/875"⟩, ⟨618, "DU/2013/21"⟩, ⟨620, "DU/2020/1378"⟩, ⟨620, "DU/2020/1565"⟩, ⟨620, "DU/2001/627"⟩, ⟨704, "DU/2020/1423"⟩, ⟨704, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2158"⟩, ⟨25, "DU/2020/110"⟩, ⟨100, "DU/2020/256"⟩, ⟨110, "DU/2020/346"⟩, ⟨240, "DU/2020/443"⟩, ⟨240, "DU/2019/742"⟩, ⟨270, "DU/2020/1041"⟩, ⟨309, "DU/2020/1070"⟩, ⟨618, "DU/2020/797"⟩, ⟨620, "DU/2020/1219"⟩, ⟨704, "DU/2020/1325"⟩, ⟨759, "DU/2014/436"⟩, ⟨759, "DU/2004/1263"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_881
