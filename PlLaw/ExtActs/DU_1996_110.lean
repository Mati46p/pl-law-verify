import PlLaw.Ext

/-! DU/1996/110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1963/116" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1981/123" => .obowiazujacy
  | "DU/1981/23" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/144" => .uchylony
  | "DU/1983/163" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1985/162" => .uchylony
  | "DU/1985/276" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/70" => .uchylony
  | "DU/1986/88" => .uchylony
  | "DU/1987/124" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/181" => .obowiazujacy
  | "DU/1988/134" => .uchylony
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/57" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1990/319" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/59" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/372" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/491" => .uchylony
  | "DU/1991/511" => .uchylony
  | "DU/1991/6" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1992/518" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1993/634" => .uchylony
  | "DU/1994/1" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/418" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/768" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1995/77" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/34" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1985/85"⟩, ⟨0, "DU/1986/201"⟩, ⟨0, "DU/1989/107"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/251"⟩, ⟨0, "DU/1991/226"⟩, ⟨0, "DU/1991/236"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1995/77"⟩, ⟨324, "DU/1974/141"⟩, ⟨338, "DU/1974/141"⟩, ⟨339, "DU/1974/141"⟩, ⟨343, "DU/1974/141"⟩, ⟨347, "DU/1974/141"⟩, ⟨350, "DU/1994/547"⟩, ⟨350, "DU/1974/141"⟩, ⟨352, "DU/1974/141"⟩, ⟨353, "DU/1974/141"⟩, ⟨355, "DU/1974/141"⟩, ⟨357, "DU/1974/141"⟩, ⟨359, "DU/1974/141"⟩, ⟨361, "DU/1974/141"⟩, ⟨362, "DU/1974/141"⟩, ⟨364, "DU/1974/141"⟩, ⟨365, "DU/1974/141"⟩, ⟨366, "DU/1974/141"⟩, ⟨367, "DU/1974/141"⟩, ⟨368, "DU/1974/141"⟩, ⟨372, "DU/1974/141"⟩, ⟨381, "DU/1974/141"⟩, ⟨382, "DU/1964/296"⟩, ⟨389, "DU/1989/192"⟩, ⟨389, "DU/1990/206"⟩, ⟨390, "DU/1989/178"⟩, ⟨401, "DU/1981/123"⟩, ⟨401, "DU/1987/181"⟩, ⟨401, "DU/1990/99"⟩, ⟨401, "DU/1991/6"⟩, ⟨402, "DU/1995/654"⟩, ⟨402, "DU/1996/32"⟩, ⟨402, "DU/1982/210"⟩, ⟨403, "DU/1983/163"⟩, ⟨403, "DU/1974/141"⟩, ⟨404, "DU/1985/85"⟩, ⟨405, "DU/1987/180"⟩, ⟨405, "DU/1995/515"⟩, ⟨408, "DU/1992/84"⟩, ⟨411, "DU/1992/254"⟩, ⟨411, "DU/1994/3"⟩, ⟨411, "DU/1994/163"⟩, ⟨411, "DU/1994/591"⟩, ⟨412, "DU/1974/141"⟩, ⟨413, "DU/1991/234"⟩, ⟨413, "DU/1994/163"⟩, ⟨422, "DU/1994/591"⟩, ⟨426, "DU/1974/141"⟩, ⟨428, "DU/1974/141"⟩, ⟨429, "DU/1974/141"⟩, ⟨430, "DU/1974/141"⟩, ⟨431, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1975/91"⟩, ⟨0, "DU/1981/23"⟩, ⟨0, "DU/1985/162"⟩, ⟨0, "DU/1987/124"⟩, ⟨0, "DU/1988/134"⟩, ⟨0, "DU/1990/19"⟩, ⟨0, "DU/1990/319"⟩, ⟨350, "DU/1995/2"⟩, ⟨362, "DU/1991/511"⟩, ⟨362, "DU/1992/518"⟩, ⟨362, "DU/1993/634"⟩, ⟨362, "DU/1994/768"⟩, ⟨374, "DU/1963/116"⟩, ⟨374, "DU/1983/35"⟩, ⟨389, "DU/1983/144"⟩, ⟨389, "DU/1991/422"⟩, ⟨389, "DU/1995/17"⟩, ⟨389, "DU/1975/105"⟩, ⟨390, "DU/1985/276"⟩, ⟨390, "DU/1981/23"⟩, ⟨401, "DU/1986/88"⟩, ⟨401, "DU/1989/57"⟩, ⟨402, "DU/1995/288"⟩, ⟨403, "DU/1985/162"⟩, ⟨405, "DU/1986/70"⟩, ⟨405, "DU/1991/28"⟩, ⟨405, "DU/1994/418"⟩, ⟨408, "DU/1990/19"⟩, ⟨408, "DU/1990/59"⟩, ⟨408, "DU/1990/298"⟩, ⟨408, "DU/1991/372"⟩, ⟨408, "DU/1991/457"⟩, ⟨408, "DU/1991/491"⟩, ⟨408, "DU/1994/1"⟩, ⟨411, "DU/1990/385"⟩, ⟨411, "DU/1992/314"⟩, ⟨411, "DU/1994/509"⟩, ⟨411, "DU/1996/34"⟩, ⟨412, "DU/1991/178"⟩, ⟨413, "DU/1996/2"⟩, ⟨422, "DU/1991/408"⟩, ⟨422, "DU/1992/315"⟩, ⟨422, "DU/1995/682"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_110
