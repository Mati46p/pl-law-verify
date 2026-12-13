import PlLaw.Ext

/-! DU/2003/594: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_594
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1948/410" => .uchylony
  | "DU/1948/411" => .uchylony
  | "DU/1951/240" => .uchylony
  | "DU/1951/241" => .uchylony
  | "DU/1951/279" => .uchylony
  | "DU/1957/136" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/167" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1689" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/1923" => .obowiazujacy
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/2058" => .obowiazujacy
  | "DU/2002/2074" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/820" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2003/525" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1924/477"⟩, ⟨2, "DU/2002/1070"⟩, ⟨2, "DU/2002/1178"⟩, ⟨2, "DU/2002/1208"⟩, ⟨2, "DU/2002/1271"⟩, ⟨2, "DU/2002/2074"⟩, ⟨2, "DU/2003/535"⟩, ⟨2, "DU/2003/594"⟩, ⟨2, "DU/1997/939"⟩, ⟨10, "DU/1997/939"⟩, ⟨14, "DU/1997/939"⟩, ⟨18, "DU/1949/256"⟩, ⟨61, "DU/1997/939"⟩, ⟨73, "DU/2001/27"⟩, ⟨73, "DU/2001/167"⟩, ⟨73, "DU/2001/1800"⟩, ⟨73, "DU/2002/253"⟩, ⟨73, "DU/2002/1271"⟩, ⟨73, "DU/2002/1824"⟩, ⟨73, "DU/2002/2058"⟩, ⟨73, "DU/1995/654"⟩, ⟨74, "DU/1997/938"⟩, ⟨74, "DU/2000/648"⟩, ⟨74, "DU/2000/718"⟩, ⟨74, "DU/2000/1252"⟩, ⟨74, "DU/2001/64"⟩, ⟨74, "DU/2001/1189"⟩, ⟨74, "DU/2001/1784"⟩, ⟨74, "DU/2002/1070"⟩, ⟨74, "DU/2002/1178"⟩, ⟨75, "DU/2002/1070"⟩, ⟨75, "DU/2002/1178"⟩, ⟨75, "DU/2002/1208"⟩, ⟨75, "DU/2002/1271"⟩, ⟨75, "DU/2002/2074"⟩, ⟨75, "DU/1997/939"⟩, ⟨96, "DU/2002/253"⟩, ⟨96, "DU/2002/1689"⟩, ⟨96, "DU/2002/1923"⟩, ⟨96, "DU/2002/2055"⟩, ⟨102, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2002/665"⟩, ⟨2, "DU/2002/1385"⟩, ⟨2, "DU/2003/424"⟩, ⟨18, "DU/1948/410"⟩, ⟨18, "DU/1951/240"⟩, ⟨19, "DU/1948/411"⟩, ⟨19, "DU/1951/241"⟩, ⟨20, "DU/1951/279"⟩, ⟨20, "DU/1957/136"⟩, ⟨73, "DU/2000/1070"⟩, ⟨74, "DU/1998/1063"⟩, ⟨75, "DU/2002/665"⟩, ⟨75, "DU/2002/1385"⟩, ⟨75, "DU/2003/424"⟩, ⟨75, "DU/2003/525"⟩, ⟨81, "DU/2003/148"⟩, ⟨81, "DU/2003/391"⟩, ⟨81, "DU/1998/1014"⟩, ⟨96, "DU/2002/820"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_594
