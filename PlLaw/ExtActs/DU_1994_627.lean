import PlLaw.Ext

/-! DU/1994/627: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_627
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/80" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/349" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/629" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/602" => .uchylony
  | "DU/1994/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨127, "DU/1991/464"⟩, ⟨127, "DU/1993/212"⟩, ⟨127, "DU/1994/388"⟩, ⟨267, "DU/1990/198"⟩, ⟨267, "DU/1982/80"⟩, ⟨273, "DU/1985/60"⟩, ⟨273, "DU/1988/132"⟩, ⟨273, "DU/1989/192"⟩, ⟨273, "DU/1990/198"⟩, ⟨273, "DU/1993/212"⟩, ⟨284, "DU/1991/179"⟩, ⟨284, "DU/1993/127"⟩, ⟨284, "DU/1993/212"⟩, ⟨284, "DU/1993/646"⟩, ⟨285, "DU/1991/444"⟩, ⟨285, "DU/1992/85"⟩, ⟨285, "DU/1992/254"⟩, ⟨285, "DU/1994/3"⟩, ⟨286, "DU/1991/464"⟩, ⟨286, "DU/1993/23"⟩, ⟨286, "DU/1993/29"⟩, ⟨286, "DU/1994/3"⟩, ⟨286, "DU/1994/419"⟩, ⟨287, "DU/1993/646"⟩, ⟨287, "DU/1994/163"⟩, ⟨287, "DU/1994/406"⟩, ⟨287, "DU/1994/419"⟩, ⟨287, "DU/1994/547"⟩, ⟨287, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨127, "DU/1991/127"⟩, ⟨127, "DU/1991/446"⟩, ⟨127, "DU/1993/629"⟩, ⟨127, "DU/1994/96"⟩, ⟨127, "DU/1994/118"⟩, ⟨127, "DU/1994/384"⟩, ⟨127, "DU/1994/415"⟩, ⟨127, "DU/1994/601"⟩, ⟨127, "DU/1985/99"⟩, ⟨267, "DU/1989/349"⟩, ⟨273, "DU/1991/332"⟩, ⟨284, "DU/1988/324"⟩, ⟨284, "DU/1990/149"⟩, ⟨284, "DU/1990/504"⟩, ⟨284, "DU/1991/128"⟩, ⟨284, "DU/1991/321"⟩, ⟨284, "DU/1991/452"⟩, ⟨284, "DU/1991/457"⟩, ⟨284, "DU/1991/460"⟩, ⟨284, "DU/1994/96"⟩, ⟨286, "DU/1994/509"⟩, ⟨287, "DU/1993/482"⟩, ⟨287, "DU/1994/2"⟩, ⟨287, "DU/1994/368"⟩, ⟨287, "DU/1994/602"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_627
