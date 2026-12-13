import PlLaw.Ext

/-! DU/2006/1077: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1077
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2002/556" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2003/1848" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1024" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/651" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2000/1252"⟩, ⟨11, "DU/2005/1024"⟩, ⟨11, "DU/2006/651"⟩, ⟨11, "DU/1982/210"⟩, ⟨13, "DU/2000/1037"⟩, ⟨18, "DU/1994/591"⟩, ⟨33, "DU/1964/296"⟩, ⟨35, "DU/2000/1037"⟩, ⟨89, "DU/1964/296"⟩, ⟨91, "DU/2000/1037"⟩, ⟨99, "DU/1964/296"⟩, ⟨100, "DU/1997/769"⟩, ⟨108, "DU/1964/296"⟩, ⟨112, "DU/2002/556"⟩, ⟨112, "DU/2004/959"⟩, ⟨112, "DU/2005/551"⟩, ⟨150, "DU/1974/141"⟩, ⟨199, "DU/1991/236"⟩, ⟨328, "DU/1964/296"⟩, ⟨337, "DU/1991/234"⟩, ⟨354, "DU/2000/1037"⟩, ⟨382, "DU/2001/1148"⟩, ⟨384, "DU/1997/769"⟩, ⟨389, "DU/2002/556"⟩, ⟨389, "DU/2004/959"⟩, ⟨389, "DU/2005/551"⟩, ⟨390, "DU/2003/844"⟩, ⟨391, "DU/2005/551"⟩, ⟨391, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1996/2"⟩, ⟨11, "DU/2003/1848"⟩, ⟨11, "DU/2004/1001"⟩, ⟨18, "DU/2002/694"⟩, ⟨100, "DU/2001/209"⟩, ⟨150, "DU/1998/94"⟩, ⟨154, "DU/2001/1080"⟩, ⟨337, "DU/2001/854"⟩, ⟨384, "DU/2001/209"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1077
