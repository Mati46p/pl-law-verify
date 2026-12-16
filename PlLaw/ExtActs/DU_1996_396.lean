import PlLaw.Ext

/-! DU/1996/396: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_396
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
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
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/319" => .uchylony
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/602" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1995/2" => .uchylony
  | "DU/1995/681" => .obowiazujacy
  | "DU/1995/77" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨0, "DU/1982/187"⟩, ⟨0, "DU/1982/214"⟩, ⟨0, "DU/1983/33"⟩, ⟨0, "DU/1988/132"⟩, ⟨0, "DU/1989/192"⟩, ⟨0, "DU/1990/197"⟩, ⟨0, "DU/1990/198"⟩, ⟨0, "DU/1990/206"⟩, ⟨0, "DU/1990/423"⟩, ⟨0, "DU/1991/425"⟩, ⟨0, "DU/1992/252"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1992/451"⟩, ⟨0, "DU/1993/602"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1995/681"⟩, ⟨90, "DU/1974/141"⟩, ⟨90, "DU/1982/214"⟩, ⟨90, "DU/1985/85"⟩, ⟨90, "DU/1986/201"⟩, ⟨90, "DU/1989/107"⟩, ⟨90, "DU/1989/192"⟩, ⟨90, "DU/1990/251"⟩, ⟨90, "DU/1991/226"⟩, ⟨90, "DU/1991/236"⟩, ⟨90, "DU/1991/237"⟩, ⟨90, "DU/1994/547"⟩, ⟨90, "DU/1995/77"⟩, ⟨90, "DU/1996/110"⟩, ⟨91, "DU/1992/252"⟩, ⟨92, "DU/1994/547"⟩, ⟨100, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1989/24"⟩, ⟨0, "DU/1991/450"⟩, ⟨0, "DU/1994/509"⟩, ⟨0, "DU/1996/113"⟩, ⟨90, "DU/1975/91"⟩, ⟨90, "DU/1981/23"⟩, ⟨90, "DU/1985/162"⟩, ⟨90, "DU/1987/124"⟩, ⟨90, "DU/1988/134"⟩, ⟨90, "DU/1990/19"⟩, ⟨90, "DU/1990/319"⟩, ⟨92, "DU/1995/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_396
