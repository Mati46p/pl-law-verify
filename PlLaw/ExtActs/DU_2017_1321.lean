import PlLaw.Ext

/-! DU/2017/1321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2014/616" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/214"⟩, ⟨35, "DU/1990/179"⟩, ⟨36, "DU/1990/462"⟩, ⟨40, "DU/1991/400"⟩, ⟨46, "DU/1994/36"⟩, ⟨47, "DU/1997/934"⟩, ⟨48, "DU/1998/887"⟩, ⟨60, "DU/1998/1118"⟩, ⟨66, "DU/2002/676"⟩, ⟨70, "DU/2002/1673"⟩, ⟨74, "DU/2003/2255"⟩, ⟨76, "DU/2004/2135"⟩, ⟨80, "DU/2006/710"⟩, ⟨84, "DU/2006/708"⟩, ⟨85, "DU/2010/523"⟩, ⟨88, "DU/2014/616"⟩, ⟨102, "DU/2016/1947"⟩, ⟨123, "DU/1994/214"⟩, ⟨124, "DU/2016/1947"⟩, ⟨124, "DU/1994/214"⟩, ⟨136, "DU/2016/1948"⟩, ⟨145, "DU/1998/887"⟩, ⟨146, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/2001/298"⟩, ⟨75, "DU/2004/1001"⟩, ⟨79, "DU/2005/1365"⟩, ⟨124, "DU/1999/802"⟩, ⟨124, "DU/2009/1323"⟩, ⟨134, "DU/1999/802"⟩, ⟨137, "DU/1999/802"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1321
