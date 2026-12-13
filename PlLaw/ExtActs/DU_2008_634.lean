import PlLaw.Ext

/-! DU/2008/634: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_634
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2005/264" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/68" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2007/1702" => .uchylony
  | "DU/2007/1734" => .obowiazujacy
  | "DU/2007/217" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2007/666" => .obowiazujacy
  | "DU/2008/262" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2008/411" => .obowiazujacy
  | "DU/2008/416" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/2004/1206"⟩, ⟨58, "DU/1960/168"⟩, ⟨64, "DU/2001/1198"⟩, ⟨110, "DU/2004/386"⟩, ⟨138, "DU/2008/411"⟩, ⟨138, "DU/2008/416"⟩, ⟨138, "DU/1991/24"⟩, ⟨139, "DU/1998/1118"⟩, ⟨172, "DU/1997/926"⟩, ⟨177, "DU/1964/296"⟩, ⟨185, "DU/1964/296"⟩, ⟨192, "DU/1964/93"⟩, ⟨194, "DU/2005/1539"⟩, ⟨194, "DU/2006/1119"⟩, ⟨194, "DU/2007/1734"⟩, ⟨195, "DU/1997/939"⟩, ⟨197, "DU/2000/983"⟩, ⟨198, "DU/2004/76"⟩, ⟨200, "DU/2007/666"⟩, ⟨200, "DU/2008/262"⟩, ⟨201, "DU/2007/427"⟩, ⟨211, "DU/1964/296"⟩, ⟨214, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨33, "DU/2005/68"⟩, ⟨110, "DU/2007/1702"⟩, ⟨138, "DU/2008/291"⟩, ⟨139, "DU/2004/353"⟩, ⟨172, "DU/2005/60"⟩, ⟨195, "DU/2002/665"⟩, ⟨199, "DU/2006/1217"⟩, ⟨200, "DU/2007/217"⟩, ⟨206, "DU/2005/2104"⟩, ⟨218, "DU/2005/264"⟩, ⟨218, "DU/1994/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_634
