import PlLaw.Ext

/-! DU/2015/1224: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1224
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨68, "DU/1974/141"⟩, ⟨69, "DU/1982/124"⟩, ⟨72, "DU/1982/145"⟩, ⟨84, "DU/1991/91"⟩, ⟨85, "DU/1994/593"⟩, ⟨86, "DU/1995/702"⟩, ⟨87, "DU/1996/350"⟩, ⟨88, "DU/1996/475"⟩, ⟨92, "DU/2000/718"⟩, ⟨93, "DU/2001/509"⟩, ⟨94, "DU/2002/676"⟩, ⟨95, "DU/2002/1269"⟩, ⟨108, "DU/2002/1270"⟩, ⟨110, "DU/2006/709"⟩, ⟨111, "DU/2006/708"⟩, ⟨112, "DU/2009/157"⟩, ⟨122, "DU/2010/1228"⟩, ⟨123, "DU/2011/714"⟩, ⟨151, "DU/1982/145"⟩, ⟨151, "DU/1996/350"⟩, ⟨151, "DU/2000/718"⟩, ⟨151, "DU/2002/1269"⟩, ⟨151, "DU/2006/709"⟩, ⟨151, "DU/2011/714"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/1967/220"⟩, ⟨77, "DU/1985/138"⟩, ⟨91, "DU/1997/882"⟩, ⟨109, "DU/2005/1417"⟩, ⟨151, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1224
