import PlLaw.Ext

/-! DU/2001/1800: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1800
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/247" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1993/249" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/494" => .uchylony
  | "DU/1996/495" => .uchylony
  | "DU/1996/56" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/95" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/852" => .uchylony
  | "DU/2001/1067" => .uchylony
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/492"⟩, ⟨50, "DU/1997/943"⟩, ⟨78, "DU/1981/101"⟩, ⟨79, "DU/1990/179"⟩, ⟨80, "DU/1991/464"⟩, ⟨86, "DU/1992/428"⟩, ⟨122, "DU/1994/414"⟩, ⟨128, "DU/1995/59"⟩, ⟨129, "DU/1995/433"⟩, ⟨146, "DU/1995/654"⟩, ⟨154, "DU/1996/56"⟩, ⟨195, "DU/1996/622"⟩, ⟨196, "DU/1997/348"⟩, ⟨219, "DU/1997/741"⟩, ⟨220, "DU/1997/776"⟩, ⟨221, "DU/1997/938"⟩, ⟨256, "DU/2001/18"⟩, ⟨263, "DU/2001/636"⟩, ⟨276, "DU/2001/1189"⟩, ⟨277, "DU/2001/1353"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨67, "DU/1967/220"⟩, ⟨70, "DU/1970/134"⟩, ⟨77, "DU/1981/23"⟩, ⟨90, "DU/1993/247"⟩, ⟨99, "DU/1993/248"⟩, ⟨100, "DU/1993/249"⟩, ⟨106, "DU/1994/96"⟩, ⟨114, "DU/1994/344"⟩, ⟨157, "DU/1996/283"⟩, ⟨160, "DU/1996/405"⟩, ⟨185, "DU/1996/494"⟩, ⟨205, "DU/1997/591"⟩, ⟨211, "DU/1997/754"⟩, ⟨222, "DU/1998/1121"⟩, ⟨223, "DU/1999/483"⟩, ⟨238, "DU/1999/95"⟩, ⟨241, "DU/2000/550"⟩, ⟨244, "DU/2000/852"⟩, ⟨262, "DU/2000/1319"⟩, ⟨272, "DU/2001/1067"⟩, ⟨275, "DU/2001/1080"⟩, ⟨295, "DU/1996/495"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1800
