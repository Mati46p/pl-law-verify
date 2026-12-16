import PlLaw.Ext

/-! DU/2019/1726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1203"⟩, ⟨52, "DU/1990/179"⟩, ⟨56, "DU/1990/462"⟩, ⟨63, "DU/1991/350"⟩, ⟨67, "DU/1991/400"⟩, ⟨74, "DU/1994/36"⟩, ⟨75, "DU/1995/433"⟩, ⟨83, "DU/1997/24"⟩, ⟨84, "DU/1998/1117"⟩, ⟨85, "DU/2002/676"⟩, ⟨100, "DU/2004/2135"⟩, ⟨117, "DU/2006/710"⟩, ⟨121, "DU/2018/138"⟩, ⟨125, "DU/2018/730"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨90, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1726
