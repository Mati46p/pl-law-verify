import PlLaw.Ext

/-! DU/1995/702: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_702
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2004/535"⟩, ⟨12, "DU/2004/535"⟩, ⟨17, "DU/2018/646"⟩, ⟨19, "DU/2018/646"⟩, ⟨37, "DU/2004/535"⟩, ⟨39, "DU/2004/535"⟩, ⟨44, "DU/2004/535"⟩, ⟨45, "DU/1997/926"⟩, ⟨47, "DU/1995/439"⟩, ⟨47, "DU/1998/887"⟩, ⟨48, "DU/2018/647"⟩, ⟨55, "DU/2004/535"⟩, ⟨91, "DU/1997/926"⟩, ⟨92, "DU/1997/926"⟩, ⟨95, "DU/2018/1629"⟩, ⟨99, "DU/2018/646"⟩, ⟨112, "DU/1997/926"⟩, ⟨139, "DU/1991/350"⟩, ⟨146, "DU/2000/1037"⟩, ⟨148, "DU/2018/1629"⟩, ⟨160, "DU/2005/565"⟩, ⟨171, "DU/1995/439"⟩, ⟨172, "DU/1995/439"⟩, ⟨173, "DU/1998/887"⟩, ⟨175, "DU/2010/1427"⟩, ⟨177, "DU/2002/1204"⟩, ⟨177, "DU/2005/565"⟩, ⟨194, "DU/2018/771"⟩, ⟨203, "DU/1997/926"⟩, ⟨204, "DU/2006/1119"⟩, ⟨205, "DU/2023/1234"⟩, ⟨207, "DU/1995/439"⟩, ⟨214, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_702
