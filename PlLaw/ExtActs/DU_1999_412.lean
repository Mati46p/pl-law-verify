import PlLaw.Ext

/-! DU/1999/412: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_412
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/265" => .obowiazujacy
  | "DU/1947/266" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/149" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/321" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/700" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/177" => .uchylony
  | "DU/1996/199" => .uchylony
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/733" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/783" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1947/265"⟩, ⟨27, "DU/1947/266"⟩, ⟨42, "DU/1997/741"⟩, ⟨42, "DU/1998/668"⟩, ⟨58, "DU/1990/179"⟩, ⟨58, "DU/1991/461"⟩, ⟨58, "DU/1992/254"⟩, ⟨58, "DU/1994/214"⟩, ⟨58, "DU/1995/515"⟩, ⟨58, "DU/1996/269"⟩, ⟨58, "DU/1996/496"⟩, ⟨58, "DU/1997/499"⟩, ⟨58, "DU/1997/554"⟩, ⟨58, "DU/1997/779"⟩, ⟨58, "DU/1997/943"⟩, ⟨58, "DU/1998/668"⟩, ⟨95, "DU/1960/168"⟩, ⟨108, "DU/1947/265"⟩, ⟨109, "DU/1990/198"⟩, ⟨109, "DU/1991/179"⟩, ⟨109, "DU/1993/127"⟩, ⟨109, "DU/1993/212"⟩, ⟨109, "DU/1993/646"⟩, ⟨109, "DU/1994/627"⟩, ⟨109, "DU/1995/310"⟩, ⟨109, "DU/1995/426"⟩, ⟨109, "DU/1995/700"⟩, ⟨109, "DU/1995/713"⟩, ⟨109, "DU/1997/44"⟩, ⟨109, "DU/1997/272"⟩, ⟨109, "DU/1997/348"⟩, ⟨109, "DU/1997/471"⟩, ⟨109, "DU/1997/554"⟩, ⟨109, "DU/1997/602"⟩, ⟨109, "DU/1997/733"⟩, ⟨109, "DU/1997/740"⟩, ⟨109, "DU/1997/769"⟩, ⟨109, "DU/1997/884"⟩, ⟨109, "DU/1999/401"⟩, ⟨110, "DU/1999/412"⟩, ⟨111, "DU/1994/414"⟩, ⟨111, "DU/1996/465"⟩, ⟨111, "DU/1996/496"⟩, ⟨111, "DU/1996/680"⟩, ⟨111, "DU/1997/554"⟩, ⟨111, "DU/1997/726"⟩, ⟨111, "DU/1998/118"⟩, ⟨111, "DU/1998/668"⟩, ⟨113, "DU/1997/943"⟩, ⟨113, "DU/1998/1122"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/1999/139"⟩, ⟨39, "DU/1994/415"⟩, ⟨53, "DU/1990/297"⟩, ⟨58, "DU/1991/422"⟩, ⟨58, "DU/1995/17"⟩, ⟨58, "DU/1995/163"⟩, ⟨58, "DU/1997/153"⟩, ⟨58, "DU/1997/680"⟩, ⟨109, "DU/1988/324"⟩, ⟨109, "DU/1990/149"⟩, ⟨109, "DU/1991/128"⟩, ⟨109, "DU/1991/321"⟩, ⟨109, "DU/1991/452"⟩, ⟨109, "DU/1991/457"⟩, ⟨109, "DU/1991/460"⟩, ⟨109, "DU/1994/96"⟩, ⟨109, "DU/1995/446"⟩, ⟨109, "DU/1996/177"⟩, ⟨109, "DU/1996/199"⟩, ⟨109, "DU/1997/117"⟩, ⟨109, "DU/1997/369"⟩, ⟨109, "DU/1997/591"⟩, ⟨109, "DU/1997/677"⟩, ⟨109, "DU/1997/783"⟩, ⟨109, "DU/1997/1026"⟩, ⟨110, "DU/1990/297"⟩, ⟨112, "DU/1999/139"⟩, ⟨112, "DU/1994/415"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_412
