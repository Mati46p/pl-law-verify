import PlLaw.Ext

/-! DU/1992/86: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_86
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1972/338" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/191" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1986/225" => .uchylony
  | "DU/1987/77" => .uchylony
  | "DU/1988/1" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/176" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1989/45" => .uchylony
  | "DU/1989/53" => .uchylony
  | "DU/1990/126" => .obowiazujacy
  | "DU/1990/175" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/216" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/287" => .obowiazujacy
  | "DU/1991/30" => .uchylony
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/472" => .uchylony
  | "DU/1991/475" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/494" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨182, "DU/1989/443"⟩, ⟨185, "DU/1984/268"⟩, ⟨185, "DU/1989/192"⟩, ⟨185, "DU/1989/443"⟩, ⟨185, "DU/1990/198"⟩, ⟨185, "DU/1991/475"⟩, ⟨188, "DU/1989/192"⟩, ⟨188, "DU/1989/443"⟩, ⟨188, "DU/1990/126"⟩, ⟨188, "DU/1991/350"⟩, ⟨194, "DU/1984/268"⟩, ⟨194, "DU/1989/192"⟩, ⟨194, "DU/1989/443"⟩, ⟨194, "DU/1990/198"⟩, ⟨194, "DU/1991/24"⟩, ⟨194, "DU/1991/350"⟩, ⟨194, "DU/1991/494"⟩, ⟨225, "DU/1989/443"⟩, ⟨239, "DU/1991/31"⟩, ⟨239, "DU/1991/444"⟩, ⟨247, "DU/1991/350"⟩, ⟨299, "DU/1991/400"⟩, ⟨309, "DU/1991/350"⟩, ⟨309, "DU/1991/444"⟩, ⟨310, "DU/1989/443"⟩, ⟨319, "DU/1989/154"⟩, ⟨319, "DU/1990/321"⟩, ⟨319, "DU/1991/425"⟩, ⟨319, "DU/1991/459"⟩, ⟨320, "DU/1989/155"⟩, ⟨320, "DU/1990/321"⟩, ⟨320, "DU/1991/425"⟩, ⟨321, "DU/1990/36"⟩, ⟨321, "DU/1990/74"⟩, ⟨321, "DU/1990/175"⟩, ⟨321, "DU/1990/198"⟩, ⟨321, "DU/1991/373"⟩, ⟨322, "DU/1991/350"⟩, ⟨323, "DU/1991/350"⟩, ⟨324, "DU/1991/287"⟩, ⟨324, "DU/1991/425"⟩, ⟨325, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨182, "DU/1983/191"⟩, ⟨182, "DU/1985/50"⟩, ⟨182, "DU/1989/12"⟩, ⟨182, "DU/1991/30"⟩, ⟨182, "DU/1991/155"⟩, ⟨182, "DU/1972/338"⟩, ⟨185, "DU/1980/111"⟩, ⟨185, "DU/1982/289"⟩, ⟨185, "DU/1985/50"⟩, ⟨185, "DU/1988/325"⟩, ⟨185, "DU/1989/23"⟩, ⟨185, "DU/1989/176"⟩, ⟨185, "DU/1991/442"⟩, ⟨188, "DU/1987/77"⟩, ⟨188, "DU/1989/12"⟩, ⟨188, "DU/1991/30"⟩, ⟨188, "DU/1982/55"⟩, ⟨194, "DU/1986/225"⟩, ⟨194, "DU/1988/1"⟩, ⟨194, "DU/1989/45"⟩, ⟨194, "DU/1989/53"⟩, ⟨225, "DU/1989/23"⟩, ⟨247, "DU/1991/442"⟩, ⟨309, "DU/1991/216"⟩, ⟨309, "DU/1989/12"⟩, ⟨319, "DU/1990/297"⟩, ⟨319, "DU/1990/504"⟩, ⟨320, "DU/1990/297"⟩, ⟨320, "DU/1990/504"⟩, ⟨322, "DU/1991/201"⟩, ⟨322, "DU/1991/472"⟩, ⟨323, "DU/1991/253"⟩, ⟨323, "DU/1991/480"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_86
