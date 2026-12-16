import PlLaw.Ext

/-! DU/1993/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1956/61" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1993/78" => .obowiazujacy
  | "DU/1996/646" => .obowiazujacy
  | "DU/1997/1040" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/175" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2268" => .uchylony
  | "DU/2021/2270" => .uchylony
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/1993/78"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1995/334"⟩, ⟨2, "DU/1996/646"⟩, ⟨3, "DU/1997/943"⟩, ⟨3, "DU/1998/1122"⟩, ⟨4, "DU/1997/1040"⟩, ⟨5, "DU/1999/32"⟩, ⟨6, "DU/2001/1792"⟩, ⟨7, "DU/2021/175"⟩, ⟨8, "DU/2021/2052"⟩, ⟨10, "DU/1993/78"⟩, ⟨11, "DU/1995/334"⟩, ⟨12, "DU/1996/646"⟩, ⟨13, "DU/1997/943"⟩, ⟨13, "DU/1998/1122"⟩, ⟨14, "DU/1999/32"⟩, ⟨15, "DU/2001/1792"⟩, ⟨16, "DU/2021/2052"⟩, ⟨21, "DU/2022/1"⟩, ⟨21, "DU/2022/66"⟩, ⟨21, "DU/2022/1079"⟩, ⟨21, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨21, "DU/2021/2268"⟩, ⟨21, "DU/2021/2270"⟩, ⟨55, "DU/1956/61"⟩, ⟨55, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_78
