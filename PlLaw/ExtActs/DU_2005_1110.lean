import PlLaw.Ext

/-! DU/2005/1110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1231" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1386" => .obowiazujacy
  | "DU/2002/85" => .uchylony
  | "DU/2003/197" => .uchylony
  | "DU/2004/1711" => .uchylony
  | "DU/2004/2128" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2004/964" => .obowiazujacy
  | "DU/2005/115" => .obowiazujacy
  | "DU/2005/264" => .uchylony
  | "DU/2005/398" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1982/230"⟩, ⟨15, "DU/1991/24"⟩, ⟨17, "DU/2004/2772"⟩, ⟨17, "DU/1991/464"⟩, ⟨20, "DU/1995/433"⟩, ⟨21, "DU/2004/2703"⟩, ⟨22, "DU/2004/386"⟩, ⟨23, "DU/1997/776"⟩, ⟨24, "DU/1998/887"⟩, ⟨25, "DU/2000/1158"⟩, ⟨26, "DU/2001/627"⟩, ⟨27, "DU/2001/1198"⟩, ⟨27, "DU/2002/1271"⟩, ⟨27, "DU/2004/2407"⟩, ⟨27, "DU/2005/565"⟩, ⟨28, "DU/2002/1386"⟩, ⟨28, "DU/2004/2703"⟩, ⟨29, "DU/2004/386"⟩, ⟨29, "DU/2004/964"⟩, ⟨29, "DU/2005/115"⟩, ⟨30, "DU/2004/2135"⟩, ⟨30, "DU/2005/788"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/483"⟩, ⟨14, "DU/2002/1231"⟩, ⟨15, "DU/1998/25"⟩, ⟨16, "DU/2004/65"⟩, ⟨16, "DU/1991/442"⟩, ⟨17, "DU/2004/2128"⟩, ⟨18, "DU/2005/264"⟩, ⟨18, "DU/1994/2"⟩, ⟨19, "DU/2002/85"⟩, ⟨19, "DU/1994/1"⟩, ⟨20, "DU/2005/398"⟩, ⟨21, "DU/2004/1711"⟩, ⟨21, "DU/1996/405"⟩, ⟨22, "DU/2003/197"⟩, ⟨22, "DU/1996/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1110
