import PlLaw.Ext

/-! DU/1994/324: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_324
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/316" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1952/172" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1964/59" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1965" => .uchylony
  | "DU/2010/673" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2014/851" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/1994/324"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/1997/557"⟩, ⟨1, "DU/1997/1083"⟩, ⟨2, "DU/1998/375"⟩, ⟨3, "DU/1998/668"⟩, ⟨4, "DU/2010/673"⟩, ⟨5, "DU/2011/654"⟩, ⟨6, "DU/2014/498"⟩, ⟨8, "DU/1997/557"⟩, ⟨8, "DU/1997/1083"⟩, ⟨9, "DU/1998/375"⟩, ⟨10, "DU/1998/668"⟩, ⟨11, "DU/2010/673"⟩, ⟨12, "DU/2011/654"⟩, ⟨13, "DU/2014/498"⟩, ⟨46, "DU/1964/59"⟩, ⟨64, "DU/1989/155"⟩, ⟨73, "DU/1992/86"⟩, ⟨98, "DU/1950/87"⟩, ⟨98, "DU/1950/111"⟩, ⟨100, "DU/1945/279"⟩, ⟨106, "DU/1990/191"⟩, ⟨111, "DU/1989/155"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨64, "DU/2005/1965"⟩, ⟨73, "DU/2014/851"⟩, ⟨91, "DU/1952/172"⟩, ⟨91, "DU/1957/3"⟩, ⟨98, "DU/1969/95"⟩, ⟨101, "DU/1991/127"⟩, ⟨101, "DU/1985/99"⟩, ⟨119, "DU/1947/316"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_324
