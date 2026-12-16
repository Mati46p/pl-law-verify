import PlLaw.Ext

/-! DU/2015/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨35, "DU/1982/19"⟩, ⟨36, "DU/1990/179"⟩, ⟨43, "DU/1990/462"⟩, ⟨49, "DU/1991/24"⟩, ⟨50, "DU/1991/400"⟩, ⟨59, "DU/1994/214"⟩, ⟨60, "DU/1997/1080"⟩, ⟨61, "DU/1998/887"⟩, ⟨64, "DU/1999/636"⟩, ⟨82, "DU/2002/676"⟩, ⟨87, "DU/2003/844"⟩, ⟨96, "DU/2003/2255"⟩, ⟨102, "DU/1974/141"⟩, ⟨106, "DU/2006/710"⟩, ⟨111, "DU/2006/708"⟩, ⟨116, "DU/2006/1121"⟩, ⟨123, "DU/2010/523"⟩, ⟨132, "DU/2010/617"⟩, ⟨132, "DU/1974/141"⟩, ⟨133, "DU/2010/619"⟩, ⟨137, "DU/2010/1700"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/2001/298"⟩, ⟨90, "DU/2003/1750"⟩, ⟨97, "DU/2004/1001"⟩, ⟨100, "DU/2004/1807"⟩, ⟨101, "DU/2005/1365"⟩, ⟨117, "DU/2009/1323"⟩, ⟨134, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1268
