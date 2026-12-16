import PlLaw.Ext

/-! DU/2001/1051: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1051
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1051" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2180" => .obowiazujacy
  | "DU/2017/2205" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1051"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2003/1068"⟩, ⟨2, "DU/2017/1566"⟩, ⟨4, "DU/2003/1068"⟩, ⟨5, "DU/2017/1566"⟩, ⟨7, "DU/2017/1566"⟩, ⟨7, "DU/2017/2180"⟩, ⟨7, "DU/2018/650"⟩, ⟨7, "DU/2018/710"⟩, ⟨8, "DU/2018/317"⟩, ⟨8, "DU/1991/131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨8, "DU/2017/2205"⟩, ⟨10, "DU/2005/1947"⟩, ⟨10, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1051
