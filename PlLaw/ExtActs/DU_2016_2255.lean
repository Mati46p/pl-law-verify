import PlLaw.Ext

/-! DU/2016/2255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨6, "DU/1974/141"⟩, ⟨20, "DU/1985/60"⟩, ⟨25, "DU/1994/163"⟩, ⟨33, "DU/1994/414"⟩, ⟨123, "DU/1994/591"⟩, ⟨130, "DU/1997/740"⟩, ⟨137, "DU/1997/926"⟩, ⟨146, "DU/1998/887"⟩, ⟨149, "DU/1998/930"⟩, ⟨154, "DU/2000/1037"⟩, ⟨169, "DU/2000/1321"⟩, ⟨174, "DU/2001/627"⟩, ⟨182, "DU/2002/1673"⟩, ⟨212, "DU/2006/708"⟩, ⟨215, "DU/2009/1070"⟩, ⟨216, "DU/2001/627"⟩, ⟨223, "DU/2013/888"⟩, ⟨226, "DU/2016/1947"⟩, ⟨227, "DU/2016/1948"⟩, ⟨234, "DU/2016/1947"⟩, ⟨248, "DU/1991/350"⟩, ⟨263, "DU/1964/93"⟩, ⟨263, "DU/1994/414"⟩, ⟨263, "DU/1998/887"⟩, ⟨263, "DU/2000/1037"⟩, ⟨263, "DU/2013/888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨153, "DU/2004/1807"⟩, ⟨185, "DU/2004/1807"⟩, ⟨234, "DU/2004/94"⟩, ⟨263, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2255
