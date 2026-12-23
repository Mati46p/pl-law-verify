import PlLaw.Ext

/-! DU/2022/684: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_684
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2003/789"⟩, ⟨6, "DU/1974/141"⟩, ⟨7, "DU/1974/141"⟩, ⟨11, "DU/2003/789"⟩, ⟨14, "DU/2003/789"⟩, ⟨15, "DU/2003/789"⟩, ⟨16, "DU/2003/789"⟩, ⟨27, "DU/2022/583"⟩, ⟨37, "DU/2009/1240"⟩, ⟨94, "DU/2001/1371"⟩, ⟨100, "DU/2021/1997"⟩, ⟨101, "DU/2001/1371"⟩, ⟨103, "DU/2001/1371"⟩, ⟨105, "DU/2001/1371"⟩, ⟨107, "DU/2011/151"⟩, ⟨109, "DU/2011/151"⟩, ⟨110, "DU/1997/602"⟩, ⟨112, "DU/2011/1368"⟩, ⟨119, "DU/2011/1368"⟩, ⟨123, "DU/2022/583"⟩, ⟨125, "DU/2001/1371"⟩, ⟨126, "DU/2001/1371"⟩, ⟨129, "DU/2013/1650"⟩, ⟨130, "DU/2013/1650"⟩, ⟨142, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨120, "DU/2004/1800"⟩, ⟨121, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_684
