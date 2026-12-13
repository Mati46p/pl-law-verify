import PlLaw.Ext

/-! DU/1993/127: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_127
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1972/338" => .uchylony
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/191" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1987/18" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/77" => .uchylony
  | "DU/1988/112" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/176" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1990/126" => .obowiazujacy
  | "DU/1990/149" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1991/1" => .uchylony
  | "DU/1991/128" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/201" => .uchylony
  | "DU/1991/30" => .uchylony
  | "DU/1991/321" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/421" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1991/457" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/472" => .uchylony
  | "DU/1991/475" => .obowiazujacy
  | "DU/1992/251" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/361" => .uchylony
  | "DU/1992/498" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨0, "DU/1992/86"⟩, ⟨94, "DU/1992/86"⟩, ⟨94, "DU/1992/174"⟩, ⟨136, "DU/1989/443"⟩, ⟨136, "DU/1992/86"⟩, ⟨140, "DU/1989/192"⟩, ⟨140, "DU/1989/443"⟩, ⟨140, "DU/1990/126"⟩, ⟨140, "DU/1991/350"⟩, ⟨140, "DU/1992/86"⟩, ⟨145, "DU/1991/350"⟩, ⟨145, "DU/1992/85"⟩, ⟨146, "DU/1984/268"⟩, ⟨146, "DU/1989/192"⟩, ⟨146, "DU/1989/443"⟩, ⟨146, "DU/1990/198"⟩, ⟨146, "DU/1991/475"⟩, ⟨146, "DU/1992/86"⟩, ⟨149, "DU/1990/198"⟩, ⟨149, "DU/1991/179"⟩, ⟨150, "DU/1992/78"⟩, ⟨150, "DU/1966/151"⟩, ⟨159, "DU/1993/29"⟩, ⟨160, "DU/1987/180"⟩, ⟨160, "DU/1988/132"⟩, ⟨161, "DU/1992/85"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/442"⟩, ⟨0, "DU/1992/341"⟩, ⟨0, "DU/1992/498"⟩, ⟨0, "DU/1993/50"⟩, ⟨94, "DU/1992/341"⟩, ⟨94, "DU/1992/498"⟩, ⟨94, "DU/1993/50"⟩, ⟨136, "DU/1983/191"⟩, ⟨136, "DU/1985/50"⟩, ⟨136, "DU/1989/12"⟩, ⟨136, "DU/1991/30"⟩, ⟨136, "DU/1991/155"⟩, ⟨136, "DU/1992/341"⟩, ⟨136, "DU/1972/338"⟩, ⟨140, "DU/1987/77"⟩, ⟨140, "DU/1989/12"⟩, ⟨140, "DU/1991/30"⟩, ⟨140, "DU/1992/341"⟩, ⟨140, "DU/1982/55"⟩, ⟨145, "DU/1991/201"⟩, ⟨145, "DU/1991/472"⟩, ⟨145, "DU/1993/50"⟩, ⟨146, "DU/1980/111"⟩, ⟨146, "DU/1982/289"⟩, ⟨146, "DU/1985/50"⟩, ⟨146, "DU/1988/325"⟩, ⟨146, "DU/1989/23"⟩, ⟨146, "DU/1989/176"⟩, ⟨146, "DU/1991/442"⟩, ⟨146, "DU/1992/251"⟩, ⟨149, "DU/1988/324"⟩, ⟨149, "DU/1990/149"⟩, ⟨149, "DU/1990/504"⟩, ⟨149, "DU/1991/128"⟩, ⟨149, "DU/1991/321"⟩, ⟨149, "DU/1991/452"⟩, ⟨149, "DU/1991/457"⟩, ⟨149, "DU/1991/460"⟩, ⟨150, "DU/1991/161"⟩, ⟨159, "DU/1992/359"⟩, ⟨159, "DU/1989/21"⟩, ⟨160, "DU/1982/289"⟩, ⟨160, "DU/1985/50"⟩, ⟨160, "DU/1987/18"⟩, ⟨160, "DU/1988/112"⟩, ⟨160, "DU/1990/88"⟩, ⟨160, "DU/1991/421"⟩, ⟨160, "DU/1991/442"⟩, ⟨160, "DU/1992/341"⟩, ⟨161, "DU/1991/1"⟩, ⟨161, "DU/1992/361"⟩, ⟨161, "DU/1992/498"⟩, ⟨166, "DU/1992/361"⟩, ⟨169, "DU/1992/341"⟩, ⟨170, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_127
