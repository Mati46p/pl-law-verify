import PlLaw.Ext

/-! DU/2015/1066: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1066
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/636"⟩, ⟨46, "DU/1974/141"⟩, ⟨53, "DU/1999/636"⟩, ⟨57, "DU/1990/179"⟩, ⟨59, "DU/1999/636"⟩, ⟨62, "DU/1990/462"⟩, ⟨64, "DU/1999/636"⟩, ⟨67, "DU/1991/24"⟩, ⟨70, "DU/1991/400"⟩, ⟨72, "DU/1999/636"⟩, ⟨75, "DU/1998/887"⟩, ⟨80, "DU/1999/636"⟩, ⟨83, "DU/2001/1070"⟩, ⟨85, "DU/1999/636"⟩, ⟨89, "DU/2002/676"⟩, ⟨94, "DU/2002/1673"⟩, ⟨99, "DU/1999/636"⟩, ⟨105, "DU/1999/636"⟩, ⟨110, "DU/2013/1650"⟩, ⟨121, "DU/2013/1650"⟩, ⟨124, "DU/2006/708"⟩, ⟨128, "DU/2006/710"⟩, ⟨133, "DU/2006/709"⟩, ⟨134, "DU/2009/1708"⟩, ⟨135, "DU/1999/636"⟩, ⟨137, "DU/2010/523"⟩, ⟨139, "DU/1999/636"⟩, ⟨140, "DU/1999/636"⟩, ⟨143, "DU/2011/657"⟩, ⟨143, "DU/1999/636"⟩, ⟨165, "DU/1998/887"⟩, ⟨171, "DU/1974/141"⟩, ⟨171, "DU/1991/400"⟩, ⟨171, "DU/2002/676"⟩, ⟨171, "DU/2006/710"⟩, ⟨171, "DU/2009/1708"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨51, "DU/1985/138"⟩, ⟨78, "DU/2001/298"⟩, ⟨97, "DU/2002/2052"⟩, ⟨103, "DU/2003/1750"⟩, ⟨109, "DU/2004/1001"⟩, ⟨171, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1066
