import PlLaw.Ext

/-! DU/2005/2258: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_2258
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1956" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1548" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1108" => .uchylony
  | "DU/2005/1362" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1964/296"⟩, ⟨7, "DU/2005/141"⟩, ⟨7, "DU/2005/728"⟩, ⟨7, "DU/1993/34"⟩, ⟨26, "DU/1997/943"⟩, ⟨27, "DU/2002/1068"⟩, ⟨27, "DU/2004/959"⟩, ⟨27, "DU/2005/565"⟩, ⟨28, "DU/2005/565"⟩, ⟨28, "DU/2002/1360"⟩, ⟨31, "DU/2002/1956"⟩, ⟨42, "DU/2004/2703"⟩, ⟨113, "DU/1974/141"⟩, ⟨119, "DU/2005/141"⟩, ⟨119, "DU/2005/728"⟩, ⟨119, "DU/1993/34"⟩, ⟨124, "DU/2004/2703"⟩, ⟨124, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2004/2531"⟩, ⟨25, "DU/1997/675"⟩, ⟨26, "DU/2003/1548"⟩, ⟨28, "DU/2004/2087"⟩, ⟨32, "DU/2003/1188"⟩, ⟨42, "DU/2004/1800"⟩, ⟨42, "DU/2005/1362"⟩, ⟨93, "DU/2005/1108"⟩, ⟨94, "DU/2005/1362"⟩, ⟨113, "DU/1998/94"⟩, ⟨117, "DU/1999/483"⟩, ⟨119, "DU/2004/2531"⟩, ⟨124, "DU/2003/1188"⟩, ⟨124, "DU/2004/1800"⟩, ⟨124, "DU/2005/1362"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_2258
