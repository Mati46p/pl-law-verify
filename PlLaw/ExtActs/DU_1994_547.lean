import PlLaw.Ext

/-! DU/1994/547: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_547
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/25" => .uchylony
  | "DU/1985/162" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1987/124" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/134" => .uchylony
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/319" => .uchylony
  | "DU/1990/407" => .uchylony
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1985/85"⟩, ⟨0, "DU/1986/201"⟩, ⟨0, "DU/1989/107"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/251"⟩, ⟨0, "DU/1991/226"⟩, ⟨0, "DU/1991/236"⟩, ⟨3, "DU/1974/141"⟩, ⟨6, "DU/1974/141"⟩, ⟨9, "DU/1974/141"⟩, ⟨10, "DU/1974/141"⟩, ⟨18, "DU/1974/141"⟩, ⟨22, "DU/1974/141"⟩, ⟨26, "DU/1974/141"⟩, ⟨29, "DU/1974/141"⟩, ⟨30, "DU/1982/19"⟩, ⟨30, "DU/1982/187"⟩, ⟨30, "DU/1982/214"⟩, ⟨30, "DU/1983/33"⟩, ⟨30, "DU/1988/132"⟩, ⟨30, "DU/1989/192"⟩, ⟨30, "DU/1990/197"⟩, ⟨30, "DU/1990/206"⟩, ⟨30, "DU/1990/423"⟩, ⟨30, "DU/1991/425"⟩, ⟨30, "DU/1992/252"⟩, ⟨30, "DU/1992/254"⟩, ⟨30, "DU/1992/451"⟩, ⟨30, "DU/1993/602"⟩, ⟨30, "DU/1994/163"⟩, ⟨41, "DU/1993/646"⟩, ⟨41, "DU/1994/163"⟩, ⟨41, "DU/1994/419"⟩, ⟨41, "DU/1991/350"⟩, ⟨51, "DU/1993/646"⟩, ⟨51, "DU/1994/163"⟩, ⟨51, "DU/1994/406"⟩, ⟨51, "DU/1994/419"⟩, ⟨51, "DU/1992/86"⟩, ⟨62, "DU/1986/201"⟩, ⟨65, "DU/1991/329"⟩, ⟨65, "DU/1991/444"⟩, ⟨65, "DU/1991/464"⟩, ⟨65, "DU/1993/82"⟩, ⟨65, "DU/1993/280"⟩, ⟨65, "DU/1994/3"⟩, ⟨65, "DU/1992/254"⟩, ⟨65, "DU/1994/150"⟩, ⟨65, "DU/1981/122"⟩, ⟨67, "DU/1992/252"⟩, ⟨68, "DU/1992/252"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1975/91"⟩, ⟨0, "DU/1981/23"⟩, ⟨0, "DU/1985/162"⟩, ⟨0, "DU/1987/124"⟩, ⟨0, "DU/1988/134"⟩, ⟨0, "DU/1990/19"⟩, ⟨0, "DU/1990/319"⟩, ⟨30, "DU/1989/24"⟩, ⟨30, "DU/1991/450"⟩, ⟨30, "DU/1994/509"⟩, ⟨31, "DU/1991/258"⟩, ⟨41, "DU/1993/416"⟩, ⟨51, "DU/1993/482"⟩, ⟨51, "DU/1994/2"⟩, ⟨51, "DU/1994/368"⟩, ⟨61, "DU/1990/407"⟩, ⟨61, "DU/1984/25"⟩, ⟨63, "DU/1994/368"⟩, ⟨65, "DU/1991/80"⟩, ⟨65, "DU/1994/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_547
