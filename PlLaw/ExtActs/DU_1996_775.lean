import PlLaw.Ext

/-! DU/1996/775: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_775
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/122" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/127" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/446" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/80" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/629" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/299" => .uchylony
  | "DU/1995/405" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/504" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/268" => .obowiazujacy
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/33" => .uchylony
  | "DU/1996/404" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/406" => .obowiazujacy
  | "DU/1996/489" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/497" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/329"⟩, ⟨0, "DU/1991/444"⟩, ⟨0, "DU/1991/464"⟩, ⟨0, "DU/1993/82"⟩, ⟨0, "DU/1993/280"⟩, ⟨0, "DU/1994/3"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1995/791"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/561"⟩, ⟨0, "DU/1981/122"⟩, ⟨5, "DU/1983/173"⟩, ⟨5, "DU/1989/178"⟩, ⟨5, "DU/1996/496"⟩, ⟨11, "DU/1991/464"⟩, ⟨11, "DU/1993/212"⟩, ⟨11, "DU/1994/388"⟩, ⟨11, "DU/1995/486"⟩, ⟨11, "DU/1996/496"⟩, ⟨14, "DU/1989/163"⟩, ⟨14, "DU/1989/241"⟩, ⟨14, "DU/1990/198"⟩, ⟨14, "DU/1996/496"⟩, ⟨15, "DU/1996/496"⟩, ⟨20, "DU/1991/461"⟩, ⟨20, "DU/1992/254"⟩, ⟨20, "DU/1994/214"⟩, ⟨20, "DU/1995/515"⟩, ⟨20, "DU/1996/269"⟩, ⟨20, "DU/1996/496"⟩, ⟨24, "DU/1995/504"⟩, ⟨24, "DU/1996/268"⟩, ⟨24, "DU/1996/496"⟩, ⟨24, "DU/1991/464"⟩, ⟨25, "DU/1994/627"⟩, ⟨25, "DU/1996/496"⟩, ⟨26, "DU/1995/439"⟩, ⟨49, "DU/1996/406"⟩, ⟨50, "DU/1996/492"⟩, ⟨53, "DU/1996/561"⟩, ⟨54, "DU/1996/496"⟩, ⟨57, "DU/1996/497"⟩, ⟨62, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/80"⟩, ⟨0, "DU/1994/368"⟩, ⟨0, "DU/1995/2"⟩, ⟨0, "DU/1995/474"⟩, ⟨0, "DU/1996/405"⟩, ⟨11, "DU/1991/127"⟩, ⟨11, "DU/1991/446"⟩, ⟨11, "DU/1993/629"⟩, ⟨11, "DU/1994/96"⟩, ⟨11, "DU/1994/118"⟩, ⟨11, "DU/1994/384"⟩, ⟨11, "DU/1994/415"⟩, ⟨11, "DU/1994/601"⟩, ⟨11, "DU/1996/33"⟩, ⟨11, "DU/1996/405"⟩, ⟨11, "DU/1985/99"⟩, ⟨14, "DU/1991/446"⟩, ⟨15, "DU/1995/405"⟩, ⟨15, "DU/1990/88"⟩, ⟨20, "DU/1990/180"⟩, ⟨20, "DU/1991/422"⟩, ⟨20, "DU/1995/17"⟩, ⟨20, "DU/1995/163"⟩, ⟨24, "DU/1995/299"⟩, ⟨32, "DU/1996/404"⟩, ⟨37, "DU/1996/405"⟩, ⟨51, "DU/1996/493"⟩, ⟨53, "DU/1990/298"⟩, ⟨83, "DU/1996/489"⟩, ⟨84, "DU/1985/99"⟩, ⟨86, "DU/1996/405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_775
