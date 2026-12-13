import PlLaw.Ext

/-! DU/1994/419: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_419
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1983/176" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1990/175" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/88" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/373" => .obowiazujacy
  | "DU/1991/403" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/496" => .obowiazujacy
  | "DU/1992/406" => .obowiazujacy
  | "DU/1992/74" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/182" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/294" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/210"⟩, ⟨0, "DU/1987/181"⟩, ⟨0, "DU/1990/36"⟩, ⟨0, "DU/1990/87"⟩, ⟨0, "DU/1991/373"⟩, ⟨0, "DU/1991/496"⟩, ⟨0, "DU/1992/85"⟩, ⟨190, "DU/1993/646"⟩, ⟨190, "DU/1994/163"⟩, ⟨190, "DU/1991/350"⟩, ⟨193, "DU/1991/373"⟩, ⟨193, "DU/1992/74"⟩, ⟨193, "DU/1992/406"⟩, ⟨194, "DU/1991/464"⟩, ⟨194, "DU/1993/23"⟩, ⟨194, "DU/1993/29"⟩, ⟨194, "DU/1994/3"⟩, ⟨197, "DU/1993/646"⟩, ⟨197, "DU/1994/163"⟩, ⟨197, "DU/1994/406"⟩, ⟨197, "DU/1992/86"⟩, ⟨203, "DU/1994/163"⟩, ⟨217, "DU/1990/36"⟩, ⟨217, "DU/1990/74"⟩, ⟨217, "DU/1990/175"⟩, ⟨217, "DU/1990/198"⟩, ⟨217, "DU/1991/373"⟩, ⟨217, "DU/1992/74"⟩, ⟨217, "DU/1992/406"⟩, ⟨217, "DU/1993/182"⟩, ⟨217, "DU/1994/294"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/176"⟩, ⟨0, "DU/1986/192"⟩, ⟨0, "DU/1988/324"⟩, ⟨0, "DU/1989/12"⟩, ⟨0, "DU/1989/33"⟩, ⟨0, "DU/1991/480"⟩, ⟨189, "DU/1991/403"⟩, ⟨189, "DU/1990/88"⟩, ⟨190, "DU/1993/416"⟩, ⟨197, "DU/1993/482"⟩, ⟨197, "DU/1994/2"⟩, ⟨197, "DU/1994/368"⟩, ⟨203, "DU/1994/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_419
