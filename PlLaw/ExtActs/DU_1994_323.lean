import PlLaw.Ext

/-! DU/1994/323: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_323
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/613" => .uchylony
  | "DU/1945/271" => .uchylony
  | "DU/1945/279" => .obowiazujacy
  | "DU/1947/272" => .uchylony
  | "DU/1950/87" => .obowiazujacy
  | "DU/1952/172" => .uchylony
  | "DU/1957/3" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1990/541" => .obowiazujacy
  | "DU/1991/151" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/20" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/180" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/285" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1989/155"⟩, ⟨11, "DU/1990/321"⟩, ⟨11, "DU/1991/425"⟩, ⟨11, "DU/1993/34"⟩, ⟨42, "DU/1989/155"⟩, ⟨42, "DU/1990/321"⟩, ⟨42, "DU/1991/425"⟩, ⟨42, "DU/1993/34"⟩, ⟨106, "DU/1993/646"⟩, ⟨106, "DU/1994/163"⟩, ⟨106, "DU/1992/86"⟩, ⟨139, "DU/1950/87"⟩, ⟨139, "DU/1950/111"⟩, ⟨141, "DU/1945/279"⟩, ⟨151, "DU/1990/191"⟩, ⟨151, "DU/1990/253"⟩, ⟨151, "DU/1990/541"⟩, ⟨151, "DU/1991/151"⟩, ⟨151, "DU/1992/20"⟩, ⟨151, "DU/1993/180"⟩, ⟨151, "DU/1994/3"⟩, ⟨151, "DU/1994/285"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/1990/297"⟩, ⟨11, "DU/1990/504"⟩, ⟨42, "DU/1990/297"⟩, ⟨42, "DU/1990/504"⟩, ⟨106, "DU/1993/482"⟩, ⟨106, "DU/1994/2"⟩, ⟨130, "DU/1936/613"⟩, ⟨130, "DU/1945/271"⟩, ⟨130, "DU/1947/272"⟩, ⟨132, "DU/1952/172"⟩, ⟨132, "DU/1957/3"⟩, ⟨139, "DU/1969/95"⟩, ⟨176, "DU/1936/613"⟩, ⟨176, "DU/1945/271"⟩, ⟨176, "DU/1947/272"⟩, ⟨177, "DU/1947/272"⟩, ⟨177, "DU/1985/99"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_323
