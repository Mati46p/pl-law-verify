import PlLaw.Ext

/-! DU/2004/1203: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1203
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/405" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1591" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1383" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/368" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/2036" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2003/577" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/959" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/433"⟩, ⟨61, "DU/1966/151"⟩, ⟨63, "DU/1990/95"⟩, ⟨64, "DU/1991/350"⟩, ⟨67, "DU/1992/86"⟩, ⟨69, "DU/2000/959"⟩, ⟨70, "DU/2003/577"⟩, ⟨71, "DU/2001/733"⟩, ⟨71, "DU/2002/1383"⟩, ⟨71, "DU/2003/1069"⟩, ⟨72, "DU/2001/1353"⟩, ⟨73, "DU/2002/2055"⟩, ⟨74, "DU/2004/623"⟩, ⟨77, "DU/2003/873"⟩, ⟨77, "DU/2004/593"⟩, ⟨81, "DU/2003/2036"⟩, ⟨94, "DU/1960/168"⟩, ⟨118, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/368"⟩, ⟨61, "DU/2002/968"⟩, ⟨62, "DU/2002/205"⟩, ⟨62, "DU/1967/220"⟩, ⟨63, "DU/2001/1591"⟩, ⟨64, "DU/2000/176"⟩, ⟨67, "DU/2000/654"⟩, ⟨68, "DU/1996/405"⟩, ⟨70, "DU/2003/1505"⟩, ⟨70, "DU/2003/959"⟩, ⟨71, "DU/2002/984"⟩, ⟨74, "DU/2003/424"⟩, ⟨78, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1203
