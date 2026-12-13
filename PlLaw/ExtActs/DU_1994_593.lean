import PlLaw.Ext

/-! DU/1994/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1980/26" => .uchylony
  | "DU/1980/68" => .uchylony
  | "DU/1980/8" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1984/183" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/107" => .obowiazujacy
  | "DU/1989/436" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/518" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/470" => .uchylony
  | "DU/1991/473" => .uchylony
  | "DU/1991/513" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/213" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/396" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1960/168"⟩, ⟨4, "DU/1960/168"⟩, ⟨109, "DU/1960/168"⟩, ⟨123, "DU/1993/213"⟩, ⟨135, "DU/1986/228"⟩, ⟨135, "DU/1987/123"⟩, ⟨135, "DU/1987/186"⟩, ⟨135, "DU/1989/107"⟩, ⟨135, "DU/1990/201"⟩, ⟨135, "DU/1960/168"⟩, ⟨141, "DU/1990/306"⟩, ⟨142, "DU/1993/213"⟩, ⟨145, "DU/1990/95"⟩, ⟨145, "DU/1990/191"⟩, ⟨145, "DU/1990/199"⟩, ⟨145, "DU/1990/253"⟩, ⟨145, "DU/1992/428"⟩, ⟨145, "DU/1992/499"⟩, ⟨145, "DU/1993/78"⟩, ⟨171, "DU/1994/396"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨123, "DU/1991/470"⟩, ⟨123, "DU/1985/98"⟩, ⟨135, "DU/1980/26"⟩, ⟨135, "DU/1980/111"⟩, ⟨135, "DU/1982/55"⟩, ⟨135, "DU/1982/289"⟩, ⟨135, "DU/1983/185"⟩, ⟨135, "DU/1984/183"⟩, ⟨135, "DU/1991/442"⟩, ⟨135, "DU/1991/513"⟩, ⟨141, "DU/1980/8"⟩, ⟨141, "DU/1980/68"⟩, ⟨141, "DU/1980/111"⟩, ⟨141, "DU/1989/436"⟩, ⟨142, "DU/1991/470"⟩, ⟨142, "DU/1985/98"⟩, ⟨145, "DU/1990/518"⟩, ⟨145, "DU/1991/18"⟩, ⟨145, "DU/1991/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_593
