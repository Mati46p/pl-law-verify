import PlLaw.Ext

/-! DU/2025/179: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_179
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2024/1721" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1112"⟩, ⟨100, "DU/1990/179"⟩, ⟨101, "DU/1990/462"⟩, ⟨102, "DU/1991/444"⟩, ⟨103, "DU/1996/491"⟩, ⟨103, "DU/2013/628"⟩, ⟨104, "DU/1997/740"⟩, ⟨105, "DU/2013/628"⟩, ⟨107, "DU/1999/930"⟩, ⟨107, "DU/2024/1721"⟩, ⟨108, "DU/2001/1353"⟩, ⟨111, "DU/2002/676"⟩, ⟨114, "DU/2006/709"⟩, ⟨121, "DU/2006/708"⟩, ⟨122, "DU/2006/1829"⟩, ⟨136, "DU/2016/2259"⟩, ⟨144, "DU/2010/523"⟩, ⟨145, "DU/2013/628"⟩, ⟨149, "DU/2002/1112"⟩, ⟨156, "DU/2016/542"⟩, ⟨161, "DU/2016/1947"⟩, ⟨162, "DU/2018/138"⟩, ⟨163, "DU/2018/729"⟩, ⟨164, "DU/2020/374"⟩, ⟨202, "DU/2025/179"⟩, ⟨215, "DU/1990/179"⟩, ⟨215, "DU/1997/740"⟩, ⟨215, "DU/2002/676"⟩, ⟨215, "DU/2006/708"⟩, ⟨215, "DU/2013/628"⟩, ⟨215, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_179
