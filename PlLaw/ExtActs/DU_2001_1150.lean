import PlLaw.Ext

/-! DU/2001/1150: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1150
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/2000/1100" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1324" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/764" => .uchylony
  | "DU/2001/784" => .uchylony
  | "DU/2001/858" => .uchylony
  | "DU/2001/92" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/968" => .obowiazujacy
  | "DU/2001/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/703"⟩, ⟨0, "DU/2000/816"⟩, ⟨0, "DU/2000/1104"⟩, ⟨0, "DU/2000/1228"⟩, ⟨0, "DU/2000/1324"⟩, ⟨0, "DU/2001/27"⟩, ⟨0, "DU/2001/64"⟩, ⟨0, "DU/2001/539"⟩, ⟨0, "DU/2001/961"⟩, ⟨0, "DU/2001/968"⟩, ⟨0, "DU/2001/1117"⟩, ⟨0, "DU/1991/350"⟩, ⟨17, "DU/2000/700"⟩, ⟨17, "DU/2000/958"⟩, ⟨17, "DU/2000/1228"⟩, ⟨17, "DU/2000/1315"⟩, ⟨17, "DU/1992/86"⟩, ⟨38, "DU/1993/127"⟩, ⟨38, "DU/1995/702"⟩, ⟨38, "DU/1997/776"⟩, ⟨38, "DU/1997/926"⟩, ⟨38, "DU/1997/943"⟩, ⟨38, "DU/1998/905"⟩, ⟨38, "DU/2001/459"⟩, ⟨38, "DU/2001/639"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/176"⟩, ⟨0, "DU/2000/270"⟩, ⟨0, "DU/2001/764"⟩, ⟨0, "DU/2001/784"⟩, ⟨17, "DU/2000/654"⟩, ⟨17, "DU/2000/1100"⟩, ⟨38, "DU/1993/50"⟩, ⟨38, "DU/1993/599"⟩, ⟨38, "DU/1994/670"⟩, ⟨38, "DU/1995/231"⟩, ⟨38, "DU/1996/640"⟩, ⟨38, "DU/1997/722"⟩, ⟨38, "DU/1997/1104"⟩, ⟨38, "DU/1998/1076"⟩, ⟨38, "DU/1999/499"⟩, ⟨38, "DU/1999/596"⟩, ⟨38, "DU/1999/1100"⟩, ⟨38, "DU/2000/805"⟩, ⟨38, "DU/2000/1107"⟩, ⟨38, "DU/2001/92"⟩, ⟨38, "DU/2001/580"⟩, ⟨38, "DU/2001/858"⟩, ⟨38, "DU/2001/995"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1150
