import PlLaw.Ext

/-! DU/2001/924: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_924
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/386" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/310" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/924" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/254"⟩, ⟨0, "DU/1994/3"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/591"⟩, ⟨0, "DU/1996/110"⟩, ⟨0, "DU/1997/661"⟩, ⟨0, "DU/1997/770"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1115"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2000/1314"⟩, ⟨37, "DU/1998/668"⟩, ⟨37, "DU/2000/1268"⟩, ⟨37, "DU/2000/1314"⟩, ⟨64, "DU/1998/1118"⟩, ⟨64, "DU/1999/360"⟩, ⟨64, "DU/1999/774"⟩, ⟨64, "DU/1999/801"⟩, ⟨64, "DU/1999/1215"⟩, ⟨64, "DU/2000/26"⟩, ⟨64, "DU/2000/118"⟩, ⟨64, "DU/2000/238"⟩, ⟨64, "DU/2000/678"⟩, ⟨64, "DU/2000/948"⟩, ⟨64, "DU/2001/64"⟩, ⟨65, "DU/1999/1255"⟩, ⟨65, "DU/2000/239"⟩, ⟨66, "DU/2000/306"⟩, ⟨67, "DU/2000/1314"⟩, ⟨67, "DU/1964/296"⟩, ⟨71, "DU/1997/272"⟩, ⟨71, "DU/2000/1268"⟩, ⟨81, "DU/1999/1255"⟩, ⟨81, "DU/2000/239"⟩, ⟨81, "DU/2001/924"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/385"⟩, ⟨0, "DU/1991/450"⟩, ⟨0, "DU/1992/314"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1996/34"⟩, ⟨0, "DU/1997/153"⟩, ⟨0, "DU/1997/590"⟩, ⟨0, "DU/1998/310"⟩, ⟨37, "DU/1997/590"⟩, ⟨64, "DU/2001/298"⟩, ⟨71, "DU/1990/386"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_924
