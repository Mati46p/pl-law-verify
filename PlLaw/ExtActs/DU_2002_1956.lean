import PlLaw.Ext

/-! DU/2002/1956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1363" => .uchylony
  | "DU/2002/1179" => .obowiazujacy
  | "DU/2002/1384" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/1684" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2002/820" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1994/591"⟩, ⟨10, "DU/1995/439"⟩, ⟨13, "DU/1997/926"⟩, ⟨75, "DU/1991/425"⟩, ⟨102, "DU/2000/1037"⟩, ⟨102, "DU/2001/1117"⟩, ⟨110, "DU/2000/1037"⟩, ⟨131, "DU/2002/1824"⟩, ⟨138, "DU/2000/700"⟩, ⟨138, "DU/2000/958"⟩, ⟨138, "DU/2000/1228"⟩, ⟨138, "DU/2000/1315"⟩, ⟨138, "DU/2001/1150"⟩, ⟨138, "DU/2001/1190"⟩, ⟨138, "DU/2002/253"⟩, ⟨138, "DU/2002/676"⟩, ⟨138, "DU/2002/1179"⟩, ⟨138, "DU/2002/1384"⟩, ⟨138, "DU/2002/1684"⟩, ⟨138, "DU/2002/1922"⟩, ⟨138, "DU/1992/86"⟩, ⟨139, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2000/852"⟩, ⟨9, "DU/2002/694"⟩, ⟨71, "DU/1995/1"⟩, ⟨131, "DU/2001/1300"⟩, ⟨131, "DU/1995/420"⟩, ⟨138, "DU/2000/654"⟩, ⟨138, "DU/2000/1100"⟩, ⟨138, "DU/2001/1363"⟩, ⟨138, "DU/2002/820"⟩, ⟨138, "DU/2002/1672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1956
