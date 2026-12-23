import PlLaw.Ext

/-! DU/1999/778: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_778
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/68" => .uchylony
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/418" => .obowiazujacy
  | "DU/1995/60" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/726" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/95" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/1122"⟩, ⟨0, "DU/1999/412"⟩, ⟨45, "DU/1982/214"⟩, ⟨45, "DU/1984/187"⟩, ⟨45, "DU/1988/132"⟩, ⟨45, "DU/1989/178"⟩, ⟨45, "DU/1990/121"⟩, ⟨45, "DU/1991/234"⟩, ⟨45, "DU/1991/400"⟩, ⟨45, "DU/1991/425"⟩, ⟨45, "DU/1992/254"⟩, ⟨45, "DU/1992/451"⟩, ⟨45, "DU/1994/704"⟩, ⟨45, "DU/1995/640"⟩, ⟨45, "DU/1996/496"⟩, ⟨45, "DU/1997/604"⟩, ⟨45, "DU/1997/943"⟩, ⟨45, "DU/1998/860"⟩, ⟨45, "DU/1998/1016"⟩, ⟨45, "DU/1998/1118"⟩, ⟨46, "DU/1998/668"⟩, ⟨46, "DU/1998/756"⟩, ⟨46, "DU/1985/49"⟩, ⟨54, "DU/1991/131"⟩, ⟨54, "DU/1995/31"⟩, ⟨54, "DU/1995/243"⟩, ⟨54, "DU/1997/726"⟩, ⟨65, "DU/1993/211"⟩, ⟨65, "DU/1996/496"⟩, ⟨65, "DU/1997/152"⟩, ⟨65, "DU/1997/272"⟩, ⟨65, "DU/1997/554"⟩, ⟨65, "DU/1997/770"⟩, ⟨65, "DU/1998/668"⟩, ⟨77, "DU/1995/60"⟩, ⟨77, "DU/1995/418"⟩, ⟨77, "DU/1996/719"⟩, ⟨77, "DU/1997/504"⟩, ⟨77, "DU/1997/690"⟩, ⟨77, "DU/1997/770"⟩, ⟨77, "DU/1997/1044"⟩, ⟨77, "DU/1999/243"⟩, ⟨77, "DU/1999/702"⟩, ⟨103, "DU/1996/492"⟩, ⟨103, "DU/1996/775"⟩, ⟨103, "DU/1997/943"⟩, ⟨103, "DU/1998/1126"⟩, ⟨116, "DU/1999/360"⟩, ⟨134, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/1989/24"⟩, ⟨45, "DU/1996/402"⟩, ⟨45, "DU/1997/882"⟩, ⟨45, "DU/1999/483"⟩, ⟨46, "DU/1998/575"⟩, ⟨54, "DU/1994/96"⟩, ⟨54, "DU/1996/145"⟩, ⟨65, "DU/1991/452"⟩, ⟨65, "DU/1993/68"⟩, ⟨65, "DU/1997/369"⟩, ⟨78, "DU/1996/145"⟩, ⟨103, "DU/1999/95"⟩, ⟨115, "DU/1998/577"⟩, ⟨116, "DU/1998/1014"⟩, ⟨116, "DU/1999/485"⟩, ⟨121, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_778
