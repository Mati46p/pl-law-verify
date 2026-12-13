import PlLaw.Ext

/-! DU/2001/734: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_734
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1993/431" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1996/409" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1119" => .uchylony
  | "DU/1998/787" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/1999/1215" => .obowiazujacy
  | "DU/1999/1281" => .uchylony
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1317" => .uchylony
  | "DU/2000/238" => .obowiazujacy
  | "DU/2000/26" => .obowiazujacy
  | "DU/2000/46" => .uchylony
  | "DU/2000/67" => .obowiazujacy
  | "DU/2000/678" => .obowiazujacy
  | "DU/2000/946" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/988" => .uchylony
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/386" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1998/1118"⟩, ⟨12, "DU/1999/360"⟩, ⟨12, "DU/1999/774"⟩, ⟨12, "DU/1999/801"⟩, ⟨12, "DU/1999/1215"⟩, ⟨12, "DU/2000/26"⟩, ⟨12, "DU/2000/118"⟩, ⟨12, "DU/2000/238"⟩, ⟨12, "DU/2000/678"⟩, ⟨12, "DU/2000/948"⟩, ⟨12, "DU/2001/64"⟩, ⟨14, "DU/1994/3"⟩, ⟨14, "DU/1996/409"⟩, ⟨14, "DU/1997/272"⟩, ⟨14, "DU/1997/926"⟩, ⟨14, "DU/1998/681"⟩, ⟨14, "DU/1984/268"⟩, ⟨118, "DU/2000/1041"⟩, ⟨118, "DU/2001/459"⟩, ⟨118, "DU/2001/574"⟩, ⟨131, "DU/2000/67"⟩, ⟨131, "DU/2000/1041"⟩, ⟨131, "DU/2001/27"⟩, ⟨131, "DU/2001/733"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2001/298"⟩, ⟨14, "DU/1993/431"⟩, ⟨118, "DU/1998/983"⟩, ⟨118, "DU/1998/1119"⟩, ⟨131, "DU/1998/787"⟩, ⟨131, "DU/1998/1119"⟩, ⟨131, "DU/1999/1281"⟩, ⟨131, "DU/2000/46"⟩, ⟨131, "DU/2000/946"⟩, ⟨131, "DU/2000/988"⟩, ⟨131, "DU/2000/1317"⟩, ⟨131, "DU/2001/386"⟩, ⟨131, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_734
