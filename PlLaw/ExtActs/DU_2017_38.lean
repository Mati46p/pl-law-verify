import PlLaw.Ext

/-! DU/2017/38: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_38
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨27, "DU/1991/24"⟩, ⟨37, "DU/1994/214"⟩, ⟨38, "DU/1996/350"⟩, ⟨39, "DU/1997/934"⟩, ⟨40, "DU/1998/887"⟩, ⟨52, "DU/2001/1070"⟩, ⟨62, "DU/2004/593"⟩, ⟨66, "DU/2004/1252"⟩, ⟨69, "DU/2008/1507"⟩, ⟨77, "DU/2008/1656"⟩, ⟨78, "DU/2009/800"⟩, ⟨79, "DU/2012/637"⟩, ⟨80, "DU/2016/177"⟩, ⟨103, "DU/1982/19"⟩, ⟨112, "DU/1997/934"⟩, ⟨126, "DU/1974/141"⟩, ⟨128, "DU/1974/141"⟩, ⟨129, "DU/1974/141"⟩, ⟨134, "DU/1991/24"⟩, ⟨134, "DU/1996/350"⟩, ⟨134, "DU/2001/1070"⟩, ⟨134, "DU/2009/800"⟩, ⟨134, "DU/2016/177"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨59, "DU/2002/2052"⟩, ⟨65, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_38
