import PlLaw.Ext

/-! DU/2023/641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨87, "DU/1982/19"⟩, ⟨91, "DU/1987/123"⟩, ⟨94, "DU/1990/179"⟩, ⟨99, "DU/1990/462"⟩, ⟨104, "DU/1991/24"⟩, ⟨108, "DU/1991/350"⟩, ⟨109, "DU/1991/400"⟩, ⟨117, "DU/1994/214"⟩, ⟨120, "DU/1997/1080"⟩, ⟨123, "DU/1999/636"⟩, ⟨133, "DU/2003/844"⟩, ⟨139, "DU/2003/1608"⟩, ⟨143, "DU/2010/523"⟩, ⟨157, "DU/2010/1700"⟩, ⟨160, "DU/2016/868"⟩, ⟨164, "DU/2016/1947"⟩, ⟨173, "DU/2018/138"⟩, ⟨179, "DU/2018/729"⟩, ⟨298, "DU/2018/646"⟩, ⟨302, "DU/2022/655"⟩, ⟨344, "DU/2016/1860"⟩, ⟨364, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_641
