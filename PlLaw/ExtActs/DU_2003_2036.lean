import PlLaw.Ext

/-! DU/2003/2036: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2036
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1993/154" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/500" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1515" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/205" => .uchylony
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/87" => .uchylony
  | "DU/2003/1380" => .obowiazujacy
  | "DU/2003/1609" => .obowiazujacy
  | "DU/2003/451" => .obowiazujacy
  | "DU/2003/498" => .obowiazujacy
  | "DU/2003/514" => .uchylony
  | "DU/2003/515" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨197, "DU/2002/1515"⟩, ⟨197, "DU/2003/498"⟩, ⟨197, "DU/1974/117"⟩, ⟨201, "DU/1990/179"⟩, ⟨202, "DU/1990/462"⟩, ⟨210, "DU/1993/154"⟩, ⟨210, "DU/1995/731"⟩, ⟨219, "DU/1996/56"⟩, ⟨220, "DU/2003/844"⟩, ⟨220, "DU/2003/1380"⟩, ⟨220, "DU/2003/1609"⟩, ⟨221, "DU/1997/602"⟩, ⟨228, "DU/1999/1063"⟩, ⟨228, "DU/2003/536"⟩, ⟨230, "DU/2002/676"⟩, ⟨230, "DU/2002/1007"⟩, ⟨235, "DU/2002/1112"⟩, ⟨238, "DU/2003/451"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/205"⟩, ⟨0, "DU/1967/220"⟩, ⟨197, "DU/2002/87"⟩, ⟨201, "DU/2002/58"⟩, ⟨202, "DU/2002/1399"⟩, ⟨213, "DU/2003/514"⟩, ⟨213, "DU/1995/1"⟩, ⟨220, "DU/2002/1761"⟩, ⟨220, "DU/1996/283"⟩, ⟨221, "DU/2003/515"⟩, ⟨227, "DU/1999/500"⟩, ⟨227, "DU/2001/298"⟩, ⟨229, "DU/2001/298"⟩, ⟨230, "DU/2001/679"⟩, ⟨245, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2036
