import PlLaw.Ext

/-! DU/1996/113: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_113
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1968/64" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1984/181" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/517" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/25" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/478" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/681" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/1989/104"⟩, ⟨36, "DU/1990/86"⟩, ⟨184, "DU/1964/296"⟩, ⟨279, "DU/1982/19"⟩, ⟨279, "DU/1982/187"⟩, ⟨279, "DU/1982/214"⟩, ⟨279, "DU/1983/33"⟩, ⟨279, "DU/1988/132"⟩, ⟨279, "DU/1989/192"⟩, ⟨279, "DU/1990/197"⟩, ⟨279, "DU/1990/206"⟩, ⟨279, "DU/1990/423"⟩, ⟨279, "DU/1991/425"⟩, ⟨279, "DU/1992/252"⟩, ⟨279, "DU/1992/254"⟩, ⟨279, "DU/1992/451"⟩, ⟨279, "DU/1993/602"⟩, ⟨279, "DU/1994/163"⟩, ⟨279, "DU/1994/547"⟩, ⟨279, "DU/1995/681"⟩, ⟨280, "DU/1993/646"⟩, ⟨280, "DU/1994/163"⟩, ⟨280, "DU/1994/419"⟩, ⟨280, "DU/1994/547"⟩, ⟨280, "DU/1995/25"⟩, ⟨280, "DU/1995/654"⟩, ⟨280, "DU/1991/350"⟩, ⟨285, "DU/1993/646"⟩, ⟨285, "DU/1994/163"⟩, ⟨285, "DU/1994/406"⟩, ⟨285, "DU/1994/419"⟩, ⟨285, "DU/1994/547"⟩, ⟨285, "DU/1994/627"⟩, ⟨285, "DU/1995/25"⟩, ⟨285, "DU/1995/433"⟩, ⟨285, "DU/1995/478"⟩, ⟨285, "DU/1995/654"⟩, ⟨285, "DU/1995/704"⟩, ⟨285, "DU/1992/86"⟩, ⟨301, "DU/1988/132"⟩, ⟨301, "DU/1989/192"⟩, ⟨301, "DU/1990/198"⟩, ⟨301, "DU/1990/517"⟩, ⟨303, "DU/1991/493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨279, "DU/1989/24"⟩, ⟨279, "DU/1991/450"⟩, ⟨279, "DU/1994/509"⟩, ⟨280, "DU/1993/416"⟩, ⟨280, "DU/1994/602"⟩, ⟨285, "DU/1993/482"⟩, ⟨285, "DU/1994/2"⟩, ⟨285, "DU/1994/368"⟩, ⟨285, "DU/1994/602"⟩, ⟨301, "DU/1984/181"⟩, ⟨301, "DU/1988/324"⟩, ⟨301, "DU/1989/33"⟩, ⟨303, "DU/1968/64"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_113
