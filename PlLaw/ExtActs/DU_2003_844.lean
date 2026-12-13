import PlLaw.Ext

/-! DU/2003/844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/357" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/1146" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/1399" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1761" => .uchylony
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/205" => .uchylony
  | "DU/2002/2055" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/980" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1974/141"⟩, ⟨26, "DU/1974/141"⟩, ⟨27, "DU/1974/141"⟩, ⟨28, "DU/1974/141"⟩, ⟨29, "DU/1974/141"⟩, ⟨31, "DU/1974/141"⟩, ⟨37, "DU/1974/141"⟩, ⟨42, "DU/1974/141"⟩, ⟨48, "DU/1974/141"⟩, ⟨57, "DU/1974/141"⟩, ⟨58, "DU/1974/141"⟩, ⟨61, "DU/1974/141"⟩, ⟨63, "DU/1982/19"⟩, ⟨64, "DU/2002/1146"⟩, ⟨64, "DU/2002/1679"⟩, ⟨65, "DU/1990/179"⟩, ⟨66, "DU/1990/462"⟩, ⟨67, "DU/1991/350"⟩, ⟨70, "DU/2002/2055"⟩, ⟨70, "DU/2003/535"⟩, ⟨70, "DU/1996/561"⟩, ⟨71, "DU/1997/776"⟩, ⟨74, "DU/2001/1196"⟩, ⟨74, "DU/2003/495"⟩, ⟨75, "DU/2002/676"⟩, ⟨76, "DU/2002/1800"⟩, ⟨81, "DU/2002/1146"⟩, ⟨81, "DU/2002/1679"⟩, ⟨81, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨62, "DU/2002/205"⟩, ⟨62, "DU/1967/220"⟩, ⟨63, "DU/1997/357"⟩, ⟨64, "DU/2002/980"⟩, ⟨64, "DU/1990/19"⟩, ⟨65, "DU/2002/58"⟩, ⟨66, "DU/2002/1399"⟩, ⟨67, "DU/2000/176"⟩, ⟨68, "DU/2003/514"⟩, ⟨68, "DU/1995/1"⟩, ⟨69, "DU/2002/1761"⟩, ⟨69, "DU/1996/283"⟩, ⟨70, "DU/2002/1397"⟩, ⟨72, "DU/1998/1112"⟩, ⟨73, "DU/2001/298"⟩, ⟨81, "DU/2002/980"⟩, ⟨81, "DU/1990/19"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_844
