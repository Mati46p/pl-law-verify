import PlLaw.Ext

/-! DU/2006/1200: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1200
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/293" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | "DU/2024/1946" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2018/646"⟩, ⟨20, "DU/2001/25"⟩, ⟨23, "DU/2006/1199"⟩, ⟨24, "DU/2006/1199"⟩, ⟨34, "DU/2006/1199"⟩, ⟨35, "DU/2015/478"⟩, ⟨39, "DU/1997/602"⟩, ⟨40, "DU/1997/602"⟩, ⟨49, "DU/2016/542"⟩, ⟨53, "DU/2006/1199"⟩, ⟨55, "DU/2006/1199"⟩, ⟨56, "DU/2006/1199"⟩, ⟨57, "DU/2001/43"⟩, ⟨61, "DU/2009/11"⟩, ⟨121, "DU/2001/627"⟩, ⟨164, "DU/2004/622"⟩, ⟨217, "DU/2001/25"⟩, ⟨218, "DU/2018/1668"⟩, ⟨222, "DU/2009/11"⟩, ⟨223, "DU/2009/11"⟩, ⟨274, "DU/2001/25"⟩, ⟨275, "DU/2001/25"⟩, ⟨289, "DU/2018/646"⟩, ⟨297, "DU/1997/348"⟩, ⟨403, "DU/2006/1200"⟩, ⟨407, "DU/2002/1204"⟩, ⟨479, "DU/2018/646"⟩, ⟨601, "DU/2025/303"⟩, ⟨601, "DU/2024/1946"⟩, ⟨604, "DU/2024/1940"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨594, "DU/2004/293"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1200
