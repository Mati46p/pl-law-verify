import PlLaw.Ext

/-! DU/2002/1184: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1184
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1965/102" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/40" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/55" => .uchylony
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/678" => .obowiazujacy
  | "DU/1997/688" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2001/1129" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1383" => .obowiazujacy
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/925" => .uchylony
  | "DU/2002/33" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/2001/1802"⟩, ⟨47, "DU/1992/254"⟩, ⟨47, "DU/1994/3"⟩, ⟨47, "DU/1994/163"⟩, ⟨47, "DU/1994/591"⟩, ⟨47, "DU/1996/110"⟩, ⟨47, "DU/1997/661"⟩, ⟨47, "DU/1997/770"⟩, ⟨47, "DU/1997/943"⟩, ⟨47, "DU/1998/668"⟩, ⟨47, "DU/1998/1115"⟩, ⟨47, "DU/2000/1268"⟩, ⟨47, "DU/2000/1314"⟩, ⟨47, "DU/2001/924"⟩, ⟨47, "DU/2001/1129"⟩, ⟨47, "DU/2001/1383"⟩, ⟨47, "DU/2002/33"⟩, ⟨50, "DU/1997/741"⟩, ⟨50, "DU/1997/770"⟩, ⟨50, "DU/1998/668"⟩, ⟨50, "DU/2002/676"⟩, ⟨51, "DU/1997/678"⟩, ⟨51, "DU/1997/753"⟩, ⟨51, "DU/1997/770"⟩, ⟨51, "DU/1998/1117"⟩, ⟨51, "DU/1999/7"⟩, ⟨51, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨26, "DU/2001/804"⟩, ⟨26, "DU/2001/925"⟩, ⟨47, "DU/1990/385"⟩, ⟨47, "DU/1992/314"⟩, ⟨47, "DU/1994/509"⟩, ⟨47, "DU/1996/34"⟩, ⟨47, "DU/1997/153"⟩, ⟨47, "DU/1997/590"⟩, ⟨47, "DU/1998/310"⟩, ⟨47, "DU/2001/1193"⟩, ⟨50, "DU/1992/40"⟩, ⟨50, "DU/1996/44"⟩, ⟨50, "DU/1997/590"⟩, ⟨50, "DU/1997/688"⟩, ⟨50, "DU/1965/102"⟩, ⟨51, "DU/1997/55"⟩, ⟨51, "DU/1997/688"⟩, ⟨51, "DU/1997/944"⟩, ⟨51, "DU/2001/925"⟩, ⟨51, "DU/1970/134"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1184
