import PlLaw.Ext

/-! DU/2007/427: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_427
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1749" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/2019" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2006/1163" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨138, "DU/1960/168"⟩, ⟨143, "DU/1960/168"⟩, ⟨148, "DU/1960/168"⟩, ⟨151, "DU/1960/168"⟩, ⟨153, "DU/2002/1270"⟩, ⟨162, "DU/1964/93"⟩, ⟨270, "DU/2004/1206"⟩, ⟨270, "DU/2006/1658"⟩, ⟨270, "DU/1982/80"⟩, ⟨271, "DU/1991/24"⟩, ⟨272, "DU/1991/444"⟩, ⟨278, "DU/2003/2273"⟩, ⟨279, "DU/2006/1630"⟩, ⟨279, "DU/2003/2255"⟩, ⟨284, "DU/2004/76"⟩, ⟨291, "DU/2006/1658"⟩, ⟨292, "DU/2004/2135"⟩, ⟨295, "DU/2004/2507"⟩, ⟨295, "DU/2006/1832"⟩, ⟨300, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨270, "DU/2003/1749"⟩, ⟨271, "DU/1998/25"⟩, ⟨272, "DU/2005/435"⟩, ⟨275, "DU/2005/2019"⟩, ⟨275, "DU/2001/1229"⟩, ⟨279, "DU/2006/992"⟩, ⟨291, "DU/2006/1163"⟩, ⟨291, "DU/2006/1217"⟩, ⟨291, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_427
